import QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance
import QOU.Transcendental.MassTheory.ThreeSubstantiveMathlibFillersReal
import QOU.Transcendental.MassTheory.ClausenDoubleAngleSeries
import QOU.Transcendental.QCalculus.ComplexDilogarithmBoundary

/-!
# `Cl2PentagonFromBlochWigner`, step 1 of 3: `cLiTwo_exp_im`

Split from `QOU.Transcendental.MassTheory.Cl2PentagonFromBlochWigner` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Cl2PentagonFromBlochWigner.lean`.

Archimedean step: T1 cLiTwo_exp_im
-/

namespace QOU.Archimedean.Cl2PentagonFromBlochWigner

open Complex QOU.MathlibExt QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Archimedean.FiveTermProof

/-- **`Im Li₂(e^{iθ}) = Cl₂(θ)`** for every real `θ` (series argument). -/
theorem cLiTwo_exp_im (θ : ℝ) : (cLiTwo (exp (θ * I))).im = Cl_2 θ := by
  have hcast : ∀ k : ℕ, ((k : ℂ) + 1) ^ 2 = (((((k : ℝ) + 1) ^ 2 : ℝ)) : ℂ) := by
    intro k; push_cast; ring
  have hs : Summable (fun k : ℕ => exp (θ * I) ^ (k + 1) / ((k : ℂ) + 1) ^ 2) := by
    refine Summable.of_norm_bounded
      (ClausenDoubleAngleSeries.summable_bounded_div_sq (fun _ => 1) (fun _ => by simp))
      (fun k => ?_)
    rw [hcast, norm_div, norm_pow, norm_exp_ofReal_mul_I, one_pow,
      Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by positivity)]
  unfold cLiTwo
  rw [Complex.im_tsum hs]
  unfold Cl_2
  refine tsum_congr (fun k => ?_)
  rw [hcast, Complex.div_ofReal_im, ← Complex.exp_nat_mul,
    show ((k + 1 : ℕ) : ℂ) * (θ * I) = (((((k : ℝ) + 1) * θ : ℝ)) : ℂ) * I by
      push_cast; ring,
    exp_ofReal_mul_I_im]

end QOU.Archimedean.Cl2PentagonFromBlochWigner
