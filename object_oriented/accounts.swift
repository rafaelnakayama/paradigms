// QUESTAO (classe, encapsulamento, heranca e polimorfismo)
// Sobre as contas de um banco:
// 1. crie a classe Conta, com titular e saldo, sem permitir alterar o saldo por fora;
// 2. conte quantas contas foram criadas com uma variavel de classe;
// 3. escreva os metodos depositar e sacar. Sacar mais que o saldo gera um erro;
// 4. crie a subclasse ContaEspecial, que tem um limite e sobrescreve sacar;
// 5. guarde as duas em uma lista de Conta, saque 150 de cada uma e trate o erro.
// Explique onde aparecem a variavel polimorfica e a vinculacao dinamica.

// Erros: um enum que segue o protocolo Error

enum ErroConta: Error {
  case saldoInsuficiente
}

class Conta {
  static var totalContas = 0 // Variavel de classe: uma so para todas as contas

  let titular: String // let: constante. var: pode mudar
  fileprivate(set) var saldo: Double // Fora deste arquivo, so leitura

  // Construtor. self eh o this do Java

  init(titular: String, saldo: Double) {
    self.titular = titular
    self.saldo = saldo
    Conta.totalContas += 1
  }

  // O _ permite chamar depositar(50) em vez de depositar(valor: 50)

  func depositar(_ valor: Double) {
    saldo += valor
  }

  // throws: este metodo pode gerar um erro

  func sacar(_ valor: Double) throws {
    if valor > saldo {
      throw ErroConta.saldoInsuficiente
    }
    saldo -= valor
  }
}

// Heranca: ContaEspecial tem tudo que Conta tem, mais o limite

class ContaEspecial: Conta {
  let limite: Double

  init(titular: String, saldo: Double, limite: Double) {
    self.limite = limite // Primeiro os atributos da subclasse
    super.init(titular: titular, saldo: saldo) // Depois o construtor da superclasse
  }

  // override eh obrigatorio para sobrescrever

  override func sacar(_ valor: Double) throws {
    if valor > saldo + limite {
      throw ErroConta.saldoInsuficiente
    }
    saldo -= valor
  }
}

// Programa principal: Swift nao precisa de main

let contas: [Conta] = [
  Conta(titular: "Ana", saldo: 50),
  ContaEspecial(titular: "Davi", saldo: 50, limite: 200),
]

contas[0].depositar(50)

for conta in contas {
  do {
    try conta.sacar(150) // try: obrigatorio ao chamar um metodo com throws
    print("\(conta.titular): saldo \(conta.saldo)") // \( ) coloca o valor no texto
  } catch {
    print("\(conta.titular): saldo insuficiente")
  }
}

print("Contas criadas: \(Conta.totalContas)")

// Saida:
// Ana: saldo insuficiente
// Davi: saldo -100.0
// Contas criadas: 2

// Variavel polimorfica: conta eh do tipo Conta, mas tambem guarda uma
// ContaEspecial (principio da substituicao).
// Vinculacao dinamica: qual sacar executar eh decidido durante a execucao, pelo
// objeto guardado, e nao pelo tipo da variavel.
