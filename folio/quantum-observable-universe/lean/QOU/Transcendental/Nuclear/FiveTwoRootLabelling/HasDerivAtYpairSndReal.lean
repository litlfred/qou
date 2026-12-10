import QOU.Transcendental.Nuclear.FiveTwoRootLabelling.HasDerivAtYpairFstReal

/-!
# `FiveTwoRootLabelling`, step 28 of 37: `hasDerivAt_Ypair_snd_real`

Split from `QOU.Transcendental.Nuclear.FiveTwoRootLabelling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoRootLabelling.lean`.

Archimedean step: T3 hasDerivAt_Ypair_snd_real
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Set Filter Topology _root_.MathlibExt

/-- **`Y₃` on the real branch.** -/
theorem hasDerivAt_Ypair_snd_real {φ : ℝ} (h : 0 < pairDisc φ) :
    HasDerivAt (fun u => (Ypair u).2)
      ((((-(realRootPath' φ + 2 * Real.sin φ)
          - -pairNegDisc' φ / (2 * Real.sqrt (pairDisc φ))) / 2 : ℝ) : ℂ)) φ := by
  have hr : HasDerivAt (fun u : ℝ => (-pairBeta u - Real.sqrt (pairDisc u)) / 2)
      ((-(realRootPath' φ + 2 * Real.sin φ)
        - -pairNegDisc' φ / (2 * Real.sqrt (pairDisc φ))) / 2) φ :=
    (((hasDerivAt_pairBeta φ).neg).sub
      ((hasDerivAt_pairDisc φ).sqrt (ne_of_gt h))).div_const 2
  have hb : HasDerivAt (fun u : ℝ => (((-pairBeta u - Real.sqrt (pairDisc u)) / 2 : ℝ) : ℂ))
      ((((-(realRootPath' φ + 2 * Real.sin φ)
        - -pairNegDisc' φ / (2 * Real.sqrt (pairDisc φ))) / 2 : ℝ) : ℂ)) φ :=
    Complex.ofRealCLM.hasFDerivAt.comp_hasDerivAt φ hr
  refine hb.congr_of_eventuallyEq ?_
  filter_upwards [eventually_disc_pos h] with u hu
  rw [Ypair_of_disc_pos hu.le]

end QOU.QBeta.FiveTwoDeformedSaddle
