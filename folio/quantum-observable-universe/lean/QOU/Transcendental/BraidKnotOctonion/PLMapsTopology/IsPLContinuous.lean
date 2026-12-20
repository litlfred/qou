import QOU.Transcendental.BraidKnotOctonion.PLMapsTopology.IsPolyhedronIsClosed
import BraidKnotOctonion.PLStar
import Mathlib.Topology.LocallyFinite
import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# `PLMapsTopology`, step 3 of 8: `IsPL.continuous`

Split from `QOU.Transcendental.BraidKnotOctonion.PLMapsTopology` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 IsPL.continuous
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Geometry Finset Topology
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F]

protected lemma IsPL.continuous [FiniteDimensional ℝ E] {f : E → F} (hf : IsPL ℝ f) :
    Continuous f := by
  obtain ⟨ι, _, K, A, hK, hKu, hfA⟩ := hf
  exact LocallyFinite.continuous (locallyFinite_of_finite K) hKu (fun i => (hK i).isClosed)
    (fun i => (continuous_affineMap (A i)).continuousOn.congr (hfA i))
end QOU.MathlibExt.PL
