import QOU.Transcendental.BraidKnotOctonion.ButruilleGermRigid.HomothetyInChart

/-!
# Nearly Kähler maps are local homotheties of scale `1`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleGermRigid`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.isNKHomothetyNear_iff`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

variable {N M : Type} [TopologicalSpace N] [ChartedSpace E6 N] [TopologicalSpace M]
  [ChartedSpace E6 M]

/-- A map is a nearly Kähler map if and only if near each point it is a local homothety of scale `1`
that carries `J` to `J`. -/
theorem isNKHomothetyNear_iff {SN : NKStructure N} {SM : NKStructure M} {f : N → M} :
    (∀ y, IsNKHomothetyNear SN SM 1 1 f y) ↔
      IsNKMap SN SM f := by
  constructor
  · intro h
    refine ⟨fun y => (h y).self_of_nhds.1, fun y v w => ?_,
      fun y v => ?_⟩
    · exact ((h y).self_of_nhds.2.1 v w).trans (one_mul _)
    · exact ((h y).self_of_nhds.2.2 v).trans (one_smul _ _)
  · rintro ⟨h1, h2, h3⟩ y
    exact Eventually.of_forall fun z => ⟨h1 z, fun v w => (h2 z v w).trans (one_mul _).symm,
      fun v => (h3 z v).trans (one_smul _ _).symm⟩

end QOU.Eightfold.ButruilleNK
