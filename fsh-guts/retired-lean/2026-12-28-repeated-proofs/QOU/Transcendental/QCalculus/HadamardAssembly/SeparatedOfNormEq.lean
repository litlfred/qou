import QOU.Transcendental.QCalculus.HadamardAssembly.ExistsSeparatedRadius
import QOU.Transcendental.QCalculus.HadamardMinimumModulus.SummableSqRpowNeg
import QOU.Transcendental.QCalculus.HadamardQuotient

/-!
# `HadamardAssembly`, step 3 of 7: `separated_of_norm_eq`

Split from `QOU.Transcendental.QCalculus.HadamardAssembly` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 separated_of_norm_eq
-/

open Filter Topology Set Function
namespace QOU.Mathlib.HadamardAssembly
open HadamardFactorization
open QOU.Mathlib.HadamardMinimumModulus (minModConst two_le_minModConst
  exp_neg_le_norm_weierstrassFactor_div growthD growthD_nonneg exponent_le_growthD
  add_rpow_le_two_rpow_mul)
section General
variable {ι : Type*} {a : ι → ℂ}

/-- On a separated circle, every point is separated from every zero. -/
theorem separated_of_norm_eq {σ r : ℝ}
    (hr : ∀ i, ‖a i‖ ^ (-σ) < |r - ‖a i‖|) {z : ℂ} (hz : ‖z‖ = r) (i : ι) :
    ‖a i‖ ^ (-σ) ≤ ‖z - a i‖ := by
  have := abs_norm_sub_norm_le z (a i)
  rw [hz] at this
  linarith [hr i]
end General
end QOU.Mathlib.HadamardAssembly
