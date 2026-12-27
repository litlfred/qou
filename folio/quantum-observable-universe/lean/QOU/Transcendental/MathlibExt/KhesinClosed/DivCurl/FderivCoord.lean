import QOU.Transcendental.MathlibExt.ArnoldSphere.WeightedLiouville
import MathlibExt.CurvePieces.Times
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Distribution.AEEqOfIntegralContDiff

/-!
# The curl of a `C¹` field has no divergence: `fderiv_coord`

One step towards `divE_curlE`; see `DivCurl.lean`.

Archimedean step: T2 fderiv_coord
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ContDiff NNReal
open MathlibExt.ArnoldSphere

namespace MathlibExt.KhesinClosed

local notation "V3" => EuclideanSpace ℝ (Fin 3)

/-- The partial derivative `∂ⱼ aₖ`. -/
noncomputable def pd (a : V3 → V3) (j k : Fin 3) (x : V3) : ℝ := fderiv ℝ a x (ee j) k

/-- The curl on Euclidean `ℝ³`. -/
noncomputable def curlE (a : V3 → V3) (x : V3) : V3 :=
  !₂[pd a 1 2 x - pd a 2 1 x, pd a 2 0 x - pd a 0 2 x, pd a 0 1 x - pd a 1 0 x]

lemma fderiv_coord {a : V3 → V3} {x : V3} (ha : DifferentiableAt ℝ a x) (k : Fin 3) (v : V3) :
    fderiv ℝ (fun y => a y k) x v = fderiv ℝ a x v k := by
  have h := ((EuclideanSpace.proj k : V3 →L[ℝ] ℝ).hasFDerivAt.comp x ha.hasFDerivAt).fderiv
  exact congrArg (fun T => T v) h

end MathlibExt.KhesinClosed
