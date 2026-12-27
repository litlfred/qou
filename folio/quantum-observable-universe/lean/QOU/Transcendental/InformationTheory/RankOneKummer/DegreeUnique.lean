import QOU.Transcendental.InformationTheory.RankOneKummer.IntegerPeriod
import Mathlib.Analysis.Complex.Periodic

/-!
# The power `z ^ k` is an exponential only for `k = 0`

Archimedean step: T3 `eq_zero_of_zpow_eq_exp`.
-/

namespace QOU.QGeometricLanglands.RankOne

open Complex Function

/-- If `z ^ k = exp (h z)` on `ℂ ∖ {0}` with `h` holomorphic there, then `k = 0`. -/
theorem eq_zero_of_zpow_eq_exp {k : ℤ} {h : ℂ → ℂ} (hh : DifferentiableOn ℂ h {0}ᶜ)
    (e : ∀ z, z ≠ 0 → z ^ k = exp (h z)) : k = 0 := by
  have hq1 : ∀ w, Periodic.qParam 1 w = exp (2 * Real.pi * I * w) := fun w => by
    simp [Periodic.qParam]
  have hne : ∀ w, Periodic.qParam 1 w ≠ 0 := fun w => Periodic.qParam_ne_zero w
  have hadd : ∀ w, Periodic.qParam 1 (w + 1) = Periodic.qParam 1 w := fun w => by
    rw [hq1, hq1, mul_add, mul_one, exp_add, exp_two_pi_mul_I, mul_one]
  have hcomp : ∀ {f : ℂ → ℂ}, DifferentiableOn ℂ f {0}ᶜ →
      Differentiable ℂ fun w => f (Periodic.qParam 1 w) := fun hf w =>
    (hf.differentiableAt (isOpen_compl_singleton.mem_nhds (hne w))).comp w
      (Periodic.differentiable_qParam w)
  have hD : Differentiable ℂ fun w =>
      (k : ℂ) * (2 * Real.pi * I * w) - h (Periodic.qParam 1 w) :=
    ((differentiable_id.const_mul _).const_mul _).sub (hcomp hh)
  obtain ⟨m, hm⟩ := exists_int_of_exp_eq_one hD fun w => by
    have h1 := e _ (hne w)
    rw [hq1, ← exp_int_mul, ← hq1] at h1
    rw [exp_sub, h1, div_self (exp_ne_zero _)]
  have h0 := hm 0
  have h1 := hm (0 + 1)
  simp only [hadd] at h1
  have h3 : (k : ℂ) * (2 * Real.pi * I) = 0 := by linear_combination h1 - h0
  rcases mul_eq_zero.mp h3 with h4 | h4
  · exact_mod_cast h4
  · exact absurd h4 two_pi_I_ne_zero

end QOU.QGeometricLanglands.RankOne
