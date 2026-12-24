# Does completing a triangle add exactly one crossing to the Tait word? (A <= 8)

Scope (a). Preregistered first: `computations/probes/edge_share_triangle_count/PREREGISTRATION_TAIT_WORD.md`. Probe `tait_word_probe.py`, witness `tait-word.witness.json`. Nothing wired.

## Literature first
Corpus only (corpus-search CLI unavailable: platform not mounted): the nuclear operator dictionary maps a crossing to one edge of the Tait graph; the Potts star-triangle audit's Y-Delta moves keep three edges. Neither gives a face its own crossing.

## Result (PR 12115 evaluator complexes, Z = A//2)
| A | n_e | n_t | n_tet | d n_e | d n_t | production interface letters |
|---|---|---|---|---|---|---|
| 3 | 3 | 1 | 0 | | | 2 |
| 4 | 6 | 4 | 1 | 3 | 3 | 3 |
| 5 | 8 | 5 | 1 | 2 | 1 | 4 |
| 6 | 11 | 8 | 2 | 3 | 3 | 5 |
| 7 | 14 | 10 | 2 | 3 | 2 | 6 |
| 8 | 18 | 14 | 2 | 4 | 4 | 7 |

All triangles have all three edges in the edge list and all tetrahedra have all four faces (closure holds, P1 confirmed).

- H_word fails (P3 confirmed): the production word has exactly A-1 interface letters (a chain), not n_e. At A = 3 it has 2 against 3 edges. The word does not contain the complex's edges, so it cannot carry a per-triangle crossing either.
- "One crossing per completed triangle" is not supported: d n_t equals d n_e at A = 4, 6, 8 only; at A = 5 the step adds 2 edges and 1 triangle, at A = 7 3 edges and 2 triangles.
- P4 was wrong: I predicted steps with d n_t > d n_e. None occur; d n_t <= d n_e at every step. Reported as a miss.
- Counts cannot separate H_edge (crossings = n_e) from H_face (n_e + n_t) because the corpus builds no Tait word with per-face letters; the dictionary gives edge = crossing and Y-Delta preserves the edge count, so under it a completed triangle adds one crossing only when it adds its third edge.
- Post hoc, not preregistered: n_e - n_t = 2, 2, 3, 3, 4, 4 for A = 3..8, i.e. floor((A+1)/2). Eight data points of arithmetic, no claim.

## Meaning for the exponent n_t/n_e
This gives no support to "one Markov step per triangle" from the word. The word-level route to the exponent stays open: a Tait word with a letter per face would have to be constructed, which the corpus does not do. Scope (a): no statement that it cannot be.
