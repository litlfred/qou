import QOU.Transcendental.MathlibExt.KhesinClosed.AbsGauss.HomogGaussRight

/-!
# The absolute Gauss integral of two curves in a ball of a chart: `homog_gaussL`

One step towards `absGauss_le_kap`; see `AbsGauss.lean`.

Archimedean step: T2 homog_gaussL
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {M : Type*} [TopologicalSpace M]
variable {k : OpenPartialHomeomorph M R3} {F : M → R3 → ℝ≥0∞}

lemma homog_gaussL (k : OpenPartialHomeomorph M R3) (e : ℝ → M) (R : ℝ) :
    Homog fun x v => (chartBall k R).indicator (fun x => gaussL k e x v) x := fun x r v => by
  beta_reduce
  by_cases hx : x ∈ chartBall k R
  · rw [indicator_of_mem hx, indicator_of_mem hx, gaussL, gaussL, lineL, lineL,
      ← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
    refine lintegral_congr fun t => ?_
    rw [gauss_smul_left, enorm_mul, Real.enorm_eq_ofReal_abs r]
  · rw [indicator_of_notMem hx, indicator_of_notMem hx, mul_zero]

end

end MathlibExt.KhesinClosed
