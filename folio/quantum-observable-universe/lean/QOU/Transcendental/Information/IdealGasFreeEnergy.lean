import QOU.Information.IdealGasSiteCounting
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

/-!
# The quantum ideal gas law at the archimedean layer

Archimedean half of `QOU.Information.IdealGasSiteCounting`, kept behind the transcendental
boundary (owner ruling 2026-11-27). The ring-level file proves that the divided-power partition
function `γ_N(U z)` is homogeneous of degree `N` in the site count. Here, over `ℝ`, the free
energy `F = -T log γ_N(U z)` turns that into `P V = N T`:

* `freeEnergy_scaling` — `F(U') - F(U) = -N T (log U' - log U)` exactly.
* `pV_eq_NT` — `-x F'(x) = N T` for the real extension, `x > 0`.
* `AnomalyCorrectedScaling`, `freeGas_anomaly_iff` — `P V = N T (1 + c)` holds for this free gas
  only with `c = 0`.

`T` is a free real parameter. On `ℝ` the divided-power structure on `⊤` is unique, so taking it
as a parameter loses nothing.

Archimedean step: T3 `freeEnergy_eq`. The remaining 4 statement(s) of this file are one per module in the `IdealGasFreeEnergy/` chain; import `QOU.Transcendental.Information.IdealGasFreeEnergy.FreeGasAnomalyIff` for all of them.

-/

namespace QOU.Information.IdealGasSiteCounting

open Real

section Archimedean

variable (hI : DividedPowers (⊤ : Ideal ℝ))

theorem dpow_pos (N : ℕ) {z : ℝ} (hz : 0 < z) : 0 < hI.dpow N z := by
  have h := hI.factorial_mul_dpow_eq_pow (n := N) (Submodule.mem_top (x := z))
  have hpos : 0 < (N.factorial : ℝ) * hI.dpow N z := by
    rw [h]; exact pow_pos hz N
  exact pos_of_mul_pos_right hpos (Nat.cast_nonneg _)

/-- Free energy `F = -T log Z`, evaluated after the archimedean step. -/
noncomputable def freeEnergy (T : ℝ) (N U : ℕ) (z : ℝ) : ℝ :=
  -T * Real.log (dpPartition hI N U z)

theorem freeEnergy_eq (T : ℝ) (N U : ℕ) (z : ℝ) (hU : 0 < U) (hz : 0 < z) :
    freeEnergy hI T N U z = -T * ((N : ℝ) * Real.log U + Real.log (hI.dpow N z)) := by
  have hUr : (0 : ℝ) < U := by exact_mod_cast hU
  unfold freeEnergy
  rw [dpPartition_eq hI N U z Submodule.mem_top,
    Real.log_mul (pow_pos hUr N).ne' (dpow_pos hI N hz).ne', Real.log_pow]


end Archimedean
end QOU.Information.IdealGasSiteCounting
