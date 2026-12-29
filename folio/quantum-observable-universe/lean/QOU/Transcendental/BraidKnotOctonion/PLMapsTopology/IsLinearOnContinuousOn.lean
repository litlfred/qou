import QOU.Transcendental.BraidKnotOctonion.PLMapsTopology.IsCompactPolyhedronIsCompact
import BraidKnotOctonion.PLStar
import Mathlib.Topology.LocallyFinite
import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# `PLMapsTopology`, step 6 of 8: `IsLinearOn.continuousOn`

Split from `QOU.Transcendental.BraidKnotOctonion.PLMapsTopology` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 IsLinearOn.continuousOn
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Geometry Finset Topology
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F]

/-- A map linear on every face of a finite complex in finite dimension is continuous on its space. -/
theorem IsLinearOn.continuousOn [FiniteDimensional ℝ E]
    {K : SimplicialComplex ℝ E} {f : E → F} (hf : IsLinearOn K f)
    (hK : K.faces.Finite) : ContinuousOn f K.space := by
  have : Finite K.faces := hK.to_subtype
  have hsp : K.space = ⋃ s : K.faces, convexHull ℝ ((s : Finset E) : Set E) := by
    ext x
    simp [SimplicialComplex.space]
  rw [hsp]
  refine (locallyFinite_of_finite _).continuousOn_iUnion
    (fun s => (s.1.finite_toSet.isCompact_convexHull (𝕜 := ℝ)).isClosed) fun s => ?_
  obtain ⟨A, hA⟩ := hf s.1 s.2
  exact (continuous_affineMap A).continuousOn.congr hA
end QOU.MathlibExt.PL
