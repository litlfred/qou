import QOU.Transcendental.BraidKnotOctonion.WhiteheadMajorantRate.TendstoTwoPiLogWhiteheadLinkMajorant

/-!
# `WhiteheadMajorantRate`, step 13 of 14: `tendsto_log_whiteheadLinkMajorant_vol`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadMajorantRate` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadMajorantRate.lean`.

Archimedean step: T2 tendsto_log_whiteheadLinkMajorant_vol
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- The majorant rate in `Vol_Borromean/2 = 4G` form — the exact input shape
    of the scaffold's conditional squeeze. -/
theorem tendsto_log_whiteheadLinkMajorant_vol :
    Filter.Tendsto
      (fun N : ℕ => (2 * π / N) * Real.log (whiteheadLinkMajorant N))
      Filter.atTop (nhds (ClausenFunctionMathlibFiller.Vol_Borromean / 2)) := by
  have hpi := Real.pi_pos
  have hb : ClausenFunctionMathlibFiller.Vol_Borromean / 2 = 4 * clausen (π / 2) := by
    have hV : ClausenFunctionMathlibFiller.Vol_Borromean
        = 8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) := rfl
    have h12 : clausen (π / 2) = ClausenFunctionMathlibFiller.Cl_2 (π / 2) :=
      clausen_eq_series ⟨by positivity, by linarith⟩
    rw [hV, h12]
    ring
  rw [hb]
  exact tendsto_two_pi_log_whiteheadLinkMajorant

end QOU.Knot.FigureEightVolume
