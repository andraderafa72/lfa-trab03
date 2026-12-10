import automata.Configuration;
import automata.turing.*;
import file.XMLCodec;
import java.io.File;
import java.util.*;
import java.util.function.Function;

// Roda os .jff no simulador do JFLAP sem abrir a janela. Um caso so passa se parar em estado
// final, a fita tiver so a saida (nada de X, Z, # sobrando) e a cabeca estiver no primeiro simbolo.
//
// java -cp JFLAP7.1.jar;<classes> Test <raiz do repo> [F1 M1 ...]
// java -cp JFLAP7.1.jar;<classes> Test <raiz do repo> run <arquivo.jff> <entrada> ...
public class Test {
    static final int MAX_STEPS = 2_000_000;

    static class Result {
        boolean accepted; String tape; int headOffset; long steps; String error;
    }

    static Result run(TuringMachine tm, String input) {
        Result r = new Result();
        TMSimulator sim = new TMSimulator(tm);
        List<Configuration> cur = new ArrayList<>(Arrays.asList(sim.getInitialConfigurations(input)));
        while (r.steps <= MAX_STEPS) {
            if (cur.isEmpty()) { r.error = "parou sem estado final"; return r; }
            if (cur.size() > 1) { r.error = "nao deterministico"; return r; }
            TMConfiguration c = (TMConfiguration) cur.get(0);
            if (c.isAccept()) {
                Tape t = c.getTapes()[0];
                String all = t.getContents();
                int first = 0, last = all.length() - 1;
                while (first < all.length() && all.charAt(first) == Tape.BLANK) first++;
                while (last >= 0 && all.charAt(last) == Tape.BLANK) last--;
                r.accepted = true;
                r.tape = first > last ? "" : all.substring(first, last + 1);
                r.headOffset = t.getTapeHead() - first;
                return r;
            }
            cur = sim.stepConfiguration(c);
            r.steps++;
        }
        r.error = "passou de " + MAX_STEPS + " passos";
        return r;
    }

    static String nat(int n) { return "1".repeat(n + 1); }
    static String inte(int z) { return (z < 0 ? "-" : "+") + "1".repeat(Math.abs(z)); }

    static int failures = 0, total = 0;

    static void check(String label, TuringMachine tm, String in, String expected) {
        total++;
        Result r = run(tm, in);
        String problem = null;
        if (r.error != null) problem = r.error;
        else if (!r.tape.equals(expected)) problem = "fita [" + r.tape.replace(Tape.BLANK, '_') + "]";
        else if (r.headOffset != 0) problem = "cabeca deslocada " + r.headOffset + " da esquerda";
        if (problem != null) {
            failures++;
            if (failures <= 30) System.out.println("  FALHA " + label + " entrada [" + in + "] esperado [" + expected + "]: " + problem);
        }
    }

    // Nao da pra usar o XMLCodec direto: pra um .jff de MT sem blocos o JFLAP abre uma caixa
    // perguntando o tipo da maquina, e sem janela isso estoura. Escolho o leitor na mao.
    static TuringMachine load(File f) throws Exception {
        org.w3c.dom.Document doc = javax.xml.parsers.DocumentBuilderFactory.newInstance().newDocumentBuilder().parse(f);
        boolean blocks = doc.getDocumentElement().getElementsByTagName("block").getLength() > 0;
        file.xml.Transducer t = blocks ? new file.xml.TMBBTransducer() : new file.xml.TMTransducer();
        return (TuringMachine) t.fromDOM(doc);
    }

