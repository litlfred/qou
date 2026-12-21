import QOU.Transcendental.BraidKnotOctonion.WhiteheadJonesLaurentKashaev
import BraidKnotOctonion.WhiteheadJonesLaurent
import QOU.Transcendental.BraidKnotOctonion.WhiteheadBraidVolumeConjecture
import QOU.Transcendental.BraidKnotOctonion.WhiteheadBraidVolumeConjecture.WhiteheadBraidVolumeConjecture
import QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma1RootOfUnityKashaev
import QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma1RootOfUnityKashaev.VdvWhiteheadLinkJonesAtKashaevPoint

/-!
# `WhiteheadJonesLaurentKashaev`, step 2 of 2: `whiteheadLaurent_volume_conjecture`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadJonesLaurentKashaev` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 whiteheadLaurent_volume_conjecture
-/


namespace QOU.Knot.FigureEightVolume

open Polynomial Finset
open QOU.IwahoriHecke.BraidGroup (BraidGroupN)
open QOU.Torsion.MassTraceMarkovClass (artinTower)
open QOU.MathlibExt.MarkovMoves


/-- **The volume conjecture for the Markov class of `whiteheadWord`, with the Kashaev value as an
evaluation.** `(2π/N) log ‖P_N(e^{πi/N})‖ → Vol_Borromean / 2`, where
`P_N ∈ ℤ[q, q⁻¹]` is the Laurent polynomial that equals `[N]⁻¹ J_N` of that braid class at every generic `q`. -/
theorem whiteheadLaurent_volume_conjecture :
    Filter.Tendsto
      (fun N : ℕ => (2 * Real.pi / N) * Real.log ‖evalL
        (Complex.exp (((Real.pi / N : ℝ) : ℂ) * Complex.I)) (Complex.exp_ne_zero _)
        (whiteheadLaurent N)‖)
      Filter.atTop (nhds (ClausenFunctionMathlibFiller.Vol_Borromean / 2)) := by
  refine whiteheadLink_volume_conjecture.congr' ?_
  filter_upwards [Filter.eventually_ge_atTop 1] with N hN
  rw [laurent_at_kashaev_point hN]


end QOU.Knot.FigureEightVolume
