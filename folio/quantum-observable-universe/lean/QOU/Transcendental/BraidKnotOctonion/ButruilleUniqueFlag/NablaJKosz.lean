import QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueFlag.ExistsPar

/-!
# The invariant nearly Kähler structure of `SU(3)/U(1)²` is unique, step 9 of 11: `nablaJ_kosz`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueFlag`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.nablaJ_kosz`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped Manifold ContDiff Topology

open MathlibExt.FlagFrame

variable {S : NKStructure charted.Space}
  (hS : ∀ h : SU 3, IsNKMap S S fun y : charted.Space => h • y)

/-- The covariant derivative of a structure of the family. -/
theorem nablaJ_kosz {T : Par} {hT : T.Good} (h1 : S.g = fun _ => (tensors T hT).g 0)
    (h2 : S.J = fun _ => (tensors T hT).J 0) (x : charted.Space) (X v w : E6) :
    metE T 0 (S.nablaJ x X v) w = kosz T X v w := by
  have h := S.nablaJ_eq x X v w
  rw [christoffel, christoffel, charted.chartAt_self, h1, h2] at h
  simp only [(tensors T hT).fderiv_metric, (tensors T hT).fderiv_endo] at h
  exact h

end QOU.Eightfold.ButruilleNK.Flag
