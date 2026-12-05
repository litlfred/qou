# Preregistration: does completing a triangle add exactly one crossing to the Tait word? (A <= 8)

Scope (a): a counting check of what the corpus words and complexes contain. Nothing is wired, no share rule is selected, no fit.
Written and committed before any count was run.

## Literature / corpus first
The corpus dictionary (docs/audits/2026-12-03-nuclear-operator-dictionary.md) maps a crossing to one EDGE of the checkerboard (Tait) graph; docs/audits/2026-12-05-potts-star-triangle-tait-weights.md gives Y-Delta moves that preserve the edge count (3 <-> 3). Neither assigns a crossing to a FACE. Corpus-search CLI unavailable (platform not mounted); this is a corpus-audit-only literature pass, disclosed.

## Quantities (per A = 3..8, from the PR 12115 evaluator complex, Z=N-balanced complex_for_a(A))
n_e edges, n_t triangles, n_tet tetrahedra; closure = every triangle's three edges are in edge_caps and every tet's four triangles are in tri_caps;
c_prod(A) = number of inter-nucleon (interface) letters of atom_braid_word_3A(Z,N,include_inter=True) minus the word with include_inter=False.

## Hypotheses (crossing count of the Tait word of the complex)
- H_edge: crossings = n_e; completing a triangle adds a crossing only through its third EDGE, so the increment of crossings from A to A+1 equals the increment of n_e, with no separate dependence on n_t.
- H_face: each triangle adds one crossing of its own, crossings = n_e + n_t.
- H_word: the production word's interface count is the crossing count of the complex, c_prod = n_e.

## Predictions declared now
P1 (closure): every triangle's edges lie in edge_caps for all A <= 8 (needed for H_edge to be well posed).
P2: n_t is not a function of n_e alone across A=3..8 only if triangles can close with no new edge; test: regress the increments, report whether Delta n_e = 0 occurs at a step where Delta n_t > 0.
P3: c_prod = A-1 (a chain), so c_prod = n_e only for A=3 (n_e=3? no: 2 vs 3) and fails for A>=4; I expect H_word to FAIL for every A >= 3.
P4: the question as stated, "a triangle completion adds exactly one crossing", is TRUE under H_edge only when the completing step adds exactly one edge; I expect steps where Delta n_t > Delta n_e (a new nucleon closes several triangles with its edges), so a per-triangle crossing is not supported by the edge dictionary.

## Verdict rules
Supported "one crossing per completed triangle" only if for every A step Delta(crossings) = Delta n_t under a stated crossing count that the corpus actually produces. Otherwise report the counts and which hypotheses survive. Scope (a): says nothing about the Markov exponent n_t/n_e being derived or not.
