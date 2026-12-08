import QOU.Transcendental.Nuclear.FiveTwoRootLabelling.PairNegDiscEqNeg

/-!
# `FiveTwoRootLabelling`, step 23 of 37: `hasDerivAt_Ypair_fst`

Split from `QOU.Transcendental.Nuclear.FiveTwoRootLabelling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoRootLabelling.lean`.

Archimedean step: T3 hasDerivAt_Ypair_fst
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Set Filter Topology _root_.MathlibExt

/-- **`Y₂` is differentiable wherever the pair has not collided.**

The hypothesis `pairDisc φ < 0` is doing two separate jobs, and both are needed:
it selects `otherRoots`' complex branch, and it keeps `√` away from `0`. At `φ₀`
both fail at once — which is exactly why `φ₀` is the exceptional point
`envelopeS_total` is built to tolerate, rather than an artefact of this proof. -/
theorem hasDerivAt_Ypair_fst {φ : ℝ} (h : pairDisc φ < 0) :
    HasDerivAt (fun u => (Ypair u).1)
      (((-(realRootPath' φ + 2 * Real.sin φ) / 2 : ℝ) : ℂ)
        + ((pairNegDisc' φ / (2 * Real.sqrt (pairNegDisc φ)) / 2 : ℝ) : ℂ) * Complex.I) φ := by
  have hneg : 0 < pairNegDisc φ := by rw [pairNegDisc_eq_neg]; linarith
  have hb : HasDerivAt (fun u : ℝ => ((-pairBeta u / 2 : ℝ) : ℂ))
      (((-(realRootPath' φ + 2 * Real.sin φ) / 2 : ℝ) : ℂ)) φ :=
    Complex.ofRealCLM.hasFDerivAt.comp_hasDerivAt φ
      ((hasDerivAt_pairBeta φ).neg.div_const 2)
  have hi : HasDerivAt (fun u : ℝ => ((pairIm u : ℝ) : ℂ) * Complex.I)
      (((pairNegDisc' φ / (2 * Real.sqrt (pairNegDisc φ)) / 2 : ℝ) : ℂ) * Complex.I) φ :=
    (Complex.ofRealCLM.hasFDerivAt.comp_hasDerivAt φ (hasDerivAt_pairIm hneg)).mul_const _
  have heq : (fun u : ℝ => (Ypair u).1) =ᶠ[𝓝 φ]
      fun u : ℝ => ((-pairBeta u / 2 : ℝ) : ℂ) + ((pairIm u : ℝ) : ℂ) * Complex.I := by
    filter_upwards [eventually_disc_neg h] with u hu
    rw [Ypair_of_disc_neg hu]
  exact (hb.add hi).congr_of_eventuallyEq heq

end QOU.QBeta.FiveTwoDeformedSaddle
