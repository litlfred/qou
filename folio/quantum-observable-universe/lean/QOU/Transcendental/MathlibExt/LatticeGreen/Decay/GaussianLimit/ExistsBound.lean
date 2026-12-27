import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Symbol
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit.AbsHeatLe

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit`: `exists_bound`. -/

set_option autoImplicit false

open MeasureTheory Real Filter Topology

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)
variable {W} (F : W.Frame)

namespace Frame

/-- **The two regimes of the exponential bound.** -/
theorem exists_bound [DecidableEq ι] : ∃ ε > 0, ∀ t > 0, ∀ x, 0 < F.rad x →
    |W.heat t x| ≤ exp (-(ε * F.rad x ^ 2 / max t (F.rad x))) * W.heat t 0 := by
  have hS : 0 ≤ ∑ y ∈ W.w.support, F.rad y := Finset.sum_nonneg fun y _ => F.rad_nonneg y
  obtain ⟨M, hM0, hM⟩ : ∃ M > 0, ∀ y ∈ W.w.support, F.rad y ≤ M :=
    ⟨1 + ∑ y ∈ W.w.support, F.rad y, by linarith, fun y hy =>
      (Finset.single_le_sum (fun z _ => F.rad_nonneg z) hy).trans (by linarith)⟩
  obtain ⟨ε, hε, hε1, hε2⟩ : ∃ ε > 0, ε ≤ 1 / 2 ∧ ε * M ≤ 1 := by
    refine ⟨min (1 / 2) (1 / M), lt_min (by norm_num) (one_div_pos.2 hM0), min_le_left _ _, ?_⟩
    exact (mul_le_mul_of_nonneg_right (min_le_right _ _) hM0.le).trans
      (one_div_mul_cancel hM0.ne').le
  refine ⟨ε / 2, half_pos hε, fun t ht x hx => ?_⟩
  have hm : 0 < max t (F.rad x) := lt_max_of_lt_left ht
  have h1 : ε / max t (F.rad x) * F.rad x ≤ ε := by
    rw [div_mul_eq_mul_div, div_le_iff₀ hm]
    exact mul_le_mul_of_nonneg_left (le_max_right _ _) hε.le
  have h2 : ε / max t (F.rad x) * t ≤ ε := by
    rw [div_mul_eq_mul_div, div_le_iff₀ hm]
    exact mul_le_mul_of_nonneg_left (le_max_left _ _) hε.le
  have h := F.abs_heat_le ht.le (a := ε / max t (F.rad x)) (div_pos hε hm).le x hM
    ((mul_le_mul_of_nonneg_right h1 hM0.le).trans hε2) (h2.trans hε1)
  have e : ε / max t (F.rad x) * F.rad x ^ 2 / 2 = ε / 2 * F.rad x ^ 2 / max t (F.rad x) := by ring
  rwa [e] at h

end Frame

/-! ### The Gaussian limit -/

end Walk

end LatticeWalk.Decay
