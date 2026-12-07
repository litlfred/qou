# Preregistration: Y-Delta face letter on a fresh strand and the edge-share exponent, scope (a)

Written and committed before any trace of these words was computed. mpf only (30 dps). Nothing wired, no fit.

## Literature first
Corpus only (corpus-search CLI unavailable): Potts star-triangle audit (a triangle <-> a star with a fresh centre vertex, edge count 3 <-> 3), PR 12251 (face letters on shared strands raise the trace, order dependent, because Markov's property needs a fresh strand), PR 12242 (exponent assumed one step per cell). Disclosed limitation.

## Construction (declared choices)
TL_n(delta), delta = q + 1/q, sigma = q - e, Markov trace tau, tau(sigma) = z_D (as in PR 12251, probe code reused). Complex = PR 12115 evaluator complex_for_a(A), Z = A//2. Strands 0..A-1 are the vertices; each triangle m gets a fresh strand f_m = A + m, appended after the vertex strands.
- W_e: edge letters C(u,v) on vertex strands, ordered by (v,u) (as PR 12251).
- Control V0: W_e followed, for each triangle in order, by sigma_{f-1} (the letter that touches only the previous strand and the fresh one). Markov's property then gives tau = z_D^{n_t} tau(W_e) exactly.
- V1 (one-letter face): W_e followed by C(i,f_m), i = smallest vertex of triangle m.
- V2 (Y-Delta star): W_e followed by C(i,f_m) C(j,f_m) C(k,f_m) for triangle (i<j<k) m: the star, three crossings on the fresh strand.
rho_X(A) = tau(W_X) / tau(W_e) (W_e computed on the same total strand count, i.e. identity on the fresh strands, tau of that equals the A-strand value). Per-face exponent e_X = ln|rho_X| / (n_t ln z_D).

## Feasibility, declared now
Dense TL_n has Catalan(n) states: A = 3, 4, 5 give n = 4, 8, 10 (feasible). A = 6, 7, 8 give n = 14, 17, 22 (infeasible in this implementation). The A = 6..8 part of the request is therefore NOT tested here and the audit will say so.

## Predictions declared now
P1: V0 reproduces rho = z_D^{n_t} to 1e-20 at A = 3, 4, 5 (control).
P2: V1 does not: |e_V1 - 1| > 0.1 for at least one A.
P3: V2: |e_V2 - 1| > 0.1 for at least one A; I do not expect the star's three conjugated letters to act as one Markov step.
P4: e_V2 changes by more than 10% under reversing the order of the faces' letters at some A.
## Verdict rules
"One Markov step per face" is supported by a construction only if |e - 1| <= 0.1 at A = 3, 4, 5 in both orders, and V0 does not count (it is a control that assumes the step). Scope (a): a fail excludes this letter choice only; a pass would exclude nothing about other words and would not derive the exponent.
