% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 1: prelaciones
%  Nombre: Jose Alejandro Blanco
%  Carnet: 18-10979
% =====================================================================
:- encoding(utf8).
:- dynamic prela/2.     % para que las pruebas puedan agregar un ciclo

% ------------------------------------------------- hechos (no los cambies)
% prela(A, B): la materia A prela a la materia B, es decir, hay que
% aprobar A antes de poder inscribir B.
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

% ------------------------------------------------- tus predicados

% prelacion_total(?A, ?B)
% Es cierto si la materia A prela directa o indirectamente a la materia B.
prelacion_total(A, B) :-
    prela(A, B).
prelacion_total(A, B) :-
    prela(A, C),
    prelacion_total(C, B).

% cadena(?A, ?B, ?Camino)
% Es cierto si Camino es una lista de materias que comienza en A, termina
% en B y en la que cada materia prela directamente a la siguiente.
cadena(A, B, [A, B]) :-
    prela(A, B).
cadena(A, B, [A | Resto]) :-
    prela(A, C),
    cadena(C, B, Resto).

% no_miembro(+X, +Lista)
% Es cierto si el átomo X no pertenece a la lista de átomos Lista.
no_miembro(_, []).
no_miembro(X, [Y | Ys]) :-
    X \== Y,
    no_miembro(X, Ys).

% cadena_segura(+A, ?B, ?Camino)
% Es cierto si Camino es un camino de prelaciones desde A hasta B sin
% repetir materias.
cadena_segura(A, B, Camino) :-
    cadena_segura_aux(A, B, [A], Camino).

% cadena_segura_aux(+A, ?B, +Visitados, ?Camino)
% Es cierto si Camino es un camino de prelaciones desde A hasta B que no
% pasa por ninguna materia de Visitados.
cadena_segura_aux(A, B, Visitados, [A, B]) :-
    prela(A, B),
    no_miembro(B, Visitados).
cadena_segura_aux(A, B, Visitados, [A | Resto]) :-
    prela(A, C),
    no_miembro(C, Visitados),
    cadena_segura_aux(C, B, [C | Visitados], Resto).
