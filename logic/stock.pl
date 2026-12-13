% QUESTAO (aritmetica, listas e negacao)
% Sobre o estoque de uma loja:
% 1. declare fatos produto(Nome, Preco, Quantidade);
% 2. defina faixa(Nome, Faixa): barato (menor que 50), medio (de 50 a menos
%    de 200) ou caro (200 ou mais);
% 3. defina total(Nome, Total), o preco vezes a quantidade;
% 4. defina em_falta(Nome), usando negacao;
% 5. defina de forma recursiva soma(Lista, Soma) e pertence(X, Lista);
% 6. defina valor_estoque(Valor), a soma do total de todos os produtos.
% Explique a diferenca entre = e is.

% Fatos

produto(caneta, 2, 100).
produto(mochila, 150, 4).
produto(monitor, 900, 2).
produto(caderno, 20, 0).

% Comparacao: menor ou igual se escreve =< (e nao <=)
% O _ eh uma variavel que nao interessa

faixa(Nome, barato) :- produto(Nome, Preco, _), Preco < 50.
faixa(Nome, medio) :- produto(Nome, Preco, _), Preco >= 50, Preco < 200.
faixa(Nome, caro) :- produto(Nome, Preco, _), Preco >= 200.

% Aritmetica: nao existe return, o resultado sai em um dos argumentos

total(Nome, Total) :-
    produto(Nome, Preco, Quantidade),
    Total is Preco * Quantidade.

% Negacao: \+ eh verdadeiro quando o Prolog nao consegue provar o que vem depois

disponivel(Nome) :- produto(Nome, _, Quantidade), Quantidade > 0.

em_falta(Nome) :- produto(Nome, _, _), \+ disponivel(Nome).

% Listas: [X|Resto] separa o primeiro do resto, igual ao (x:xs) do Haskell

soma([], 0). % Caso base: lista vazia
soma([X|Resto], Soma) :-
    soma(Resto, SomaResto),
    Soma is X + SomaResto.

pertence(X, [X|_]). % X eh o primeiro da lista
pertence(X, [_|Resto]) :- pertence(X, Resto). % ou esta no resto

% findall junta todas as respostas de uma pergunta em uma lista

valor_estoque(Valor) :-
    findall(Total, total(_, Total), Totais),
    soma(Totais, Valor).

% Perguntas

% ?- faixa(mochila, F).            F = medio
% ?- faixa(Nome, caro).            Nome = monitor
% ?- total(caneta, T).             T = 200
% ?- em_falta(Nome).               Nome = caderno
% ?- soma([1, 2, 3], S).           S = 6
% ?- pertence(5, [1, 2, 3]).       false
% ?- valor_estoque(V).             V = 2600

% = x is: o = so unifica, sem calcular (X = 1 + 2 responde X = 1+2).
% O is calcula o lado direito (X is 1 + 2 responde X = 3).
