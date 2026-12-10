import automata.turing.TuringMachine;
import gui.viewer.SelectionDrawer;
import java.awt.*;
import java.awt.image.BufferedImage;
import java.io.File;
import javax.imageio.ImageIO;

// Desenha o diagrama de um .jff com o mesmo desenhista que o JFLAP usa na tela e salva em PNG.
// java -cp JFLAP7.1.jar;<classes> Imagem <entrada.jff> <saida.png>
public class Imagem {
    public static void main(String[] a) throws Exception {
        TuringMachine tm = Test.load(new File(a[0]));
        SelectionDrawer d = new SelectionDrawer(tm);
        Rectangle b = d.getBounds();
        int margem = 70, escala = 2; // escala 2 pra nao ficar borrado no PDF
        BufferedImage img = new BufferedImage((b.width + 2 * margem) * escala, (b.height + 2 * margem) * escala, BufferedImage.TYPE_INT_RGB);
        Graphics2D g = img.createGraphics();
        g.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);
        g.setRenderingHint(RenderingHints.KEY_TEXT_ANTIALIASING, RenderingHints.VALUE_TEXT_ANTIALIAS_ON);
        g.setColor(Color.WHITE);
        g.fillRect(0, 0, img.getWidth(), img.getHeight());
        g.scale(escala, escala);
        g.translate(margem - b.x, margem - b.y);
        d.drawAutomaton(g);
        g.dispose();
        ImageIO.write(img, "png", new File(a[1]));
    }
}
