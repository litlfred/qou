import QOU.Transcendental.QCalculus.ComplexDilogarithmInversion.ReLogNegSq

/-!
# `ComplexDilogarithmInversion`, step 10 of 11: `continuousAt_re_log_neg_sq`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmInversion` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 continuousAt_re_log_neg_sq
-/

namespace QOU.MathlibExt

open Complex Filter Topology

theorem continuousAt_re_log_neg_sq {w : ℂ} (hw : 0 < w.re) :
    ContinuousAt (fun z : ℂ => (Complex.log (-z) ^ 2).re) w := by
  have hslit : w ∈ Complex.slitPlane := Or.inl hw
  have hw0 : w ≠ 0 := Complex.slitPlane_ne_zero hslit
  have hcont : ContinuousAt
      (fun z : ℂ => Real.log ‖z‖ ^ 2 - (|Complex.arg z| - Real.pi) ^ 2) w := by
    refine ContinuousAt.sub (ContinuousAt.pow ?_ 2) (ContinuousAt.pow ?_ 2)
    · exact (Real.continuousAt_log (norm_ne_zero_iff.2 hw0)).comp
        continuous_norm.continuousAt
    · exact ((Complex.continuousAt_arg hslit).abs).sub continuousAt_const
  refine hcont.congr ?_
  filter_upwards [isOpen_ne.mem_nhds hw0] with z hz
  exact (re_log_neg_sq hz).symm

end QOU.MathlibExt
