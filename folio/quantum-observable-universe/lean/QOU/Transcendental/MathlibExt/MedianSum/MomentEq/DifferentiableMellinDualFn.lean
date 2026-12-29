import QOU.Transcendental.MathlibExt.MedianSum.MomentEq.ExpNegIsBigO

/-!
# Moments and the Dirichlet series of the second expansion: `differentiable_mellin_dualFn`

A step of `MomentEq`.

Archimedean step: T2 differentiable_mellin_dualFn
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology Asymptotics

namespace MathlibExt.MedianSum

/-- The Mellin transform of `dualFn` is entire. -/
theorem differentiable_mellin_dualFn {G : ℂ → ℂ} (hG : RayDecay G) (p : ℝ) :
    Differentiable ℂ (mellin (dualFn G p)) := fun s => by
  obtain ⟨C, ε, hε, hC, h⟩ := norm_dualFn_le hG p
  have hloc : LocallyIntegrableOn (dualFn G p) (Ioi 0) :=
    (continuousOn_dualFn hG p).locallyIntegrableOn measurableSet_Ioi
  refine mellin_differentiableAt_of_isBigO_rpow (a := s.re + 1) (b := s.re - 1) hloc ?_ (by
      linarith)
    ?_ (by linarith)
  · have h1 := (exp_neg_isBigO hε (-(s.re + 1) + (p + 2))).mul
      (isBigO_refl (fun s : ℝ => s ^ (-(p + 2))) atTop)
    refine (IsBigO.of_bound C ?_).trans (h1.congr' (EventuallyEq.refl _ _) ?_)
    · filter_upwards [eventually_gt_atTop 0] with t ht
      refine (h t ht).trans ?_
      rw [Real.norm_of_nonneg (by positivity)]
      gcongr C * (Real.exp ?_ * _)
      have := inv_pos.2 ht
      nlinarith
    · filter_upwards [eventually_gt_atTop 0] with t ht
      rw [← Real.rpow_add ht]; congr 1; ring
  · have h1 := ((exp_neg_isBigO hε (s.re - 1 - (p + 2))).comp_tendsto
      tendsto_inv_nhdsGT_zero).mul (isBigO_refl (fun s : ℝ => s ^ (-(p + 2))) (𝓝[>] 0))
    refine (IsBigO.of_bound C ?_).trans (h1.congr' (EventuallyEq.refl _ _) ?_)
    · filter_upwards [self_mem_nhdsWithin] with t ht
      have ht' : 0 < t := ht
      refine (h t ht).trans ?_
      simp only [Function.comp]
      rw [Real.norm_of_nonneg (by positivity)]
      gcongr C * (Real.exp ?_ * _)
      nlinarith
    · filter_upwards [self_mem_nhdsWithin] with t ht
      have ht' : 0 < t := ht
      simp only [Function.comp]
      rw [Real.inv_rpow ht'.le, ← Real.rpow_neg ht'.le, ← Real.rpow_add ht']; congr 1; ring

end MathlibExt.MedianSum
