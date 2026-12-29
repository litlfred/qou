import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorChart.ContinuousSymmM

/-!
# The chart of the twistor space and the action of `Sp(2)`, step 10 of 19: `mem_source`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.mem_source`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Quaternion ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC prC inC ofCL toCL toC_ofC ofC_toC continuous_ofC continuous_toC inv_sq
  toC_zero inv_mul_mul contDiff_toC contDiff_star contDiff_normSq line_toC line_div ofCL_apply)

/-- **The affine chart of the twistor space.** -/
noncomputable def chartM : OpenPartialHomeomorph TwistM E6 where
  toFun := coordM
  invFun u := point (sectM (toC u))
  source := cellM
  target := Set.univ
  map_source' _ _ := Set.mem_univ _
  map_target' u _ := (point_mem_cellM _).mpr (cellSect_mem _ _ _)
  left_inv' := by
    rintro _ ⟨g, hg, rfl⟩
    change point (sectM (toC (ofC (coordC g)))) = point g
    rw [toC_ofC]; exact mk_sect_coordC hg _ _
  right_inv' u _ := by
    change ofC (coordC (sectM (toC u))) = u
    exact (congrArg ofC (coordC_sect _ _ _)).trans (ofC_toC _)
  open_source := isOpen_cellM
  open_target := isOpen_univ
  continuousOn_toFun := continuousOn_coordM
  continuousOn_invFun := continuous_symmM.continuousOn

/-- The denominator of the action. -/
noncomputable def denZ (g : Sp2) (u : E6) : ℂ := lin4 g (ptZ (toC u)) 0

theorem mem_source (g : Sp2) (u : E6) : g • chartM.symm u ∈ chartM.source ↔ denZ g u ≠ 0 :=
  (point_mem_cellM (g * sectM (toC u))).trans (mul_sect_mem (toC u) _ _ g)

end QOU.Eightfold.ButruilleNK.Twistor
