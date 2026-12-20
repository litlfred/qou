# Lamb self-energy, two vertices: findings

Preregistration `PREREGISTRATION.md` (pushed before Lean and code).

- P1 held. `QOU/StandardModel/LambTwoVertex.lean` compiles (lean-direct, exit 0):
  `parity_conj`, `parity_compression` (axioms: propext), `first_order_odd` (propext),
  `one_photon_schur` (propext, Quot.sound). Ring-first, Mathlib only.
- P2 held. `two_vertex_toy.py`, exact over Q, ladder 2 + 4 + 4: odd coefficients t, t^3,
  t^5 of the compressed resolvent are zero; the t^2 coefficient equals G0 V G1 V G0; t^4 is
  nonzero (the next order is four vertices, the alpha^2 two-loop order).
- P3 as stated: the constant 2 alpha / (3 pi) is mode counting and is not derived here.

Reading. Given that the coupling changes photon number by one (affine response) and has
weight 1 (PR 14282 first commit), the level shift is the Schur complement onto the
no-photon block, and its leading term has exactly two vertices because the effective
operator is even in the coupling. Vertex count is no longer a free choice of the Lamb loop.
Still open: the relativistic matching constant 5/6 - 1/5 and the mode-counting constant.
