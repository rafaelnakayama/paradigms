-- QUESTAO (registro, array, parametros e excecao)
-- Sobre os produtos de uma loja:
-- 1. defina o tipo enumerado Categoria e o registro Produto;
-- 2. declare um array com 3 produtos;
-- 3. escreva a funcao Total, que retorna o valor do estoque;
-- 4. escreva o procedimento Vender, que diminui a quantidade de um produto;
-- 5. conte os produtos de cada categoria com case;
-- 6. trate com excecao a venda maior que o estoque.
-- Explique a diferenca entre in, out e in out.

with Ada.Text_IO; use Ada.Text_IO;

procedure Inventory is

   type Categoria is (Papelaria, Eletronico);

   type Produto is record
      Codigo     : Integer;
      Tipo       : Categoria;
      Preco      : Integer;
      Quantidade : Natural; -- Natural: inteiro que nao aceita negativo
   end record;

   type Lista is array (1 .. 3) of Produto;

   Estoque : Lista :=
     ((10, Papelaria, 2, 100),
      (20, Eletronico, 900, 2),
      (30, Papelaria, 20, 5));

   Papeis      : Natural := 0;
   Eletronicos : Natural := 0;

   -- Funcao: retorna um valor

   function Total (L : in Lista) return Integer is
      Soma : Integer := 0;
   begin
      for I in L'Range loop -- 'Range: os indices do array, de 1 a 3
         Soma := Soma + L (I).Preco * L (I).Quantidade;
      end loop;
      return Soma;
   end Total;

   -- Procedimento: nao retorna, altera o P recebido

   procedure Vender (P : in out Produto; Qtd : in Positive) is
   begin
      P.Quantidade := P.Quantidade - Qtd;
   end Vender;

begin

   Put_Line ("Total:" & Integer'Image (Total (Estoque)));

   Vender (Estoque (1), 40);
   Put_Line ("Restam:" & Integer'Image (Estoque (1).Quantidade));

   for I in Estoque'Range loop
      case Estoque (I).Tipo is
         when Papelaria  => Papeis := Papeis + 1;
         when Eletronico => Eletronicos := Eletronicos + 1;
      end case;
   end loop;

   Put_Line ("Papelaria:" & Integer'Image (Papeis));
   Put_Line ("Eletronico:" & Integer'Image (Eletronicos));

   Vender (Estoque (2), 5); -- So existem 2, a quantidade ficaria negativa

exception
   when Constraint_Error => -- Valor fora da faixa permitida pelo tipo
      Put_Line ("Erro: estoque insuficiente");

end Inventory;

-- in: so leitura. out: o procedimento devolve um valor por ele.
-- in out: le o valor recebido e devolve alterado.
