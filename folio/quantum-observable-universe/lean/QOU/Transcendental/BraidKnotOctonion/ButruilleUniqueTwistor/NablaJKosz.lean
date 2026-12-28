import QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueTwistor.ExistsPar

/-!
# The invariant nearly Kähler structure of `Sp(2)/U(1)Sp(1)` is unique, step 5 of 7: `nablaJ_kosz`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueTwistor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.nablaJ_kosz`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Manifold ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC inC ofCL toCL toC_ofC ofC_toC toC_zero toC_neg toC_inj toC_inC sum_inC
  sq_unit unit_sign form_line form_off planar_map)

variable {S : NKStructure charted.Space}
  (hS : ∀ h : Sp2, IsNKMap S S fun y : charted.Space => h • y)

/-- The covariant derivative of a structure of the family. -/
theorem nablaJ_kosz {T : Par} {hT : T.Good} (h1 : S.g = fun _ => (tensors T hT).g 0)
    (h2 : S.J = fun _ => (tensors T hT).J 0) (x : charted.Space) (X v w : E6) :
    metE T 0 (S.nablaJ x X v) w = kosz T X v w := by
  have h := S.nablaJ_eq x X v w
  rw [christoffel, christoffel, charted.chartAt_self, h1, h2] at h
  simp only [(tensors T hT).fderiv_metric, (tensors T hT).fderiv_endo] at h
  exact h

end QOU.Eightfold.ButruilleNK.Twistor
