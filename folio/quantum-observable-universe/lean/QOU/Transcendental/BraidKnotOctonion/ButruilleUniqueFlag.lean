import QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueFlag.InvariantFlag

/-!
# The invariant nearly Kähler structure of `SU(3)/U(1)²` is unique

The diagonal torus acts on the three complex lines of the tangent space of the base point by
different characters, so an invariant metric and an invariant almost complex structure belong to the
family `tensors` (`form_torus`, `endo_torus`, `exists_par`). The equation `(∇_X J) X = 0` and
strictness then give equal weights and the signs of the model, up to one common sign (`par_eq`).

`uniqueInvariant_modelFlag`: each invariant strict nearly Kähler structure of the flag manifold is
homothetic to `modelFlag`, up to the sign of `J`.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §5.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.uniqueInvariant_modelFlag`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped Manifold ContDiff Topology

open MathlibExt.FlagFrame

variable {S : NKStructure charted.Space}
  (hS : ∀ h : SU 3, IsNKMap S S fun y : charted.Space => h • y)

/-- **The invariant nearly Kähler structure of `SU(3)/U(1)²` is unique** up to homothety and the
sign of `J`. -/
theorem uniqueInvariant_modelFlag : modelFlag.UniqueInvariant := by
  intro S hS
  obtain ⟨c, hc, hg, hJ⟩ := invariant_flag (S := S) fun h => (hS h).1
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

end QOU.Eightfold.ButruilleNK.Flag
