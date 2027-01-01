import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorChart.SymmZero

/-!
# The chart of the twistor space and the action of `Sp(2)`, step 15 of 19: `toC_move`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.toC_move`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Quaternion ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC prC inC ofCL toCL toC_ofC ofC_toC continuous_ofC continuous_toC inv_sq
  toC_zero inv_mul_mul contDiff_toC contDiff_star contDiff_normSq line_toC line_div ofCL_apply)

/-- **The twistor space with the action of `Sp(2)` and the affine cell.** -/
noncomputable def charted : ChartedAction Sp2 TwistM where
  cont := continuous_smulM
  φ := chartM
  o := point 1
  mem := by rw [← symm_zero]; exact chartM.map_target (Set.mem_univ 0)
  zero := by rw [← symm_zero]; exact chartM.right_inv (Set.mem_univ 0)
  s x := (exists_point x).choose
  hs x := by rw [smul_point, mul_one]; exact (exists_point x).choose_spec
  smooth g := fun u hu => by
    have h := (mem_source g u).mp hu.2
    refine ContDiffAt.contDiffWithinAt ?_
    have h1 : (fun u => chartM (g • chartM.symm u)) = fun u => ofCL (moveC g u) :=
      funext (move_eq g)
    rw [h1]
    exact ofCL.contDiff.contDiffAt.comp u (contDiffAt_moveC g u h)

instance : ConnectedSpace TwistM := by
  refine connectedSpace_iff_univ.mpr ⟨⟨point 1, trivial⟩, ?_⟩
  refine isPreconnected_of_forall (point 1) fun y _ => ?_
  obtain ⟨g, rfl⟩ := exists_point y
  have h1 : IsPreconnected (Set.range fun u : E6 => chartM.symm u) :=
    isPreconnected_range continuous_symmM
  have h2 : IsPreconnected (Set.range fun u : E6 => g • chartM.symm u) :=
    isPreconnected_range ((continuous_smulM g).comp continuous_symmM)
  have h3 : g • chartM.symm 0 = point g := by
    rw [symm_zero, smul_point, mul_one]
  obtain ⟨x, hx⟩ := exists_den g
  have h : g • chartM.symm (ofC x) ∈ chartM.source := (mem_source g (ofC x)).mpr (by
    rw [denZ, toC_ofC]; exact hx)
  refine ⟨Set.range (fun u : E6 => chartM.symm u) ∪ Set.range fun u : E6 => g • chartM.symm u,
    Set.subset_univ _, Or.inl ⟨0, symm_zero⟩, Or.inr ⟨0, h3⟩, ?_⟩
  exact IsPreconnected.union' ⟨g • chartM.symm (ofC x), ⟨chartM (g • chartM.symm (ofC x)),
      chartM.left_inv h⟩, ⟨ofC x, rfl⟩⟩ h1 h2

variable (g : Sp2) {u : E6}

theorem toC_move (u : E6) : toC (charted.move g u) = moveC g u := by
  rw [show charted.move g u = ofC (moveC g u) from move_eq g u, toC_ofC]

end QOU.Eightfold.ButruilleNK.Twistor
