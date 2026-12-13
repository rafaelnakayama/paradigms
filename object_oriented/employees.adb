-- QUESTAO (pacote, tipo tagged, heranca e polimorfismo)
-- Sobre os funcionarios de uma empresa:
-- 1. crie um pacote com o tipo Funcionario, escondendo os atributos;
-- 2. escreva Iniciar, que preenche os dados, e Pagamento, que retorna o salario;
-- 3. crie o tipo Gerente, que herda de Funcionario e tem um bonus;
-- 4. sobrescreva Pagamento para somar o bonus;
-- 5. escreva Mostrar, que aceita qualquer tipo de funcionario;
-- 6. conte quantos funcionarios foram iniciados.
-- Explique como Ada representa classe, objeto e vinculacao dinamica.

with Ada.Text_IO; use Ada.Text_IO;

procedure Employees is

   -- Ada nao tem a palavra class: a classe eh um pacote com um tipo tagged
   -- Esta primeira parte (especificacao) diz o que o pacote oferece

   package Empresa is

      type Funcionario is tagged private; -- tagged: permite heranca

      procedure Iniciar (F : in out Funcionario; Codigo, Salario : in Integer);
      function Pagamento (F : in Funcionario) return Integer;

      type Gerente is new Funcionario with private; -- Gerente herda de Funcionario

      procedure Definir_Bonus (G : in out Gerente; Valor : in Integer);
      overriding function Pagamento (G : in Gerente) return Integer;

      -- 'Class: Funcionario ou qualquer tipo que herde dele

      procedure Mostrar (F : in Funcionario'Class);

      function Total return Integer;

   private -- Encapsulamento: daqui para baixo ninguem de fora acessa

      type Funcionario is tagged record
         Codigo  : Integer := 0;
         Salario : Integer := 0;
      end record;

      type Gerente is new Funcionario with record
         Bonus : Integer := 0;
      end record;

   end Empresa;

   -- O body tem o codigo das operacoes

   package body Empresa is

      Quantidade : Integer := 0; -- Uma so para todos, como o static do Java

      procedure Iniciar (F : in out Funcionario; Codigo, Salario : in Integer) is
      begin
         F.Codigo := Codigo;
         F.Salario := Salario;
         Quantidade := Quantidade + 1;
      end Iniciar;

      function Pagamento (F : in Funcionario) return Integer is
      begin
         return F.Salario;
      end Pagamento;

      procedure Definir_Bonus (G : in out Gerente; Valor : in Integer) is
      begin
         G.Bonus := Valor;
      end Definir_Bonus;

      -- Funcionario (G) trata o G como Funcionario, igual ao super do Java

      overriding function Pagamento (G : in Gerente) return Integer is
      begin
         return Pagamento (Funcionario (G)) + G.Bonus;
      end Pagamento;

      procedure Mostrar (F : in Funcionario'Class) is
      begin
         Put_Line ("Codigo" & Integer'Image (F.Codigo) &
                   " recebe" & Integer'Image (F.Pagamento));
      end Mostrar;

      function Total return Integer is
      begin
         return Quantidade;
      end Total;

   end Empresa;

   use Empresa;

   -- Objetos: variaveis do tipo tagged

   Ana  : Funcionario;
   Davi : Gerente;

begin

   Ana.Iniciar (1, 2000);
   Davi.Iniciar (2, 2000); -- Iniciar foi herdado
   Davi.Definir_Bonus (500);

   Mostrar (Ana);
   Mostrar (Davi);
   Put_Line ("Total:" & Integer'Image (Total));

end Employees;

-- Saida:
-- Codigo 1 recebe 2000
-- Codigo 2 recebe 2500
-- Total: 2

-- Classe: pacote com um tipo tagged e suas operacoes. Objeto: variavel desse tipo.
-- Vinculacao dinamica: em Mostrar, F pode ser Funcionario ou Gerente. Qual
-- Pagamento executar eh decidido durante a execucao, pelo tipo real do objeto.
