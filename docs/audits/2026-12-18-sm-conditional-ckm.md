# SM conditional B: `conj:common-scale-skew-cayley-ckm-texture` (S2 sibling, 2026-12-18)

DRAFT: preregistration section only; filled in below after the attacks ran.

## 0. Preregistration (written and committed before any Lean or probe ran)

Attacks to run, with the outcome stated in advance. No measured value enters any of them.

- P1 (Lean, standard). In any additive commutative group G, if three charges
  a, b, c have all three pairwise differences in {s, −s}, then s = 0 or 3s = 0.
  Expected: proved.
- P2 (Lean `decide`, standard). In ZMod 5, for s ≠ 0, no three charges are
  pairwise ±s-adjacent (the selection graph Cay(Z5, {±s}) is a 5-cycle, girth 5).
  Expected: proved.
- P3 (Lean `decide`, standard). In ZMod 5, every three distinct charges admit a
  step s ≠ 0, unique up to sign, for which the ±s-graph on them is connected;
  connected implies a path. Expected: proved. Comparison run for ZMod n,
  n = 3, 4, 6, 7: expected n = 3 has a triangle; n = 4 behaves like 5;
  n = 6, 7 have three-charge sets with no connecting step.
- P4 (Lean, standard). Two sectors whose generators are both supported on
  ±s-adjacent pairs of the same charges, and both connected, have the same
  zero pattern; in the ordering with the middle vertex second, z13 = 0 and the
  diagonal is 0 in both sectors. Expected: proved.
- P5 (Lean, standard). For a zero-diagonal skew-Hermitian 3 × 3 generator,
  Im det(I + K) = 2 Im(z13 · conj(z12 z23)): the tree-level θ̄ = 0 of the
  conditional is a zero-flux statement on the triangle, automatic on a tree.
  Expected: proved.
- P6 (bridge, framework). A zero-instance class naming the C5 selection-rule
  premise (generation charges in ZMod 5, one spurion step), proved to imply the
  texture part (z13 = 0 in both sectors, common ordering) of
  `ComplexSkewCayleyJarlskogClass`. Expected: conditional; the phase and
  positivity parts not derived.
