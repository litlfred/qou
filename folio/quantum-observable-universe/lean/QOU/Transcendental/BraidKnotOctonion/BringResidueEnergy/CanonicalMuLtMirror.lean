import QOU.Transcendental.BraidKnotOctonion.BringResidueEnergy
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import QOU.Transcendental.BraidKnotOctonion.BringResidueEnergy.MirrorEqBar

/-!
# `BringResidueEnergy`, step 10 of 10: `canonical_mu_lt_mirror`

Split from `QOU.Transcendental.BraidKnotOctonion.BringResidueEnergy` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 canonical_mu_lt_mirror
-/

namespace QOU.MassTheory.BringResidueEnergy
open Real

/-- **At the canonical point the Bring energy is chiral**: under convention D, for `q > 1` and
`t = 2ℓ < 0`, `μ(t) < μ(−t)` (so `E(ℓ) = −log μ(2ℓ)` is the larger of the two). -/
theorem canonical_mu_lt_mirror (q t : ℝ) (hq : 1 < q) (ht : t < 0) :
    mu q ((q ^ 4 + q ^ 2 + 1) / (q ^ 2 + 1) ^ 2) (q ^ 2 / (q ^ 2 + 1) ^ 2) t
      < mu q ((q ^ 4 + q ^ 2 + 1) / (q ^ 2 + 1) ^ 2) (q ^ 2 / (q ^ 2 + 1) ^ 2) (-t) := by
  have hs := chiral_split q ((q ^ 4 + q ^ 2 + 1) / (q ^ 2 + 1) ^ 2) (q ^ 2 / (q ^ 2 + 1) ^ 2) t
  have h1 := chiral_sign_canonical q t hq ht
  have h2 : 0 < (q ^ 4 + q ^ 2 + 1) / (q ^ 2 + 1) ^ 2
      - cos (π * t) * (q ^ 2 / (q ^ 2 + 1) ^ 2) := by
    simpa only [div_eq_mul_inv] using chiral_factor_pos_conventionD q (cos (π * t)) _
      (mul_inv_cancel₀ (by positivity)) (cos_le_one _)
  nlinarith [mul_neg_of_neg_of_pos h1 h2]
end QOU.MassTheory.BringResidueEnergy
