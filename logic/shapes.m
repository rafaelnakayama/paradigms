% QUESTAO (tipos, modos e determinismo)
% Sobre figuras geometricas:
% 1. defina o tipo figura, que eh um circulo (raio) ou um retangulo (lados);
% 2. defina a funcao area;
% 3. defina o predicado grande, verdadeiro se a area for maior que 10;
% 4. defina o predicado catalogo, com 3 figuras e seus nomes;
% 5. defina nome_grande, que encontra os nomes das figuras grandes;
% 6. defina de forma recursiva soma_areas, que recebe uma lista de figuras.
% Explique o que Mercury exige e Prolog nao.

:- module shapes. % Mesmo nome do arquivo
:- interface. % O que o modulo mostra para fora
:- import_module io.

:- pred main(io::di, io::uo) is det.

:- implementation. % O codigo em si
:- import_module float, list, solutions, string.

% Tipo: o ; significa "ou"

:- type figura
    --->    circulo(float)
    ;       retangulo(float, float).

% Funcao: devolve um valor. Uma clausula para cada forma do tipo

:- func area(figura) = float.

area(circulo(Raio)) = 3.14 * Raio * Raio.
area(retangulo(Base, Altura)) = Base * Altura.

% Predicado: in eh entrada, out eh saida
% semidet: pode falhar, tem no maximo uma resposta

:- pred grande(figura::in) is semidet.

grande(Figura) :- area(Figura) > 10.0.

% multi: uma ou mais respostas

:- pred catalogo(string::out, figura::out) is multi.

catalogo("moeda", circulo(1.0)).
catalogo("mesa", retangulo(2.0, 6.0)).
catalogo("piscina", circulo(3.0)).

% nondet: zero ou mais respostas

:- pred nome_grande(string::out) is nondet.

nome_grande(Nome) :-
    catalogo(Nome, Figura),
    grande(Figura).

% det: sempre exatamente uma resposta

:- pred soma_areas(list(figura)::in, float::out) is det.

soma_areas([], 0.0). % Caso base: lista vazia
soma_areas([Figura | Resto], Soma) :-
    soma_areas(Resto, SomaResto),
    Soma = area(Figura) + SomaResto. % Aqui o = calcula, nao existe is

% !IO representa o estado da entrada e saida, passado de uma linha para outra
% solutions junta todas as respostas em uma lista ordenada

main(!IO) :-
    solutions(nome_grande, Nomes),
    io.write_string("Grandes: ", !IO),
    io.write_line(Nomes, !IO),
    soma_areas([circulo(1.0), retangulo(2.0, 6.0)], Soma),
    io.format("Soma das areas: %.2f\n", [f(Soma)], !IO),
    ( if grande(circulo(1.0)) then
        io.write_string("A moeda eh grande\n", !IO)
    else
        io.write_string("A moeda nao eh grande\n", !IO)
    ).

% Mercury x Prolog: Mercury exige declarar os tipos, os modos (in, out) e o
% determinismo (det, semidet, multi, nondet). Assim o compilador acha erros que
% em Prolog so aparecem executando. Mercury tambem tem um main e eh compilado,
% em vez de responder perguntas digitadas.
