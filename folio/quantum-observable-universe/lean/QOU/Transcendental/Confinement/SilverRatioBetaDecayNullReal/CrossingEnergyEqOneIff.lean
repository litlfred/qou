import QOU.Transcendental.Confinement.SilverRatioBetaDecayNullReal.HoefsmitBSquaredAtSilverRatio
import QOU.Confinement.silver_ratio_beta_decay_null
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# `SilverRatioBetaDecayNullReal`, step 3 of 6: `crossing_energy_eq_one_iff`

Split from `QOU.Transcendental.Confinement.SilverRatioBetaDecayNullReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 crossing_energy_eq_one_iff
-/

set_option autoImplicit false
set_option linter.dupNamespace false
namespace QOU.ParticleInteractions.SilverRatioBetaDecayNull

/-- **Unit crossing energy pins `q` to the silver ratio.** -/
theorem crossing_energy_eq_one_iff (q : ℝ) (hq : 0 < q) :
    crossingEnergy q = 1 ↔ q = 1 + Real.sqrt 2 := by
  have hq0 : q ≠ 0 := ne_of_gt hq
  have hs : Real.sqrt 2 * Real.sqrt 2 = 2 :=
    Real.mul_self_sqrt (by norm_num : (0 : ℝ) ≤ 2)
  have hs_pos : (0 : ℝ) < Real.sqrt 2 := Real.sqrt_pos.mpr (by norm_num)
  constructor
  · intro h
    have h2 : q - 1 / q = 2 := by
      unfold crossingEnergy heckeSkein at h; linarith
    have hquad : q ^ 2 - 2 * q - 1 = 0 := by
      have hmul : (q - 1 / q) * q = 2 * q := by rw [h2]
      have hexp : (q - 1 / q) * q = q ^ 2 - 1 := by field_simp
      rw [hexp] at hmul; linarith
    have hfac : (q - 1 - Real.sqrt 2) * (q - 1 + Real.sqrt 2) = 0 := by
      have hexpand : (q - 1 - Real.sqrt 2) * (q - 1 + Real.sqrt 2)
          = q ^ 2 - 2 * q + 1 - Real.sqrt 2 * Real.sqrt 2 := by ring
      rw [hexpand, hs]; linarith
    have hs_gt1 : (1 : ℝ) < Real.sqrt 2 := by
      rw [show (1 : ℝ) = Real.sqrt 1 from Real.sqrt_one.symm]
      exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)
    rcases mul_eq_zero.mp hfac with h1 | h1
    · linarith
    · exfalso; linarith
  · intro h
    subst h
    unfold crossingEnergy heckeSkein
    have hden : (1 : ℝ) + Real.sqrt 2 ≠ 0 := by positivity
    rw [div_eq_one_iff_eq (by norm_num : (2 : ℝ) ≠ 0)]
    field_simp
    linarith [hs]
end QOU.ParticleInteractions.SilverRatioBetaDecayNull
