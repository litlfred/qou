import QOU.Transcendental.MathlibExt.KhesinClosed.AbsGauss.LineLBdry

/-!
# The absolute Gauss integral of two curves in a ball of a chart: `gauss_smul_right`

One step towards `absGauss_le_kap`; see `AbsGauss.lean`.

Archimedean step: T2 gauss_smul_right
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {M : Type*} [TopologicalSpace M]
variable {k : OpenPartialHomeomorph M R3} {F : M → R3 → ℝ≥0∞}

/-- The ball of radius `R` of the chart. -/
def chartBall (k : OpenPartialHomeomorph M R3) (R : ℝ) : Set M := k.source ∩ k ⁻¹' {z | nrm z < R}

/-- The integral of `|gauss|` over the curve `e`. -/
def gaussL (k : OpenPartialHomeomorph M R3) (e : ℝ → M) (x : M) (v : R3) : ℝ≥0∞ :=
  lineL k (fun y w => ‖gauss (k x) (k y) v w‖ₑ) e

/-- The absolute Gauss integral. -/
def absGauss (k : OpenPartialHomeomorph M R3) (R : ℝ) (a e : ℝ → M) : ℝ≥0∞ :=
  lineL k (fun x v => (chartBall k R).indicator (fun x => gaussL k e x v) x) a

omit [TopologicalSpace M] in
lemma gauss_smul_right (x y u v : R3) (r : ℝ) : gauss x y u (r • v) = r * gauss x y u v := by
  simp only [gauss, map_smul, dotProduct_smul, smul_eq_mul]

end

end MathlibExt.KhesinClosed
