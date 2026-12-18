/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Confinement.silver_ratio_beta_decay_null
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecificLimits.Basic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Archimedean `Real.sqrt 2` & `q → ∞` Volume-Term Companion for `SilverRatioBetaDecayNull`

Specializes the algebraic silver-ratio theorems of `QOU.Confinement.silver_ratio_beta_decay_null`
to `Real.sqrt 2` and proves the `q → ∞` limit `volTerm V q → V` (`epic qou-dk7p`).

-- Ref: [leitner2026] prop:neutron-qvalue-symbolic
-- Ref: [wenzl1988] doi:10.1007/BF01404457
-- Ref: [hoefsmit1974]
-/

set_option autoImplicit false
set_option linter.dupNamespace false

namespace QOU.ParticleInteractions.SilverRatioBetaDecayNull

/-- The silver ratio conjugates `1 ± √2` are roots of `q² - 2q - 1 = 0`. -/
theorem silver_ratio_polynomial_root :
    let q_plus : ℝ := 1 + Real.sqrt 2
    let q_minus : ℝ := 1 - Real.sqrt 2
    q_plus^2 - 2*q_plus - 1 = 0 ∧ q_minus^2 - 2*q_minus - 1 = 0 :=
  silver_ratio_polynomial_root_of_sq (Real.mul_self_sqrt (by norm_num : (0 : ℝ) ≤ 2))

/-- **At silver ratio, `b²` (Hoefsmit coupling squared) = `7/8` exactly.** -/
theorem hoefsmit_b_squared_at_silver_ratio :
    let q : ℝ := 1 + Real.sqrt 2
    (q^4 + q^2 + 1) / (q^2 + 1)^2 = 7/8 :=
  hoefsmit_b_squared_of_sq
    (Real.mul_self_sqrt (by norm_num : (0 : ℝ) ≤ 2))
    (by norm_num)
    (by positivity)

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

/-- **The unit-crossing-energy point is not on the unit circle.** -/
theorem crossing_energy_one_not_on_unit_circle (q : ℝ) (hq : 0 < q)
    (h : crossingEnergy q = 1) : |q| ≠ 1 := by
  rw [abs_of_pos hq]
  rintro rfl
  unfold crossingEnergy heckeSkein at h
  norm_num at h

/-- `ℏ_q → 1` as `q → ∞`. -/
theorem tendsto_hbarQ_atTop :
    Filter.Tendsto hbarQ Filter.atTop (nhds (1 : ℝ)) := by
  have h : Filter.Tendsto (fun q : ℝ => 1 - q⁻¹) Filter.atTop (nhds (1 - 0)) :=
    Filter.Tendsto.sub tendsto_const_nhds tendsto_inv_atTop_zero
  have e : hbarQ = fun q : ℝ => 1 - q⁻¹ := by funext q; simp [hbarQ, QStep.stepBwd]
  rw [e]
  simpa using h

/-- **The large-`q` limit returns the bare hyperbolic volume:** `Vol / ℏ_q² → Vol` as `q → ∞`. -/
theorem tendsto_volTerm_atTop (V : ℝ) :
    Filter.Tendsto (volTerm V) Filter.atTop (nhds V) := by
  have h1 : Filter.Tendsto (fun q : ℝ => (hbarQ q) ^ 2) Filter.atTop
      (nhds ((1 : ℝ) ^ 2)) := tendsto_hbarQ_atTop.pow 2
  have h2 : Filter.Tendsto (fun q : ℝ => V / (hbarQ q) ^ 2) Filter.atTop
      (nhds (V / (1 : ℝ) ^ 2)) :=
    Filter.Tendsto.div tendsto_const_nhds h1 (by norm_num)
  have e : volTerm V = fun q : ℝ => V / (hbarQ q) ^ 2 := rfl
  rw [e]
  simpa using h2

end QOU.ParticleInteractions.SilverRatioBetaDecayNull
