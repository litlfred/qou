import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume.TendstoTwoPiLogBorromeanKashaev

/-!
# `BorromeanVolume`, step 18 of 18: `tendsto_log_borromeanKashaev_vol`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanVolume` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 tendsto_log_borromeanKashaev_vol
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **The Borromean volume-conjecture instance, machine-proved (B5).**
    `(2π/N)·log ⟨𝓑₃⟩_N → Vol_Borromean = 8·Cl₂(π/2) = 8G` — the Whitehead-
    chain case of the Kashaev volume conjecture (van der Veen in the
    literature), proved here by the elementary Riemann-sum squeeze of bricks
    B1–B5 for the positive-sum carrier `borromeanKashaev` (see the file
    header for the carrier's epistemic status). The `8G` nuclear binding
    scale and the `F_Bor` anchor ride on this limit. (bean qou-jor3) -/
theorem tendsto_log_borromeanKashaev_vol :
    Filter.Tendsto
      (fun N : ℕ => (2 * π / (N : ℝ)) * Real.log (borromeanKashaev N))
      Filter.atTop (nhds ClausenFunctionMathlibFiller.Vol_Borromean) := by
  have h : ClausenFunctionMathlibFiller.Vol_Borromean
      = 8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) := rfl
  rw [h]
  exact tendsto_two_pi_log_borromeanKashaev

/-- The proved instance — machine-checked (B1–B5), no sorry. -/
instance volumeConjectureBorromean_proved : VolumeConjectureBorromean :=
  ⟨tendsto_log_borromeanKashaev_vol⟩

end QOU.Knot.FigureEightVolume
