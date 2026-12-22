/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.MellinTransform
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Tactic

/-!
# The growth condition cannot be weakened to `A < π`

For `φ(z) = e^{iaz}` with `π/2 < a < π` the series is `exp(-e^{ia} x)`, which grows because `cos a < 0`.

Archimedean step: T3 `not_mellinConvergent_of_three_quarters`
-/

set_option autoImplicit false

namespace Complex.RamanujanMaster

open MeasureTheory Set Filter Topology

variable {φ : ℂ → ℂ} {A P C δ : ℝ}

/-- **The condition `A < π/2` cannot be weakened to `A < π`.** For `φ(z) = e^{iaz}`, `a = 3π/4`,
the growth bound holds with `A = a < π`, the series is `F(x) = exp(-e^{ia} x)` with
`|F(x)| = e^{|cos a| x} ≥ 1`, and `∫₀^∞ F(x) dx` diverges. -/
theorem not_mellinConvergent_of_three_quarters :
    ∃ (φ : ℂ → ℂ) (F : ℝ → ℂ), Differentiable ℂ φ ∧
      (∀ z : ℂ, ‖φ z‖ ≤ Real.exp (3 * Real.pi / 4 * |z.im|)) ∧
      (∀ x : ℝ, HasSum (fun k : ℕ => φ k * (-(x : ℂ)) ^ k / (k.factorial : ℂ)) (F x)) ∧
      ¬ MellinConvergent F 1 ∧ Gamma 1 * φ (-1) ≠ 0 := by
  set a : ℝ := 3 * Real.pi / 4 with ha
  have hpi := Real.pi_pos
  refine ⟨fun z => exp (a * I * z), fun x => exp (-(exp (a * I) * x)), by fun_prop, ?_, ?_, ?_, ?_⟩
  · intro z
    rw [norm_exp]
    refine Real.exp_le_exp.2 ?_
    have h1 : ((a : ℂ) * I * z).re = a * -z.im := by simp
    rw [h1]
    exact mul_le_mul_of_nonneg_left (neg_le_abs _) (by positivity)
  · intro x
    have h := NormedSpace.expSeries_div_hasSum_exp ℂ (-(exp (a * I) * x))
    rw [← exp_eq_exp_ℂ] at h
    convert h using 2 with k
    show exp (a * I * k) * (-(x : ℂ)) ^ k / _ = _
    rw [mul_comm ((a : ℂ) * I) k, exp_nat_mul, ← mul_pow]; ring_nf
  · intro h
    have hcos : Real.cos a ≤ 0 := Real.cos_nonpos_of_pi_div_two_le_of_le
      (by rw [ha]; linarith) (by rw [ha]; linarith)
    have h2 : IntegrableOn (fun _ : ℝ => (1 : ℝ)) (Ioi 0) := by
      refine Integrable.mono h aestronglyMeasurable_const ?_
      refine (ae_restrict_iff' measurableSet_Ioi).2 (ae_of_all _ fun x hx => ?_)
      have hx : 0 < x := hx
      rw [sub_self, cpow_zero, one_smul, norm_exp, norm_one]
      refine Real.one_le_exp ?_
      have h3 : (-(exp (a * I) * x)).re = -(Real.cos a * x) := by
        rw [neg_re, re_mul_ofReal, exp_ofReal_mul_I_re]
      rw [h3]; nlinarith
    rw [integrableOn_const_iff] at h2
    simp at h2
  · simp [Gamma_one, exp_ne_zero]

end Complex.RamanujanMaster
