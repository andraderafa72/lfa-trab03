import automata.State;
import automata.turing.*;
import file.XMLCodec;
import java.awt.Point;
import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.*;

// Monta os .jff a partir das tabelas em tools/specs/<FUNCAO>/*.tm, usando as classes do proprio
// JFLAP pra salvar (assim o arquivo sai igual ao que o JFLAP 7.1 grava).
//
// Formato do .tm, uma coisa por linha (// comenta o resto da linha):
//   start q0              estado inicial
//   final q9              estado(s) final(is)
//   state q               estado sem transicao propria (raro)
//   block nome arquivo    so no principal: o estado "nome" e o bloco arquivo.tm da mesma pasta
//   pos nome x y          posicao no desenho (se faltar, vai pra um layout automatico)
//   q0 1 X R q1           de, le, escreve, move (L/R/S), para.  _ = branco, ~ = qualquer simbolo
//
// java -cp JFLAP7.1.jar;<classes> Gen <raiz do repo> [F1 M1 ...]
public class Gen {
    static class Spec {
        String start;
        List<String> finals = new ArrayList<>();
        List<String> states = new ArrayList<>();
        Map<String, String> blocks = new LinkedHashMap<>();
        Map<String, Point> pos = new HashMap<>();
        List<String[]> trans = new ArrayList<>();
    }

    static Spec parse(Path p) throws IOException {
        Spec s = new Spec();
        int ln = 0;
        for (String raw : Files.readAllLines(p, StandardCharsets.UTF_8)) {
            ln++;
            String line = raw.contains("//") ? raw.substring(0, raw.indexOf("//")) : raw;
            String[] t = line.trim().split("\\s+");
            if (t.length == 0 || t[0].isEmpty()) continue;
            switch (t[0]) {
                case "start": s.start = t[1]; add(s, t[1]); break;
                case "final": for (int i = 1; i < t.length; i++) { s.finals.add(t[i]); add(s, t[i]); } break;
                case "state": add(s, t[1]); break;
                case "block": s.blocks.put(t[1], t[2]); add(s, t[1]); break;
                case "pos": s.pos.put(t[1], new Point(Integer.parseInt(t[2]), Integer.parseInt(t[3]))); break;
                default:
                    if (t.length != 5) throw new IllegalArgumentException(p + ":" + ln + ": linha invalida: " + raw);
                    if (!t[3].matches("[LRS]")) throw new IllegalArgumentException(p + ":" + ln + ": movimento invalido");
                    add(s, t[0]); add(s, t[4]);
                    s.trans.add(t);
            }
        }
        if (s.start == null) throw new IllegalArgumentException(p + ": sem estado inicial");
        // trava se eu escrever duas transicoes pro mesmo (estado, simbolo): a MT tem que ser deterministica
        Set<String> seen = new HashSet<>();
        for (String[] t : s.trans)
            if (!seen.add(t[0] + " " + t[1])) throw new IllegalArgumentException(p + ": nao deterministico em " + t[0] + " lendo " + t[1]);
        order(s);
        return s;
    }

    static void add(Spec s, String st) { if (!s.states.contains(st)) s.states.add(st); }

    // inicial primeiro e finais por ultimo, pro desenho ficar lendo da esquerda pra direita
    static void order(Spec s) {
        List<String> o = new ArrayList<>();
        o.add(s.start);
        for (String q : s.states) if (!o.contains(q) && !s.finals.contains(q)) o.add(q);
        for (String q : s.finals) if (!o.contains(q)) o.add(q);
        s.states = o;
    }

    static String sym(String x) { return x.equals("_") ? "" : x; }

    static Point autoPos(int i, int n) {
        if (n <= 6) return new Point(100 + 170 * i, 150);
        int perRow = (int) Math.ceil(Math.sqrt(n * 2.0));
        int row = i / perRow, col = i % perRow;
        if (row % 2 == 1) col = perRow - 1 - col; // vai e volta (serpentina) pra estados vizinhos ficarem perto
        return new Point(100 + 150 * col, 100 + 140 * row);
    }

    // O principal precisa ser TuringMachineBuildingBlocks, e o que vai dentro de cada bloco tambem
    // (o createInnerTM so aceita esse tipo). Os blocos salvos sozinhos ficam como MT comum.
    static TuringMachine build(Spec s, boolean bb, Map<String, Spec> lib) {
        TuringMachine tm = bb ? new TuringMachineBuildingBlocks(1) : new TuringMachine(1);
        Map<String, State> st = new HashMap<>();
        int n = s.states.size();
        for (int i = 0; i < n; i++) {
            String name = s.states.get(i);
            Point p = s.pos.getOrDefault(name, autoPos(i, n));
            State q;
            if (s.blocks.containsKey(name)) {
                String file = s.blocks.get(name);
                Spec inner = lib.get(file);
                if (inner == null) throw new IllegalArgumentException("bloco nao encontrado: " + file);
                q = tm.createInnerTM(p, build(inner, true, lib), file, i);
            } else {
                q = tm.createTMStateWithID(p, i);
            }
            q.setName(name);
            st.put(name, q);
        }
        tm.setInitialState(st.get(s.start));
        for (String f : s.finals) tm.addFinalState(st.get(f));
        for (String[] t : s.trans)
            tm.addTransition(new TMTransition(st.get(t[0]), st.get(t[4]), sym(t[1]), sym(t[2]), t[3]));
        return tm;
    }

    public static void main(String[] a) throws Exception {
        Path root = Paths.get(a[0]);
        List<String> funcs = new ArrayList<>();
        if (a.length > 1) funcs.addAll(Arrays.asList(a).subList(1, a.length));
        else try (DirectoryStream<Path> ds = Files.newDirectoryStream(root.resolve("tools/specs"))) {
            for (Path d : ds) funcs.add(d.getFileName().toString());
        }
        for (String f : funcs) {
            Path specDir = root.resolve("tools/specs").resolve(f);
            Path outDir = root.resolve(f);
            Files.createDirectories(outDir);
            Map<String, Spec> lib = new TreeMap<>();
            try (DirectoryStream<Path> ds = Files.newDirectoryStream(specDir, "*.tm")) {
                for (Path p : ds) lib.put(p.getFileName().toString().replace(".tm", ""), parse(p));
            }
            for (Map.Entry<String, Spec> e : lib.entrySet()) {
                boolean principal = e.getKey().equals("principal");
                TuringMachine tm = build(e.getValue(), principal, lib);
                File out = outDir.resolve(e.getKey() + ".jff").toFile();
                new XMLCodec().encode(tm, out, null);
                System.out.println("gerado " + f + "/" + out.getName());
            }
        }
    }
}
