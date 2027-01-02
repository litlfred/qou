import QOU.Transcendental.BraidKnotOctonion.PLMapsTopology.IsPLContinuous
import BraidKnotOctonion.PLStar
import Mathlib.Topology.LocallyFinite
import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# `PLMapsTopology`, step 4 of 8: `Triangulates.isCompact`

Split from `QOU.Transcendental.BraidKnotOctonion.PLMapsTopology` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 Triangulates.isCompact
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Geometry Finset Topology
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F]

/-- **A triangulated set in a real normed space is compact.** -/
theorem Triangulates.isCompact {K : SimplicialComplex ℝ E} {P : Set E} (h : Triangulates K P) :
    IsCompact P := by
  obtain ⟨hfin, rfl⟩ := h
  have : K.space = ⋃ s ∈ K.faces, convexHull ℝ (s : Set E) := by
    ext x; simp [SimplicialComplex.mem_space_iff]
  rw [this]
  exact hfin.isCompact_biUnion fun s _ => s.finite_toSet.isCompact_convexHull (𝕜 := ℝ)
end QOU.MathlibExt.PL
