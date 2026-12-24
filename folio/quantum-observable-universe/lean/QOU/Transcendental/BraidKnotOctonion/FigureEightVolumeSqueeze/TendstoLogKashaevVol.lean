import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze.TendstoTwoPiLogKashaev
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSaddle.NegTwoCl2AtFiveSixths

/-!
# `FigureEightVolumeSqueeze`, step 7 of 7: `tendsto_log_kashaev_vol`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tendsto_log_kashaev_vol
-/


namespace QOU.Knot.FigureEightVolume

open Real


/-- **The figure-eight volume-conjecture limit, machine-proved (E5d).**
    `(2π/N)·log ⟨4₁⟩_N → VOL_4_1 = 2·Cl₂(π/3)` — the Kashaev–Murakami–
    Murakami statement for `4₁`, proved in the literature by Andersen–Hansen /
    Ohtsuki and here by the elementary Riemann-sum squeeze of the saddle
    program (E1 + E5a + E5c + E2/E3), with the exact transcendental target
    after the qou-yf47 statement repair. Discharges the
    `VolumeConjecture41` sorry. -/
theorem tendsto_log_kashaev_vol :
    Filter.Tendsto (fun N : ℕ => (2 * π / (N : ℝ)) * Real.log (kashaev N))
      Filter.atTop (nhds VOL_4_1) := by
  have h : VOL_4_1 = 2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3) := rfl
  rw [h]
  exact tendsto_two_pi_log_kashaev


end QOU.Knot.FigureEightVolume
