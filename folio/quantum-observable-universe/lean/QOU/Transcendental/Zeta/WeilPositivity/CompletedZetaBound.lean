import QOU.Transcendental.MathlibExt.MellinGrowth.NormMellinLe
import QOU.Transcendental.MathlibExt.MellinGrowth.IntegrableOnExpMul
import Mathlib.NumberTheory.LSeries.RiemannZeta

/-!
# Growth of the completed zeta function

Step of Weil's criterion, `QOU.Transcendental.Zeta.WeilPositivity.RhIffWeilPositivity`.

Archimedean step: T3 completedZeta₀_bound
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Weil

open MeasureTheory Set Filter Topology MellinGrowth HurwitzZeta

/-- The kernel whose Mellin transform is `Λ₀` decays exponentially. -/
theorem zetaKernel_isBigO : ∃ p : ℝ, 0 < p ∧
    (hurwitzEvenFEPair 0).f_modif =O[atTop] fun t => Real.exp (-p * t) := by
  obtain ⟨p, hp, h⟩ := isBigO_atTop_evenKernel_sub 0
  refine ⟨p, hp, Asymptotics.IsBigO.congr' (f₁ := fun t => ((evenKernel 0 t - 1 : ℝ) : ℂ)) ?_ ?_
    EventuallyEq.rfl⟩
  · simpa using Complex.isBigO_ofReal_left.mpr h
  · filter_upwards [eventually_gt_atTop 1] with t ht
    simp [WeakFEPair.f_modif, hurwitzEvenFEPair, ht, not_lt.mpr ht.le, indicator]

/-- `Λ₀(s) = O(exp(C|s|²))` in the half plane `Re s ≥ 0`. -/
theorem completedZeta₀_bound : ∃ A C : ℝ, 0 < C ∧ 0 ≤ A ∧ ∀ s : ℂ, 0 ≤ s.re →
    ‖completedRiemannZeta₀ s‖ ≤ A * Real.exp (C * ‖s‖ ^ 2) := by
  obtain ⟨p, hp, ho⟩ := zetaKernel_isBigO
  have hi := integrableOn_exp_mul (c := p / 2) (half_lt_self hp)
    ((hurwitzEvenFEPair 0).toStrongFEPair.hasMellin 0).1 ho
  have hI := setIntegral_nonneg (μ := volume)
    (f := fun t : ℝ => Real.exp (p / 2 * t) * (t⁻¹ * ‖(hurwitzEvenFEPair 0).f_modif t‖))
    measurableSet_Ioi fun t (ht : 0 < t) => by positivity
  refine ⟨_, 1 / (2 * p), by positivity, hI, fun s hs => ?_⟩
  have h := norm_mellin_le (half_pos hp) hi (s := s / 2) (by simp; linarith)
  have hre : (s / 2).re = s.re / 2 := by simp
  have h2 : (s / 2).re ^ 2 / (p / 2) ≤ 1 / (2 * p) * ‖s‖ ^ 2 := by
    have : s.re ^ 2 ≤ ‖s‖ ^ 2 := by
      rw [← sq_abs s.re]; gcongr; exact Complex.abs_re_le_norm s
    rw [hre]
    calc (s.re / 2) ^ 2 / (p / 2) = 1 / (2 * p) * s.re ^ 2 := by field_simp; try ring
      _ ≤ _ := by gcongr
  have h3 : ‖completedRiemannZeta₀ s‖ ≤ ‖mellin (hurwitzEvenFEPair 0).f_modif (s / 2)‖ := by
    change ‖mellin (hurwitzEvenFEPair 0).f_modif (s / 2) / 2‖ ≤ _
    rw [norm_div]
    exact div_le_self (norm_nonneg _) (by norm_num)
  exact h3.trans (h.trans (mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr h2) hI))

end QOU.Transcendental.Zeta.Weil
