// QUESTAO (do evento para o codigo)
// Uma cantina quer uma janela de pedidos: o cliente digita o nome, escolhe o lanche
// e clica em "Adicionar". O botao "Limpar" apaga os pedidos.
//
// 1. Antes do codigo, liste cada evento: componente, interface, metodo e reacao.
// 2. Escreva o programa em Java Swing.
// 3. Sem executar, diga o que aparece na tela depois desta sequencia:
//    a) clica em Adicionar com o nome vazio
//    b) digita "Ana", escolhe Suco e clica em Adicionar
//    c) digita "Davi", escolhe Pastel e clica em Adicionar
//    d) passa o mouse sobre o total
//    e) clica em Limpar
// 4. Responda: quem chama actionPerformed? Onde esta o laco do programa? Quando ele termina?
//
// RESPOSTA DO ITEM 1
//
// Componente          Interface            Metodo           Reacao
// botao Adicionar     ActionListener       actionPerformed  adiciona o pedido e atualiza o total
// botao Limpar        ActionListener       actionPerformed  apaga os pedidos e zera o total
// caixa de lanches    ActionListener       actionPerformed  mostra o preco do lanche
// texto do total      MouseListener        mouseEntered     fica azul
// texto do total      MouseListener        mouseExited      volta a ficar preto

import java.awt.Color;
import java.awt.FlowLayout;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;
import java.awt.event.MouseAdapter;
import java.awt.event.MouseEvent;
import javax.swing.JButton;
import javax.swing.JComboBox;
import javax.swing.JFrame;
import javax.swing.JLabel;
import javax.swing.JTextArea;
import javax.swing.JTextField;

// JFrame eh a janela. ActionListener obriga a classe a ter o metodo actionPerformed

public class CanteenOrder extends JFrame implements ActionListener {

  private final String[] lanches = {"Pastel", "Suco", "Bolo"};
  private final int[] precos = {8, 5, 6};
  private int total = 0;

  // Componentes da tela

  private final JTextField campoNome = new JTextField(10);
  private final JComboBox<String> caixaLanches = new JComboBox<>(lanches);
  private final JLabel textoPreco = new JLabel("Preco: 8");
  private final JButton botaoAdicionar = new JButton("Adicionar");
  private final JButton botaoLimpar = new JButton("Limpar");
  private final JTextArea areaPedidos = new JTextArea(8, 30);
  private final JLabel textoTotal = new JLabel("Total: 0");

  public CanteenOrder() {
    setTitle("Cantina");
    setSize(400, 300);
    setLayout(new FlowLayout()); // Um componente ao lado do outro
    setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE); // Fechar a janela termina o programa

    add(new JLabel("Nome:"));
    add(campoNome);
    add(caixaLanches);
    add(textoPreco);
    add(botaoAdicionar);
    add(botaoLimpar);
    add(areaPedidos);
    add(textoTotal);

    // Registro: diz a cada componente quem deve ser avisado (this = esta classe)

    botaoAdicionar.addActionListener(this);
    botaoLimpar.addActionListener(this);
    caixaLanches.addActionListener(this);

    // MouseListener exige 5 metodos. MouseAdapter ja traz todos vazios,
    // entao basta escrever os que interessam

    textoTotal.addMouseListener(new MouseAdapter() {
      @Override
      public void mouseEntered(MouseEvent evento) {
        textoTotal.setForeground(Color.BLUE);
      }

      @Override
      public void mouseExited(MouseEvent evento) {
        textoTotal.setForeground(Color.BLACK);
      }
    });
  }

  // Reacao: getSource diz qual componente gerou o evento

  @Override
  public void actionPerformed(ActionEvent evento) {
    if (evento.getSource() == botaoAdicionar) {
      adicionar();
    } else if (evento.getSource() == botaoLimpar) {
      limpar();
    } else {
      textoPreco.setText("Preco: " + precos[caixaLanches.getSelectedIndex()]);
    }
  }

  private void adicionar() {
    String nome = campoNome.getText();
    if (nome.isEmpty()) {
      areaPedidos.append("Informe o nome\n");
      return;
    }
    int escolhido = caixaLanches.getSelectedIndex(); // Posicao na caixa, a partir de 0
    total = total + precos[escolhido];
    areaPedidos.append(nome + ": " + lanches[escolhido] + "\n");
    textoTotal.setText("Total: " + total);
    campoNome.setText("");
  }

  private void limpar() {
    total = 0;
    areaPedidos.setText("");
    textoTotal.setText("Total: 0");
  }

  public static void main(String[] args) {
    new CanteenOrder().setVisible(true); // Mostra a janela e espera os eventos
  }
}

// RESPOSTA DO ITEM 3
//
// a) area: "Informe o nome". Total: 0
// b) preco muda para 5, area ganha "Ana: Suco". Total: 5
// c) preco muda para 8, area ganha "Davi: Pastel". Total: 13
// d) o texto do total fica azul, e volta a ficar preto quando o mouse sai
// e) area vazia. Total: 0
//
// RESPOSTA DO ITEM 4
//
// Quem chama actionPerformed eh o Swing, quando o evento acontece. Nosso codigo
// apenas registra o listener, por isso se diz que o controle eh invertido.
// O laco nao aparece no codigo: fica dentro do Swing, que espera eventos e avisa
// os listeners. O programa nao tem fim predeterminado, termina quando o usuario
// fecha a janela.
