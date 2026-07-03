% 1. BASE DE DADOS FAMILIAR E REGRAS SIMPLES

mãe(claudilene, amanda).
mãe(rossana, gabriela).
mãe(gabriela, aline).

pai(roberto, amanda).
pai(roberto, gabriela).
pai(mario, rossana).
pai(mario, joão).

% Regras de avós
avô(X,Y) :- pai(X,Z), mãe(Z,Y).
avô(X,Y) :- pai(X,Z), pai(Z,Y).

avó(X,Y) :- mãe(X,Z), pai(Z,Y).
avó(X,Y) :- mãe(X,Z), mãe(Z,Y).

% Determinação de gênero (Fatos e Regras)
feminino(X) :- mãe(X,_).
feminino(aline).
feminino(amanda).

masculino(X) :- pai(X,_).
masculino(joão).

% ==========================================
% 2. REGRAS RECURSIVAS: ANCESTRALIDADE
% ==========================================

ancestral(X,Y) :- mãe(X,Y).
ancestral(X,Y) :- pai(X,Y).
ancestral(X,Y) :- mãe(X,Z), ancestral(Z,Y).
ancestral(X,Y) :- pai(X,Z), ancestral(Z,Y).

% 3. OPERADORES DE CONTROLE: CUT E FAIL

% Adicionando mais filhos para o João para testar o Cut
pai(joão, ana).
pai(joão, carlos).
pai(joão, sofia).
pai(joão, pedro).

feminino(sofia).
feminino(ana).
masculino(carlos).
masculino(pedro).

% Exemplo de Cut (!): Retorna apenas o primeiro filho masculino e trava o backtracking.
primogênito(X,Y) :- pai(Y,X), masculino(X), !.

% Exemplo de Fail: Ana gosta de todas as flores, menos de cravo.
é_cravo(cravo).
flor(rosa).
flor(margarida).

gosta(ana,X) :- é_cravo(X), !, fail.
gosta(ana,X) :- flor(X).

% 4. COMPUTAÇÕES NUMÉRICAS E LISTAS

% Cálculo do Fatorial usando "is"
fatorial(1,1).
fatorial(X,Y) :- integer(X), X >= 2, X1 is X - 1, fatorial(X1,Y1), Y is X * Y1.

% Verifica se X é um elemento da lista
elem(X, [X|_]).
elem(X, [_|Y]) :- elem(X, Y).

% Concatena duas listas (L1 e L2 resultando em L3)
concat([],X,X).
concat([X|Y], Z, [X|W]) :- concat(Y,Z,W).
