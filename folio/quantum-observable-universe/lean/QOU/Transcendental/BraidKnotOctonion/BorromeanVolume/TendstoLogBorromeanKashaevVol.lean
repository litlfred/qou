import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume.TendstoTwoPiLogBorromeanKashaev

/-!
# `BorromeanVolume`, step 17 of 17: `tendsto_log_borromeanKashaev_vol`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanVolume` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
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

/-- **The Borromean per-link volume-conjecture carrier**, mirroring
    `VolumeConjecture41`: the single content field is the limit identity for
    the positive-sum carrier. Kept as a class for downstream API symmetry
    with the 4₁ instance; the instance below is a genuine sorry-free proof
    (brick B5), not a citation. -/
class VolumeConjectureBorromean : Prop where
  /-- `(2π/N)·log ⟨𝓑₃⟩_N → Vol(𝓑₃) = 8·Cl₂(π/2) = 8G` as `N → ∞`. -/
  limit_eq_vol :
    Filter.Tendsto
      (fun N : ℕ => (2 * π / (N : ℝ)) * Real.log (borromeanKashaev N))
      Filter.atTop (nhds ClausenFunctionMathlibFiller.Vol_Borromean)

/-- The proved instance — machine-checked (B1–B5), no sorry. -/
instance volumeConjectureBorromean_proved : VolumeConjectureBorromean :=
  ⟨tendsto_log_borromeanKashaev_vol⟩

end QOU.Knot.FigureEightVolume
