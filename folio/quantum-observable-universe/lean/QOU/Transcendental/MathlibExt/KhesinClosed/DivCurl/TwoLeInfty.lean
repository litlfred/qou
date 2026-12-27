import QOU.Transcendental.MathlibExt.ArnoldSphere.WeightedLiouville
import Mathlib.Analysis.Distribution.AEEqOfIntegralContDiff
import Mathlib.Analysis.Calculus.FDeriv.Symmetric

/-!
# The curl of a `C¹` field has no divergence: `two_le_infty`

One step towards `integration`; see `DivCurl.lean`.

Archimedean step: T2 two_le_infty
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ContDiff NNReal
open MathlibExt.ArnoldSphere

namespace MathlibExt.KhesinClosed

local notation "V3" => EuclideanSpace ℝ (Fin 3)

lemma two_le_infty : (2 : WithTop ℕ∞) ≤ ∞ := WithTop.coe_le_coe.2 (le_top : (2 : ℕ∞) ≤ ⊤)

end MathlibExt.KhesinClosed
