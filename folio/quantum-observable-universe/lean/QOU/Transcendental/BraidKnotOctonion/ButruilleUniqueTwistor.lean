import QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueTwistor.InvariantTwistor

/-!
# The invariant nearly Kähler structure of `Sp(2)/U(1)Sp(1)` is unique

The stabiliser acts on the tangent space of the base point as the sum of a complex line and an
irreducible quaternionic line, so an invariant metric and an invariant almost complex structure
belong to the family `tensors` (`form_stab`, `endo_stab`, `exists_par`). The equation
`(∇_X J) X = 0` and strictness then give the ratio `2` of the weights and opposite factors
(`par_eq`).

`uniqueInvariant_modelCP3`: each invariant strict nearly Kähler structure of the twistor space is
homothetic to `modelCP3`, up to the sign of `J`.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §4.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.uniqueInvariant_modelCP3`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Manifold ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC inC ofCL toCL toC_ofC ofC_toC toC_zero toC_neg toC_inj toC_inC sum_inC
  sq_unit unit_sign form_line form_off planar_map)

variable {S : NKStructure charted.Space}
  (hS : ∀ h : Sp2, IsNKMap S S fun y : charted.Space => h • y)

/-- **The invariant nearly Kähler structure of `Sp(2)/U(1)Sp(1)` is unique** up to homothety and
the sign of `J`. -/
theorem uniqueInvariant_modelCP3 : modelCP3.UniqueInvariant := by
  intro S hS
  obtain ⟨c, hc, hg, hJ⟩ := invariant_twistor (S := S) fun h => (hS h).1
  have hd (x : charted.Space) : mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (fun y : charted.Space => y) x =
      ContinuousLinearMap.id ℝ E6 := mfderiv_id
  refine ⟨c, hc, Homeomorph.refl _, contMDiff_id, fun x v w => ?_, ?_⟩
  · exact (congrArg₂ (fun a b : E6 => S.g x a b) (DFunLike.congr_fun (hd x) v)
      (DFunLike.congr_fun (hd x) w)).trans (hg x v w)
  · refine hJ.imp (fun h x v => ?_) fun h x v => ?_
    · refine (DFunLike.congr_fun (hd x) _).trans ((h x v).symm.trans ?_)
      exact congrArg (S.J x) (DFunLike.congr_fun (hd x) v).symm
    · refine (DFunLike.congr_fun (hd x) _).trans ((neg_eq_iff_eq_neg.mpr (h x v)).symm.trans ?_)
      exact congrArg (fun a : E6 => -S.J x a) (DFunLike.congr_fun (hd x) v).symm

end QOU.Eightfold.ButruilleNK.Twistor
