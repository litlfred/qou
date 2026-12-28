import QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueS6.InvariantComplex

/-!
# The invariant structure of `S⁶` is unique

Each strict nearly Kähler structure on `S⁶` that `G₂` preserves is a positive multiple of the round
metric, with the almost complex structure `v ↦ x × v` or its negative (`uniqueInvariant_modelS6`).
The homothety is the identity map.

The value of an invariant tensor at `e₁` is invariant under the stabiliser `SU(3)`, and
`MathlibExt.CrossSevenIsotropy` finds the bilinear forms on `ℝ⁶` with this property. The nearly
Kähler condition is not necessary: the proof uses only that the metric and the almost complex
structure are invariant.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §4.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.uniqueInvariant_modelS6`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped Manifold ContDiff Topology

open MathlibExt.CrossSeven

variable {S : NKStructure charted.Space}
  (hS : ∀ h : G2, IsNKMap S S fun y : charted.Space => h • y)

/-- **The invariant nearly Kähler structure of `S⁶` is unique** up to homothety and the sign of
`J`. -/
theorem uniqueInvariant_modelS6 : modelS6.UniqueInvariant := by
  intro S hS
  obtain ⟨c, hc, hg⟩ := invariant_metric (S := S) fun h => (hS h).1
  have hJ := invariant_complex (S := S) fun h => (hS h).1
  have hd (x : charted.Space) : mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (fun y : charted.Space => y) x =
      ContinuousLinearMap.id ℝ E6 := mfderiv_id
  refine ⟨c, hc, Homeomorph.refl _, contMDiff_id, fun x v w => ?_, ?_⟩
  · refine (congrArg₂ (fun a b : E6 => S.g x a b) (DFunLike.congr_fun (hd x) v)
      (DFunLike.congr_fun (hd x) w)).trans ((hg x v w).trans ?_)
    exact congrArg (c * ·) (met_zero v w).symm
  · refine hJ.imp (fun h x v => ?_) fun h x v => ?_
    · refine (DFunLike.congr_fun (hd x) _).trans ((cpx_zero v).trans ((h x v).symm.trans ?_))
      exact congrArg (S.J x) (DFunLike.congr_fun (hd x) v).symm
    · refine (DFunLike.congr_fun (hd x) _).trans ((cpx_zero v).trans
        ((neg_eq_iff_eq_neg.mpr (h x v)).symm.trans ?_))
      exact congrArg (fun a : E6 => -S.J x a) (DFunLike.congr_fun (hd x) v).symm

end QOU.Eightfold.ButruilleNK.S6
