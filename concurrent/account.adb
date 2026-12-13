-- QUESTAO (tarefas, objeto protegido e rendezvous)
-- Uma conta comeca com saldo 500 e recebe depositos ao mesmo tempo:
-- 1. declare um subtipo Valor, de 0 a 10000;
-- 2. crie um objeto protegido Conta, com Depositar e Saldo;
-- 3. crie um tipo de tarefa Depositante, que deposita 100 tres vezes;
-- 4. crie uma tarefa Caixa, que recebe um aviso de cada depositante (rendezvous);
-- 5. execute dois depositantes e imprima o saldo depois que todos terminarem.
-- Explique por que nao ha condicao de corrida.

with Ada.Text_IO; use Ada.Text_IO;

procedure Account is

   subtype Valor is Integer range 0 .. 10_000;

   -- Objeto protegido: so uma tarefa por vez consegue alterar o Total

   protected Conta is
      procedure Depositar (V : in Valor); -- procedure pode alterar
      function Saldo return Valor;        -- function so le
   private
      Total : Valor := 500;
   end Conta;

   protected body Conta is
      procedure Depositar (V : in Valor) is
      begin
         Total := Total + V;
      end Depositar;

      function Saldo return Valor is
      begin
         return Total;
      end Saldo;
   end Conta;

begin

   -- O declare cria um bloco, que so termina quando as tarefas dele terminam
   -- Faz o papel do join() do Python

   declare

      -- Tarefa com entry: um ponto de encontro que as outras podem chamar

      task Caixa is
         entry Avisar (Id : in Integer);
      end Caixa;

      task type Depositante (Id : Integer);

      task body Caixa is
      begin
         for I in 1 .. 2 loop
            accept Avisar (Id : in Integer) do -- Espera alguem chamar Avisar
               Put_Line ("Depositante" & Integer'Image (Id) & " terminou");
            end Avisar;
         end loop;
      end Caixa;

      task body Depositante is
      begin
         for I in 1 .. 3 loop
            Conta.Depositar (100);
         end loop;
         Caixa.Avisar (Id); -- Rendezvous: espera o Caixa aceitar
      end Depositante;

      -- As tarefas comecam sozinhas, nao existe start()

      D1 : Depositante (1);
      D2 : Depositante (2);

   begin
      null; -- Nada a fazer aqui, apenas espera as tarefas
   end;

   Put_Line ("Saldo final:" & Integer'Image (Conta.Saldo)); -- Sempre 1100

end Account;

-- Nao ha condicao de corrida porque o objeto protegido garante exclusao mutua:
-- enquanto uma tarefa executa Depositar, a outra espera. Sem ele, as duas
-- poderiam ler o mesmo saldo, e um dos depositos seria perdido.
-- A ordem dos avisos pode mudar a cada execucao (nao determinismo), o saldo nao.
