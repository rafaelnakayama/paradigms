% QUESTAO (fatos, regras, perguntas e recursao)
% Sobre uma universidade:
% 1. declare fatos leciona(Professor, Disciplina) e cursa(Aluno, Disciplina);
% 2. defina a regra aluno_de(Aluno, Professor);
% 3. defina a regra colegas(A, B), em que ninguem eh colega de si mesmo;
% 4. declare fatos prerequisito(Antes, Depois) e defina de forma recursiva
%    precisa(Disciplina, Anterior), contando os prerequisitos indiretos;
% 5. escreva perguntas para cada regra.
% Explique a diferenca entre um fato e uma regra.

% Fatos: sempre verdadeiros. Constante comeca com letra minuscula

leciona(andre, paradigmas).
leciona(bruna, calculo).
leciona(carlos, grafos).

cursa(ana, paradigmas).
cursa(ana, calculo).
cursa(davi, paradigmas).
cursa(elisa, grafos).
cursa(fabio, calculo).

prerequisito(algoritmos, estruturas). % algoritmos vem antes de estruturas
prerequisito(estruturas, grafos).
prerequisito(grafos, compiladores).

% Regras: :- significa "se", a virgula significa "e"
% A variavel Disciplina repetida obriga os dois fatos a falarem da mesma disciplina

aluno_de(Aluno, Professor) :-
    cursa(Aluno, Disciplina),
    leciona(Professor, Disciplina).

colegas(A, B) :-
    cursa(A, Disciplina),
    cursa(B, Disciplina),
    A \= B. % Diferente: fica no final, quando A e B ja tem valor

% Recursividade: duas clausulas com o mesmo nome funcionam como "ou"

precisa(Disciplina, Anterior) :- % Caso base: prerequisito direto
    prerequisito(Anterior, Disciplina).
precisa(Disciplina, Anterior) :- % Passo: prerequisito do prerequisito
    prerequisito(Meio, Disciplina),
    precisa(Meio, Anterior).

% Perguntas (digitar no swipl, o ; pede a proxima resposta)

% ?- aluno_de(ana, carlos).        false
% ?- aluno_de(Aluno, andre).       Aluno = ana ; Aluno = davi
% ?- colegas(ana, Colega).         Colega = davi ; Colega = fabio
% ?- precisa(compiladores, D).     D = grafos ; D = estruturas ; D = algoritmos

% Fato x regra: o fato eh verdadeiro sozinho, sem condicao. A regra so eh
% verdadeira se tudo que vem depois do :- tambem for.
