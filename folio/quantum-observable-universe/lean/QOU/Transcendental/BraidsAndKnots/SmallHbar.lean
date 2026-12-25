import QOU.Transcendental.BraidsAndKnots.SmallHbar.NormSubOneLtHalf
import QOU.Transcendental.BraidsAndKnots.KZPentagon

/-!
# Quantitative bound `‖Φ_KZ(A, B) − 1‖ ≤ F(a)` for small residues

Stage S4 of bean `qou-zoyv` (small-`ℏ` route to the duals of `D_ℏ`). For residues with
`‖A‖, ‖B‖ ≤ a`, `a < 1/4`:

* `norm_coeff_le_small`: the normalised formal solution of `kzM0 A B` has
  `‖H_{k+1}‖ ≤ β (1 + β)^k`, `β = a/(1 − 2a)`;
* `norm_series_half_sub_one`: `‖H(1/2) − 1‖ ≤ β/(1 − β) = a/(1 − 3a)`;
* `norm_Φ_sub_one_le`: `‖Φ(A, B) − 1‖ ≤ (1 + δₑ)² (1 + δ)(1 + δ') − 1`, with
  `δₑ = e^{a log 2} − 1`, `δ = a/(1 − 3a)`, `δ' = a/(1 − 4a)`. Here
  `Φ = (1/2)^{−B} H₁(1/2)^{−1} H₀(1/2) (1/2)^{A}`.

Base: complete normed `ℂ`-algebra with `‖1‖ = 1`. Sorry-free.

-- Ref: [leitner2026] beans/defs/qou-zoyv (stage S4)

This file is split into a chain under `SmallHbar/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; it is the chain end.
Names and namespaces are unchanged.

-/
/-- `NormedSpace.exp` lemmas need a `ℚ`-algebra structure; restrict scalars from `ℂ`
(Lean v4.35 port: Mathlib now states them over `ℚ`). -/
noncomputable local instance (priority := 10) normedAlgebraRatOfCR : NormedAlgebra ℚ R :=
  NormedAlgebra.restrictScalars ℚ ℂ R

