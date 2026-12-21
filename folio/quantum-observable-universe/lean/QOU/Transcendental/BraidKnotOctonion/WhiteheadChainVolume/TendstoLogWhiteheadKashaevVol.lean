import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume.TendstoTwoPiLogWhiteheadKashaev
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume.WhiteheadFunctionalQuarter

/-!
# `WhiteheadChainVolume`, step 6 of 6: `tendsto_log_whiteheadKashaev_vol`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tendsto_log_whiteheadKashaev_vol
-/


namespace QOU.Knot.FigureEightVolume

open Real


/-- **The Whitehead-chain volume-conjecture instance, machine-proved (W5).**
    `(2π/N)·log P_M → 4·Cl₂(π/2) = 4G = 8Λ(π/4) = Vol(W_{a,2,1,0})` along
    the odd orders `N = 2M+1` — the third in-repo volume-conjecture
    instance after 4₁ and the Borromean rings, and the value shared with
    the Whitehead link proper (one regular ideal octahedron).  The carrier
    `P_M` is vdV Lemma 1's phase-free positive sum; by the exact modulus
    identity `|J_N(W_{a,b,c,d})| = N^b · P_M^{c+d}` (`b ≥ 2`) the invariant-
    level rate differs only by the vanishing `(2π/N)·b·log N`.  See the
    file header for the carrier's epistemic status. -/
theorem tendsto_log_whiteheadKashaev_vol :
    Filter.Tendsto
      (fun M : ℕ => (2 * π / ((2 * M + 1 : ℕ) : ℝ))
        * Real.log (whiteheadKashaev (2 * M + 1) M))
      Filter.atTop (nhds (ClausenFunctionMathlibFiller.Vol_Borromean / 2)) := by
  have h : ClausenFunctionMathlibFiller.Vol_Borromean / 2
      = 4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) := by
    have hV : ClausenFunctionMathlibFiller.Vol_Borromean
        = 8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) := rfl
    rw [hV]
    ring
  rw [h]
  exact tendsto_two_pi_log_whiteheadKashaev

/-- **The Whitehead-chain per-link volume-conjecture carrier**, mirroring
    `VolumeConjecture41` / `VolumeConjectureBorromean`: the single content
    field is the limit identity for the `W_{a,2,1,0}` chain (volume
    `4G = Vol(𝓑₃)/2`, one regular ideal octahedron).  The instance below is
    a genuine sorry-free proof (bricks W1–W5), not a citation. -/
class VolumeConjectureWhiteheadChain : Prop where
  /-- `(2π/(2M+1))·log P_M → 4·Cl₂(π/2) = 4G` as `M → ∞`. -/
  limit_eq_vol :
    Filter.Tendsto
      (fun M : ℕ => (2 * π / ((2 * M + 1 : ℕ) : ℝ))
        * Real.log (whiteheadKashaev (2 * M + 1) M))
      Filter.atTop (nhds (ClausenFunctionMathlibFiller.Vol_Borromean / 2))

/-- The proved instance — machine-checked (W1–W5), no sorry. -/
instance volumeConjectureWhiteheadChain_proved : VolumeConjectureWhiteheadChain :=
  ⟨tendsto_log_whiteheadKashaev_vol⟩


end QOU.Knot.FigureEightVolume
