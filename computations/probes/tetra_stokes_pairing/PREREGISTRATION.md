# Preregistration: tetrahedral Stokes cell, dual pairing, dropped eigen-weights (2026-12-05)

Written and committed BEFORE the probe is run. Scope (a) diagnostic. Nothing is wired. No measured value
enters a statement; AME2020 deficit figures are the comparison boundary only (uniform ~21 % under-binding
for A >= 16, PR 12110; strong volume ratio 0.63, `2026-12-05-binding-error-structure.md`).

## Question
Does the pairing tr_M = sum_lambda y_lambda chi_lambda, evaluated on the tetrahedral Stokes cell
(4 vertices = nucleons of 3 colour strands, 6 edges, 4 faces, 1 cell = 12 strands) and read level by level
over S_{3A}, drop or mis-weight an eigen-space that the production per-cell weights
(w_edge = b_pair, w_face = b_pair*rho, w_tet = b_pair*rho^2, rho^2 = [2][3]/[4]) implicitly keep?

## Steps (all exact `Fraction` arithmetic, q = proton pin as a decimal string)
S1 Shape census, n = 3A for A = 1..4, partitions of n: Ocneanu weight y_lambda(q,z) by the closed form
   in `QOU/SchurWeyl/OcneanuWeight.lean`; check sum f^lambda y_lambda = 1 (normalisation) for each z.
   z in {z_D = q^3/(q^2+1) (ruled), z = q (augmentation), z = 1 (retired)}.  12 cells.
S2 Report, BEFORE any binding number: number of shapes with y = 0, and the classical Plancherel mass and
   the Markov mass f^lambda y_lambda carried by shapes with >= 3 rows.
S3 Colour-singlet channel: the SU(3) singlet in W^{(x)3A} is the rectangle (A,A,A) (Lambda^3 W per nucleon).
   Report f y at (A,A,A) for A = 1..4 and the three z.  12 numbers.
S4 Cell ladder: compare the exact ratios of S3 values between consecutive cell sizes (A=1->2->3->4) with the
   production ladder rho (edge->face->tet).  Declared comparison count: 3 consecutive ratios x 3 z = 9.
Total reported numbers: 33. Comparisons to production rho: 9. Comparisons to the deficit factor: none
   chosen by value; the deficit is quoted only as the boundary.

## Predictions (written before running)
P1 Under z_D every shape with >= 3 rows has y = 0 exactly (known, Lean), so S2 mass on >= 3 rows is 0 and
   the whole unit mass sits on <= 2-row shapes.
P2 Consequently the colour-singlet rectangle (A,A,A) has y = 0 at z_D for every A: the pairing at the ruled
   convention gives the colour singlet zero weight.  (This is R3 of `2026-12-05-character-coverage-vs-accuracy-gaps.md`.)
P3 At z = q only the one-row shape survives; at z = 1 all shapes survive, and (A,A,A) is nonzero.
P4 No S4 ratio equals rho to 1 %; reported either way.

## Classification
A zero at z_D is scope (b) only for the TL quotient (proved invariant: three-row vanishing, Lean).
Anything about production weights is scope (a). A nonzero value at z = 1 or z = q is a diagnostic about a
convention the owner ruled out of the base; it is not a candidate to wire.
## Rules
No fitting, no choice by comparison with AME, no Derived row, no Conditional row without a compiled class.