    public static void main(String[] a) throws Exception {
        File root = new File(a[0]);
        if (a.length > 1 && a[1].equals("run")) {
            TuringMachine tm = load(new File(a[2]));
            for (int i = 3; i < a.length; i++) {
                Result r = run(tm, a[i]);
                System.out.println("[" + a[i] + "] -> " + (r.error != null ? r.error
                        : "[" + r.tape + "] cabeca=" + r.headOffset + " passos=" + r.steps));
            }
            return;
        }
        List<String> funcs = a.length > 1 ? Arrays.asList(a).subList(1, a.length) : Arrays.asList("F1", "M1", "D1");
        Random rnd = new Random(42);
        for (String f : funcs) {
            failures = 0; total = 0;
            File dir = new File(root, f);
            TuringMachine p = load(new File(dir, "principal.jff"));
            switch (f) {
                case "F1": {
                    TuringMachine copiar = load(new File(dir, "copiar.jff")), juntar = load(new File(dir, "juntar.jff"));
                    for (int n = 0; n <= 40; n++) {
                        check("principal", p, nat(n), nat(2 * n + 1));
                        check("copiar", copiar, "1".repeat(n + 1), "1".repeat(n + 1) + "#" + "1".repeat(n + 1));
                    }
                    for (int x = 0; x <= 6; x++) for (int y = 0; y <= 6; y++)
                        if (x + y > 0) check("juntar", juntar, "1".repeat(x) + "#" + "1".repeat(y), "1".repeat(x + y));
                    break;
                }
                case "M1": {
                    for (int m = 0; m <= 12; m++) for (int n = 0; n <= 12; n++)
                        check("principal", p, nat(m) + "#" + nat(n), nat(m * n));
                    break;
                }
                case "D1": {
                    // todas as tuplas de ate 3 elementos entre -3 e 3, mais um monte de aleatorias maiores
                    for (int len = 1; len <= 3; len++) {
                        int[] t = new int[len];
                        enumerate(p, t, 0, -3, 3);
                    }
                    for (int k = 0; k < 400; k++) {
                        int len = 1 + rnd.nextInt(7);
                        int[] t = new int[len];
                        for (int i = 0; i < len; i++) t[i] = rnd.nextInt(17) - 8;
                        checkMin(p, t);
                    }
                    check("principal (-0)", p, "-", "+");
                    check("principal (-0)", p, "-#+", "+");
                    check("principal (-0)", p, "+#-", "+");
                    break;
                }
                case "F2": {
                    for (int m = 0; m <= 15; m++) for (int n = 0; n <= 15; n++)
                        check("principal", p, nat(m) + "#" + nat(n), nat(Math.max(m - n, 0)));
                    break;
                }
                case "M2": {
                    for (int m = 0; m <= 25; m++) for (int n = 1; n <= 9; n++)
                        check("principal", p, nat(m) + "#" + nat(n), nat(m / n));
                    break;
                }
                case "M3": {
                    for (int z = -20; z <= 20; z++)
                        check("principal", p, inte(z), nat(z * z));
                    break;
                }
                case "D2": {
                    // inclui zero (+/1) e fracao nao irredutivel, que tem que sair do jeito que entrou
                    for (int k = 0; k < 500; k++) {
                        int len = 1 + rnd.nextInt(5);
                        String[] q = new String[len];
                        for (int j = 0; j < len; j++) {
                            int num = rnd.nextInt(5), den = 1 + rnd.nextInt(4);
                            String sinal = num == 0 || rnd.nextBoolean() ? "+" : "-";
                            q[j] = sinal + "1".repeat(num) + "/" + "1".repeat(den);
                        }
                        int i = 1 + rnd.nextInt(len);
                        check("principal", p, String.join("#", q) + "#" + nat(i), q[i - 1]);
                    }
                    check("principal", p, "+/1#" + nat(1), "+/1");
                    check("principal", p, "-11/1111#+1/1#" + nat(1), "-11/1111");
                    check("principal", p, "-11/1111#+1/1#" + nat(2), "+1/1");
                    break;
                }
                default: System.out.println("sem testes para " + f); continue;
            }
            System.out.println(f + ": " + (total - failures) + "/" + total + " casos ok");
        }
    }

    static void enumerate(TuringMachine p, int[] t, int i, int lo, int hi) {
        if (i == t.length) { checkMin(p, t); return; }
        for (int v = lo; v <= hi; v++) { t[i] = v; enumerate(p, t, i + 1, lo, hi); }
    }

    static void checkMin(TuringMachine p, int[] t) {
        StringBuilder in = new StringBuilder();
        int min = Integer.MAX_VALUE;
        for (int i = 0; i < t.length; i++) {
            if (i > 0) in.append('#');
            in.append(inte(t[i]));
            min = Math.min(min, t[i]);
        }
        check("principal", p, in.toString(), inte(min));
    }
}
