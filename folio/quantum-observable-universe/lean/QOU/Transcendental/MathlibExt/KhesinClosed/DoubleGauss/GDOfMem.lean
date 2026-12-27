import QOU.Transcendental.MathlibExt.KhesinClosed.ClassLe
import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicPairs

/-!
# The absolute Gauss integral over the parts of two curves in a chart: `gD_of_mem`

One step towards `dG_geodesics`; see `DoubleGauss.lean`.

Archimedean step: T1 Tonelli's theorem for two curves
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

section defs

variable {M : Type*} [TopologicalSpace M] {k : OpenPartialHomeomorph M R3} {R : ℝ}

/-- `|gauss|` for two points in the ball of the chart. -/
def gD (k : OpenPartialHomeomorph M R3) (R : ℝ) (x : M) (v : R3) (y : M) (w : R3) : ℝ≥0∞ :=
  (chartBall k R).indicator (fun x =>
    (chartBall k R).indicator (fun y => ‖gauss (k x) (k y) v w‖ₑ) y) x

/-- The integral of `|gauss|` over the parts of two curves in the ball of the chart. -/
def dG (k : OpenPartialHomeomorph M R3) (R : ℝ) (a b : ℝ → M) : ℝ≥0∞ :=
  lineL k (fun x v => lineL k (gD k R x v) b) a

lemma gD_of_mem {x y : M} (hx : x ∈ chartBall k R) (hy : y ∈ chartBall k R) (v w : R3) :
    gD k R x v y w = ‖gauss (k x) (k y) v w‖ₑ := by
  rw [gD, indicator_of_mem hx, indicator_of_mem hy]

end defs

end

end MathlibExt.KhesinClosed
