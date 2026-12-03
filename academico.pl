% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 2: base de datos académica
%  Nombre: Mauricio Teixeira
%  Carnet: 2010072
% =====================================================================
:- encoding(utf8).

dicta(leonardo, ci3661).
dicta(kazuko,   ci3725).
dicta(kazuko,   ci2613).
dicta(junko,    ma1111).

cursa(madoka, ma1111).
cursa(madoka, ci2613).
cursa(madoka, ci3661).
cursa(homura, ci2613).
cursa(homura, ci3725).
cursa(homura, ci3661).
cursa(sayaka, ci2613).
cursa(sayaka, ci3661).
cursa(kyoko,  ma1111).
cursa(kyoko,  ci3725).
cursa(mami,   ci3725).

nota(madoka, ma1111, 77).
nota(madoka, ci2613, 62).
nota(homura, ci2613, 98).
nota(homura, ci3725, 91).
nota(sayaka, ci2613, 41).
nota(kyoko,  ma1111, 35).
nota(kyoko,  ci3725, 48).
nota(mami,   ci3725, 85).

requisitos(ci3661, [ci2613, ci3641]).
requisitos(ci3725, [ci3641, ci2527]).
requisitos(ci3825, [ci2613]).
requisitos(ma1112, [ma1111]).
requisitos(ci2525, [ma1111]).

profesor_de(P, E) :- dicta(P, M), cursa(E, M).

aprobado(E, M) :- nota(E, M, N), N >= 50.

aplazado(E) :- nota(E, _, N), N < 50.

aprobo_todas(_, []).
aprobo_todas(E, [M | Ms]) :- aprobado(E, M), aprobo_todas(E, Ms).

puede_inscribir(E, M) :- requisitos(M, Rs), aprobo_todas(E, Rs).

companeros(E1, E2) :- cursa(E1, M), cursa(E2, M), E1 \== E2.
