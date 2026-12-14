# Preregistration: which channel do the brane's own U(1)s feed?

Date: 2026-12-13. Written before the probe ran. Follows the central-U(1) step
(`n43_central_u1_vector`): the strand `gl(1)` is the right shape but is the
writhe phase. Owner, 22:16Z: "contue". The remaining corpus sources of a `U(1)`
are on the brane itself. Does any of them feed the vector channel (`V·1`)?

Setting: spinor module `S = F1 ⊕ F(−1)` on the Podleś sphere, grading `Γ`
(corpus audit 2026-12-07 S2, Lean `torus_spinor_plus/minus`,
`spinor_total_weight_zero`). Channel parts of an even operator `diag(w₊, w₋)`:
vector `(w₊ + w₋)/2`, scalar `(w₊ − w₋)/2`.

Claims (exact sympy, symbolic `q`):

- H1. The right (Hopf/Reeb) torus generator on `S` is `diag(1, −1) = Γ`:
  vector part 0.
- H2. The total torus (orbital plus spin weight) acts trivially on `S`:
  vector part 0 and scalar part 0.
- H3. Every character of the torus lattice spanned by those two weights has
  vector part 0 on `S`. A nonzero vector part needs a character that is
  constant across `F1` and `F(−1)`, which is a global phase: the strand
  `gl(1)` of the previous step.
- H4. The left `U_q(su(2))` Casimir acts on each `S_l` as a scalar times the
  identity (vector channel), but it is C-even: it takes the same value on the
  dual `V_l*`. So it fails the C-odd requirement, as C1 did.

Decision rule: if H1–H4 hold, no U(1) on the brane, and no central left
element, supplies an identity-coupled, C-odd field. With the previous step this
covers every U(1) the corpus provides on the spinor module, and N43 stays
counted. If H4 fails (Casimir C-odd), it is re-examined as a carrier.

No measured value enters.
