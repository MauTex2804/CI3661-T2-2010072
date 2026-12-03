% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 1: Prelaciones
%  Nombre: Mauricio Teixeira
%  Carnet: 2010072
% =====================================================================
:- encoding(utf8).
:- dynamic prela/2.

prela(ma1111, ma1112).
prela(ma1111, ci2525).
prela(ci2525, ci2526).
prela(ci2525, ci2611).
prela(ci2526, ci2527).
prela(ci2611, ci2612).
prela(ci2612, ci2613).
prela(ci2612, ci3641).
prela(ci2613, ci3661).
prela(ci3641, ci3661).
prela(ci3641, ci3725).
prela(ci2527, ci3725).
prela(ci2613, ci3825).
prela(ci3725, ci4721).

prelacion_total(A, B) :- prela(A, B).
prelacion_total(A, B) :- prela(A, C), prelacion_total(C, B).

cadena(A, B, [A, B]) :- prela(A, B).
cadena(A, B, [A | Resto]) :- prela(A, C), cadena(C, B, Resto).

no_miembro(_, []).
no_miembro(X, [Y | L]) :- X \== Y, no_miembro(X, L).

cadena_segura(A, B, C) :- cadena_segura_aux(A, B, [A], C).
cadena_segura_aux(A, B, Vis, [A, B]) :- prela(A, B), no_miembro(B, Vis).
cadena_segura_aux(A, B, Vis, [A | Resto]) :-
    prela(A, C),
    no_miembro(C, Vis),
    cadena_segura_aux(C, B, [C | Vis], Resto).
