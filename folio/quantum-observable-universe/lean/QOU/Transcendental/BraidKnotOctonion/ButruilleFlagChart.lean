import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagChart.ContinuousSectM

/-!
# The chart of the flag manifold `SU(3)/U(1)²`

`ℝ⁶` has three complex coordinates (`toC`, `ofC`). `chartM` is the chart of the flag manifold
`SU 3 ⧸ torusSU3` that has the big cell as source and `ℝ⁶` as target. Its inverse `u ↦ [sectM u]`
comes from the unitary frame with first column `P/|P|` and last column `conj Q/|Q|`
(`BraidKnotOctonion.FlagCell`).

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §5.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.continuous_toC`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

theorem continuous_toC : Continuous toC := by
  refine continuous_pi fun i => ?_
  fin_cases i
  · exact (prC 0 1).continuous
  · exact (prC 2 3).continuous
  · exact (prC 4 5).continuous

/-- **The big cell chart of the flag manifold.** -/
noncomputable def chartM : OpenPartialHomeomorph FlagM E6 where
  toFun := coordM
  invFun u := (sectM (toC u) : FlagM)
  source := cellM
  target := Set.univ
  map_source' _ _ := Set.mem_univ _
  map_target' u _ := (mk_mem_cellM _).mpr (cellSect_mem _ _ _)
  left_inv' := by
    rintro _ ⟨g, hg, rfl⟩
    change (sectM (toC (ofC (coordC g))) : FlagM) = g
    rw [toC_ofC]; exact mk_sect_coordC hg _ _
  right_inv' u _ := by
    change ofC (coordC (sectM (toC u))) = u
    rw [sectM]; erw [coordC_sect]; rw [ofC_toC]
  open_source := isOpen_cellM
  open_target := isOpen_univ
  continuousOn_toFun := continuousOn_coordM
  continuousOn_invFun :=
    (continuous_quotient_mk'.comp (continuous_sectM.comp continuous_toC)).continuousOn

end QOU.Eightfold.ButruilleNK.Flag
