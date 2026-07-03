humano(socrates).
mortal(X) :- humano(X).

natural(0).
natural(s(N)) :- natural(N).

gosta(maria, pedro).
gosta(maria, livro(logica, autor(lisa))).
capital(brasil, brasilia).

tem(joao, bicicleta).
tem(emilia, bicicleta).

% BASE DE DADOS FAMILIAR E REGRAS

mãe(claudilene, amanda).
mãe(rossana, gabriela).
mãe(gabriela, aline).

pai(roberto, amanda).
pai(roberto, gabriela).
pai(mario, rossana).
pai(mario, joão).

% Regras de avós e ancestralidade

avô(X,Y) :- pai(X,Z), mãe(Z,Y).
avô(X,Y) :- pai(X,Z), pai(Z,Y).
avó(X,Y) :- mãe(X,Z), pai(Z,Y).
avó(X,Y) :- mãe(X,Z), mãe(Z,Y).

ancestral(X,Y) :- mãe(X,Y).
ancestral(X,Y) :- pai(X,Y).
ancestral(X,Y) :- mãe(X,Z), ancestral(Z,Y).
ancestral(X,Y) :- pai(X,Z), ancestral(Z,Y).

