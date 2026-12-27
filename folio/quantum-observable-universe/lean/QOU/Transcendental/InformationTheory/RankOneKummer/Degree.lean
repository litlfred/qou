import QOU.Transcendental.InformationTheory.RankOneKummer.EntireLogarithm
import QOU.Transcendental.InformationTheory.RankOneKummer.IntegerPeriod
import Mathlib.Analysis.Complex.Periodic

/-!
# Holomorphic functions without zeros on `ℂ ∖ {0}`

Archimedean step: T3 `exists_zpow_mul_exp`. Pull the function back along `w ↦ exp (2πi w)`, take
an entire logarithm `H`, and read the integer `k` from `H (w + 1) - H w = 2πi k`. The function
`H w - 2πi k w` has period `1`, so it descends to `ℂ ∖ {0}`.
-/

namespace QOU.QGeometricLanglands.RankOne

open Complex Function

/-- **Every holomorphic function without zeros on `ℂ ∖ {0}` is `z ^ k * exp (h z)`**, with `k` an
integer and `h` holomorphic on `ℂ ∖ {0}`. -/
theorem exists_zpow_mul_exp {f : ℂ → ℂ} (hd : DifferentiableOn ℂ f {0}ᶜ)
    (h0 : ∀ z, z ≠ 0 → f z ≠ 0) : ∃ (k : ℤ) (h : ℂ → ℂ), DifferentiableOn ℂ h {0}ᶜ ∧
      ∀ z, z ≠ 0 → f z = z ^ k * exp (h z) := by
  have hq1 : ∀ w, Periodic.qParam 1 w = exp (2 * Real.pi * I * w) := fun w => by
    simp [Periodic.qParam]
  have hne : ∀ w, Periodic.qParam 1 w ≠ 0 := fun w => Periodic.qParam_ne_zero w
  have hadd : ∀ w, Periodic.qParam 1 (w + 1) = Periodic.qParam 1 w := fun w => by
    rw [hq1, hq1, mul_add, mul_one, exp_add, exp_two_pi_mul_I, mul_one]
  have hcomp : ∀ {f : ℂ → ℂ}, DifferentiableOn ℂ f {0}ᶜ →
      Differentiable ℂ fun w => f (Periodic.qParam 1 w) := fun hf w =>
    (hf.differentiableAt (isOpen_compl_singleton.mem_nhds (hne w))).comp w
      (Periodic.differentiable_qParam w)
  obtain ⟨H, hH, hexp⟩ := exists_exp_eq (hcomp hd)
    fun w => h0 _ (hne w)
  obtain ⟨k, hk⟩ := exists_int_of_exp_eq_one (D := fun w => H (w + 1) - H w)
    ((hH.comp (differentiable_id.add_const 1)).sub hH) fun w => by
      rw [exp_sub, hexp, hexp, hadd]
      exact div_self (h0 _ (hne w))
  set G : ℂ → ℂ := fun w => H w - k * (2 * Real.pi * I * w) with hGdef
  have hG : Differentiable ℂ G :=
    hH.sub ((differentiable_id.const_mul _).const_mul _)
  have hper : Periodic G ((1 : ℝ) : ℂ) := fun w => by
    have := hk w
    simp only [hGdef, ofReal_one]
    linear_combination this
  refine ⟨k, Periodic.cuspFunction 1 G, fun z hz => ?_, fun z hz => ?_⟩
  · obtain ⟨w, rfl⟩ : ∃ w, Periodic.qParam 1 w = z :=
      ⟨_, Periodic.qParam_right_inv one_ne_zero hz⟩
    exact (Periodic.differentiableAt_cuspFunction one_ne_zero hper (hG w)).differentiableWithinAt
  · obtain ⟨w, rfl⟩ : ∃ w, Periodic.qParam 1 w = z :=
      ⟨_, Periodic.qParam_right_inv one_ne_zero hz⟩
    rw [Periodic.eq_cuspFunction one_ne_zero hper, ← hexp w, hq1, ← exp_int_mul,
      ← exp_add]
    congr 1
    simp only [hGdef]
    ring

end QOU.QGeometricLanglands.RankOne
