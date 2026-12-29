import QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance.HasFDerivAtCompOfHasDerivAt
import QOU.Transcendental.MassTheory.FigureEightTraceEvaluation.TendstoLi2qC
import QOU.Transcendental.QCalculus.CLiTwoClosedDisc

/-!
# The Bloch–Wigner function from the `q`-dilogarithm as `q → 1`

Archimedean step: T2 tendsto_im_Li2qC_add_blochD
-/

set_option autoImplicit false

namespace QOU.Transcendental.MassTheory

open Filter Topology QOU.MathlibExt QOU.Archimedean.FiveTermProof FigureEightTraceEvaluation

/-- **The archimedean limit of the `q`-dilogarithm.** For `|z| ≤ 1`, `z ≠ 1`, the imaginary part of `Li₂^q(z)` plus the product `log |z| · arg (1 - z)`
converges to the Bloch–Wigner function `D(z)` as `q → 1`. -/
theorem tendsto_im_Li2qC_add_blochD {z : ℂ} (hz : ‖z‖ ≤ 1) (hne : z ≠ 1) :
    Tendsto (fun q : ℝ => (Li2qC q z).im + Real.log ‖z‖ * Complex.arg (1 - z)) (𝓝 1) (𝓝 (blochD z)) := by
  have h1 : ¬(z.im = 0 ∧ 1 < z.re) := fun h => absurd (h.2.trans_le (Complex.re_le_norm z)) hz.not_gt
  have h2 : (∑' n : ℕ, z ^ (n + 1) * ((((n : ℝ) + 1)⁻¹ * ((n : ℝ) + 1)⁻¹ : ℝ) : ℂ)) = cLiTwoExt z := by
    refine Eq.trans (tsum_congr fun n => ?_) (cLiTwo_eq_cLiTwoExt_of_norm_le_one hz hne)
    push_cast
    rw [div_eq_mul_inv, sq, mul_inv]
  rw [blochD, if_neg h1, DNZ, ← h2]
  exact ((Complex.continuous_im.tendsto _).comp (tendsto_Li2qC hz)).add_const _

end QOU.Transcendental.MassTheory
