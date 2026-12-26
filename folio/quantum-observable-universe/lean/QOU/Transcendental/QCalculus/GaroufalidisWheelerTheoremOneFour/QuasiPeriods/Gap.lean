/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.QuasiPeriods.FaddeevRecipAddTau

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `gap`

The integrand under `y ↦ y + 1` and `y ↦ y + τ`.

Archimedean step: T3 `gap`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

/-- a point off an integer level stays away from the lattice -/
theorem gap {κ : ℝ} (hκ : ∀ n : ℤ, κ ≠ n) {ω : ℂ} (hω : ω.im ≠ 0) : ∃ ε > 0, ∀ b : ℝ, ε ≤ ‖1 - e (κ + b * ω)‖ := by
  have hne : ∀ b : ℝ, 0 < ‖1 - e (κ + b * ω)‖ := fun b => by
    rw [norm_pos_iff, sub_ne_zero]
    intro h
    obtain ⟨n, hn⟩ := e_eq_one h.symm
    have h1 := congrArg im hn
    simp [hω] at h1
    subst h1
    exact hκ n (by simpa using congrArg re hn)
  have hcont : Continuous fun b : ℝ => ‖1 - e (κ + b * ω)‖ :=
    (continuous_const.sub (continuous_e.comp (continuous_const.add (continuous_ofReal.mul continuous_const)))).norm
  have hexp : ∀ b : ℝ, ‖e (κ + b * ω)‖ = Real.exp (-(2 * Real.pi * (b * ω.im))) := fun b => by rw [norm_e]; simp
  have hbig : ∀ b : ℝ, |2 * Real.pi * (b * ω.im)| ≥ 1 → 1 / 2 ≤ ‖1 - e (κ + b * ω)‖ := fun b hb => by
    have e2 : (2:ℝ) ≤ Real.exp 1 := by linarith [Real.add_one_le_exp (1:ℝ)]
    rcases le_abs.1 hb with hb | hb
    · have h1 := norm_sub_norm_le (1:ℂ) (e (κ + b * ω))
      rw [norm_one, hexp] at h1
      have : Real.exp (-(2 * Real.pi * (b * ω.im))) ≤ 1 / 2 := by
        refine (Real.exp_le_exp.2 (neg_le_neg hb)).trans ?_
        rw [Real.exp_neg, ← one_div]; exact one_div_le_one_div_of_le (by norm_num) e2
      linarith
    · have h1 := norm_sub_norm_le (e (κ + b * ω)) 1
      rw [norm_one, hexp, norm_sub_rev] at h1
      have := Real.exp_le_exp.2 hb
      linarith
  set R := (2 * Real.pi * |ω.im|)⁻¹ with hR
  have hp : 0 < 2 * Real.pi * |ω.im| := by have := abs_pos.2 hω; positivity
  obtain ⟨b₀, -, hb₀⟩ := (isCompact_Icc (a := -R) (b := R)).exists_isMinOn ⟨0, by have := (inv_pos.2 hp).le; rw [← hR] at this; constructor <;> linarith⟩ hcont.continuousOn
  refine ⟨min (1 / 2) ‖1 - e (κ + b₀ * ω)‖, lt_min (by norm_num) (hne b₀), fun b => ?_⟩
  by_cases hb : b ∈ Icc (-R) R
  · exact (min_le_right _ _).trans (hb₀ hb)
  · refine (min_le_left _ _).trans (hbig b ?_)
    have : R < |b| := by by_contra hc; exact hb (abs_le.1 (not_lt.1 hc))
    rw [abs_mul (2 * Real.pi), abs_mul b, abs_of_pos (by positivity : 0 < 2 * Real.pi)]
    rw [hR, inv_lt_iff_one_lt_mul₀ hp] at this
    nlinarith

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
