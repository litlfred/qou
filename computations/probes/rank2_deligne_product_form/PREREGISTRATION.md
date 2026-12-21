# Preregistration: product form of braided crossings on the quark strand U = V ⊗ W (2026-12-19)

Bean `qou-ijqk`. Carrier: class `RankTwoColourIsDeligneFactor`, field `product_form`, in
`QOU/StandardModel/RankTwoColourJunction/DeligneFactor.lean` (PR 15575, not yet on main).
Pure algebra. No measured value enters anything.

**Disclosure.** Exploratory symbolic runs of this question were made in a scratch directory
before this file was written (one numeric point q = 2, p = 3, then the symbolic case split).
This file fixes the method and the reported numbers for the committed probe, which is run
after this file is committed. The predictions below are therefore informed by those runs and
are not blind; they are written down so that the committed run can contradict them.

## Setting
V = R² with the U_q(gl₂) crossing g (Hecke: (g − q)(g + q⁻¹) = 0), W = R³ with the U_p(gl₃)
crossing h (same relation in p). Assume the gauge commutant on U ⊗ U is span{1, g} ⊗ span{1, h}
(quantum Schur–Weyl at generic q, p; this is an INPUT, not tested here), so a gauge-commuting
crossing is S = a + b·g + c·h + d·g·h. Product form `S = λ (X ⊗ Y)` is then a·d = b·c.

## Steps (exact, sympy over Q(p, q))
S1 Yang–Baxter on U^{⊗3} splits over the H₃ ⊗ H₃ blocks occurring in V^{⊗3} ⊗ W^{⊗3}:
   V side (3), (2,1); W side (3), (2,1), (1³). Write S in eigen-coordinates
   s_{αβ} = a + bα + cβ + dαβ, α ∈ {q, −q⁻¹}, β ∈ {p, −p⁻¹}. Invertible S: all four s ≠ 0.
S2 The 2-dim blocks (2,1)⊗(3), (2,1)⊗(1³), (3)⊗(2,1) force each ratio
   s_{−β}/s_{+β} (β = p, −p⁻¹) into {1, −q⁻², −q²} and s_{+,−p⁻¹}/s_{+,p} into {1, −p⁻², −p²}.
   Product form ⇔ the two q-side ratios are equal.
S3 For each of the 3·2·3 = 18 non-product ratio patterns, substitute into the (2,1)⊗(2,1)
   block (reduced Burau 2×2 representatives) and compute the ideal of the 16 YB entries in
   Q[p, q], saturated by p q (q² − 1)(q² + 1)(p² + 1)(p⁴ + p² + 1).
S4 Report per pattern: the gcd of the 16 entry numerators, and whether the saturated ideal is
   the unit ideal. Reported numbers: 18 gcds, 18 unit-ideal verdicts.

## Predictions
P1 All 18 saturated ideals are the unit ideal: for q, p outside the excluded locus every
   invertible gauge-commuting braided crossing has product form.
P2 The gcds carry only the excluded factors (q² − 1), (p² ± p + 1), powers of p, q: so the
   exceptions are q = ±1 and [3]_p = 0 (p² a primitive cube root of unity), not a curve such
   as p = q.

## Classification and scope
If P1 holds this is a proved reduction (scope b for the stated hypotheses): product_form
follows from the commutant input plus the genericity conditions. It does NOT prove the class:
the commutant identification and semisimplicity stay hypotheses, so bean `qou-ijqk` stays open.
