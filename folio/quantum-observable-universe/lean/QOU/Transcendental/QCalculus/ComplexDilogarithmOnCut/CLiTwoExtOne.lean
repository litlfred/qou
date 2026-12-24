import QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut.ContinuousOnCLiTwoExtOfRealIcc

/-!
# `ComplexDilogarithmOnCut`, step 22 of 26: `cLiTwoExt_one`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexDilogarithmOnCut.lean`.

Archimedean step: T3 cLiTwoExt_one
-/

namespace QOU.MathlibExt
open _root_.MathlibExt

open Complex

/-- **`cLiTwoExt 1 = π²/6`.** Both `cLiTwoExt` and `cLiTwo` are continuous along
`[0,1]` and agree on `[0,1)`; the value at the branch point follows.

⚠ Neither `cLiTwoExt_eq_cLiTwo` (needs `‖y‖ < 1`) nor
`cLiTwoExt_eq_cLiTwo_of_norm_le_one` (needs `y ∈ notCut`) reaches `1` — it is
exactly the excluded point of both. The continuity above is what closes the gap,
and it exists only because step (1) supplied integrability at `x = 1`. -/
theorem cLiTwoExt_one : cLiTwoExt 1 = ((Real.pi ^ 2 / 6 : ℝ) : ℂ) := by
  have hne : (nhdsWithin (1 : ℝ) (Set.Ico 0 1)).NeBot := by
    rw [← mem_closure_iff_nhdsWithin_neBot]
    rw [closure_Ico (by norm_num : (0:ℝ) ≠ 1)]
    exact ⟨by norm_num, le_rfl⟩
  have hsub : Set.Ico (0:ℝ) 1 ⊆ Set.Icc 0 1 := Set.Ico_subset_Icc_self
  -- `cLiTwoExt` along the reals, restricted
  have h1 : ContinuousWithinAt (fun x : ℝ => cLiTwoExt ((x : ℝ) : ℂ)) (Set.Ico 0 1) 1 :=
    (continuousOn_cLiTwoExt_ofReal_Icc 1 ⟨by norm_num, le_rfl⟩).mono hsub
  -- `cLiTwo` along the reals, from continuity on the CLOSED ball
  have hmaps : Set.Icc (0:ℝ) 1 ⊆ (fun x : ℝ => ((x : ℝ) : ℂ)) ⁻¹' Metric.closedBall (0 : ℂ) 1 := by
    intro x hx
    simp only [Set.mem_preimage, Metric.mem_closedBall, dist_zero_right]
    rw [Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg hx.1]
    exact hx.2
  have h2on : ContinuousOn (fun x : ℝ => cLiTwo ((x : ℝ) : ℂ)) (Set.Icc 0 1) :=
    ContinuousOn.comp continuousOn_cLiTwo_closedBall
      Complex.continuous_ofReal.continuousOn hmaps
  have h2 : ContinuousWithinAt (fun x : ℝ => cLiTwo ((x : ℝ) : ℂ)) (Set.Ico 0 1) 1 :=
    (h2on 1 ⟨by norm_num, le_rfl⟩).mono hsub
  -- they agree on `[0,1)`, where the series converges
  have heqf : (fun x : ℝ => cLiTwo ((x : ℝ) : ℂ))
      =ᶠ[nhdsWithin (1:ℝ) (Set.Ico 0 1)] (fun x : ℝ => cLiTwoExt ((x : ℝ) : ℂ)) := by
    refine eventually_mem_nhdsWithin.mono fun x hx => ?_
    have hnorm : ‖((x : ℝ) : ℂ)‖ < 1 := by
      rw [Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg hx.1]
      exact hx.2
    exact (cLiTwoExt_eq_cLiTwo hnorm).symm
  have hb := tendsto_nhds_unique h1 (h2.congr' heqf)
  simp only [Complex.ofReal_one] at hb
  rw [hb, cLiTwo_one]

/-! ## Step (2), closed: the inversion identity on `[1,∞)` -/

end QOU.MathlibExt
