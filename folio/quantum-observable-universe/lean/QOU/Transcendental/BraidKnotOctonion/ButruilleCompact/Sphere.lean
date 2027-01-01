import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6

/-!
# The model `S⁶` is compact

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleCompact`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.compactSpace_modelS6`
-/

namespace QOU.Eightfold.ButruilleNK.S6

/-- **The model `S⁶` is compact.** -/
theorem compactSpace_modelS6 : CompactSpace modelS6.X.M := by
  change CompactSpace {x : Fin 7 → ℝ // dotProduct x x = 1}
  refine isCompact_iff_compactSpace.mp ?_
  have hb : IsCompact (Set.univ.pi fun _ : Fin 7 => Set.Icc (-1 : ℝ) 1) :=
    isCompact_univ_pi fun _ => isCompact_Icc
  refine hb.of_isClosed_subset ?_ fun x hx i _ => ?_
  · exact isClosed_eq (continuous_finset_sum _ fun i _ =>
      (continuous_apply i).mul (continuous_apply i)) continuous_const
  · have h1 : ∑ k, x k * x k = 1 := hx
    have h2 : x i * x i ≤ 1 := by
      rw [← h1]
      exact Finset.single_le_sum (f := fun k => x k * x k) (fun k _ => mul_self_nonneg _)
        (Finset.mem_univ i)
    exact Set.mem_Icc.mpr (abs_le.mp (abs_le_one_iff_mul_self_le_one.mpr h2))

end QOU.Eightfold.ButruilleNK.S6
