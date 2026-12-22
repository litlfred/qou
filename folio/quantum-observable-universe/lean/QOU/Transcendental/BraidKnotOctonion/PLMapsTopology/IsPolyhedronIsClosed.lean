import QOU.Transcendental.BraidKnotOctonion.PLMapsTopology.ContinuousAffineMap
import BraidKnotOctonion.PLStar
import Mathlib.Topology.LocallyFinite
import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# `PLMapsTopology`, step 2 of 8: `IsPolyhedron.isClosed`

Split from `QOU.Transcendental.BraidKnotOctonion.PLMapsTopology` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 IsPolyhedron.isClosed
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Geometry Finset Topology
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F]

lemma IsPolyhedron.isClosed [FiniteDimensional ℝ E] {K : Set E} (hK : IsPolyhedron ℝ K) :
    IsClosed K := by
  obtain ⟨ι, _, φ, r, rfl⟩ := hK
  simp only [setOf_forall]
  exact isClosed_iInter fun i =>
    isClosed_le (φ i).continuous_of_finiteDimensional continuous_const
end QOU.MathlibExt.PL
