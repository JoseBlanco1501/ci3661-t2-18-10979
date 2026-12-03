% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 3: compresión de listas
%  Nombre: Jose Alejandro Blanco
%  Carnet: 18-10979
% =====================================================================
:- encoding(utf8).

% comprimir(+Lista, ?Comprimida)
% Es cierto si Comprimida es la codificación por longitud de corridas de Lista,
% reemplazando cada corrida de elementos iguales consecutivos por Elemento-Cantidad.
comprimir([], []).
comprimir([X | Xs], Comprimida) :-
    comprimir_corrida(Xs, X, 1, Comprimida).

% comprimir_corrida(+Resto, +Elemento, +Cantidad, ?Comprimida)
% Es cierto si Comprimida completa la codificación de la corrida actual de
% Elemento (con Cantidad apariciones acumuladas) seguida del resto de la lista.
comprimir_corrida([], X, N, [X-N]).
comprimir_corrida([Y | Ys], X, N, Comprimida) :-
    X == Y,
    N1 is N + 1,
    comprimir_corrida(Ys, X, N1, Comprimida).
comprimir_corrida([Y | Ys], X, N, [X-N | Comprimida]) :-
    X \== Y,
    comprimir_corrida(Ys, Y, 1, Comprimida).

% expandir(+Comprimida, ?Lista)
% Es cierto si Lista es la expansión de los pares Elemento-Cantidad en Comprimida,
% donde cada Cantidad debe ser positiva.
expandir([], []).
expandir([X-N | Resto], Lista) :-
    N > 0,
    repetir_prefijo(X, N, Cola, Lista),
    expandir(Resto, Cola).

% repetir_prefijo(+Elemento, +Cantidad, ?Cola, ?Lista)
% Es cierto si Lista comienza con Cantidad copias consecutivas de Elemento
% seguidas de la sublista Cola.
repetir_prefijo(_, 0, Cola, Cola).
repetir_prefijo(X, N, Cola, [X | Resto]) :-
    N > 0,
    N1 is N - 1,
    repetir_prefijo(X, N1, Cola, Resto).
