import BraidKnotOctonion.WhiteheadMarkovClosure
import QOU.Transcendental.BraidKnotOctonion.WhiteheadVolumeConjectureUnconditional

/-!
# `WhiteheadBraidVolumeConjecture`, step 1 of 7: `tendsto_zpow_at`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadBraidVolumeConjecture` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 tendsto_zpow_at
-/

namespace QOU.Knot.FigureEightVolume

open Filter Topology Complex
open QOU.Mass.QuantumSl2.Alg
open QOU.IwahoriHecke.BraidGroup (BraidGroupN)
open QOU.Torsion.MassTraceMarkovClass (artinTower)
open QOU.MathlibExt.MarkovMoves

/-! ### Continuity of van der Veen's formula -/

theorem tendsto_zpow_at {s₀ : ℂ} (h0 : s₀ ≠ 0) (m : ℤ) :
    Tendsto (fun s : ℂ => s ^ m) (𝓝 s₀) (𝓝 (s₀ ^ m)) :=
  (continuousAt_id.zpow₀ m (Or.inl h0)).tendsto
end QOU.Knot.FigureEightVolume
