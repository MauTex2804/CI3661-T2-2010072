% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 3: Compresión de listas
%  Nombre: Mauricio Teixeira
%  Carnet: 2010072
% =====================================================================
:- encoding(utf8).

comprimir([], []).
comprimir([X | Xs], [X-N | Resto]) :-
    contar(X, Xs, N, RestoXs),
    comprimir(RestoXs, Resto).

contar(X, [X | Xs], N, Resto) :- contar(X, Xs, N1, Resto), N is N1 + 1.
contar(X, [Y | Ys], 1, [Y | Ys]) :- X \== Y.
contar(_, [], 1, []).

expandir([], []).
expandir([X-N | Resto], L) :-
    N > 0,
    repetir(X, N, L1),
    expandir(Resto, L2),
    append(L1, L2, L).

repetir(_, 0, []).
repetir(X, N, [X | Resto]) :- N > 0, N1 is N - 1, repetir(X, N1, Resto).
