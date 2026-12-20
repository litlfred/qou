import QOU.Transcendental.BraidKnotOctonion.WhiteheadBraidVolumeConjecture.TendstoZpowAt
import BraidKnotOctonion.WhiteheadMarkovClosure
import QOU.Transcendental.BraidKnotOctonion.WhiteheadVolumeConjectureUnconditional

/-!
# `WhiteheadBraidVolumeConjecture`, step 2 of 7: `tendsto_vdvWhiteheadLinkJones`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadBraidVolumeConjecture` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 tendsto_vdvWhiteheadLinkJones
-/

namespace QOU.Knot.FigureEightVolume
open Filter Topology Complex
open QOU.Mass.QuantumSl2.Alg
open QOU.IwahoriHecke.BraidGroup (BraidGroupN)
open QOU.Torsion.MassTraceMarkovClass (artinTower)
open QOU.MathlibExt.MarkovMoves

/-- **van der Veen's formula is continuous** at every `s₀ ≠ 0` at which no denominator
`1 − s^{2i}`, `1 ≤ i < N`, of the clasp function vanishes. -/
theorem tendsto_vdvWhiteheadLinkJones {N : ℕ} {s₀ : ℂ} (h0 : s₀ ≠ 0)
    (hroot : ∀ i : ℕ, 1 ≤ i → i < N → 1 - s₀ ^ (2 * (i : ℤ)) ≠ 0) :
    Tendsto (fun s => vdvWhiteheadLinkJones s N) (𝓝 s₀) (𝓝 (vdvWhiteheadLinkJones s₀ N)) := by
  have hz := tendsto_zpow_at h0
  unfold vdvWhiteheadLinkJones
  refine tendsto_finset_sum _ fun n hn => ?_
  have hn := Finset.mem_range.mp hn
  unfold vdvBeltFused vdvClasp
  refine (tendsto_finset_sum _ fun j _ => hz _).mul ?_
  refine (hz _).mul (tendsto_finset_sum _ fun k _ => ?_)
  refine (hz _).mul (tendsto_finset_prod _ fun j hj => ?_)
  have hj := Finset.mem_range.mp hj
  refine Tendsto.div ((tendsto_const_nhds.sub (hz _)).mul (tendsto_const_nhds.sub (hz _)))
    (tendsto_const_nhds.sub (hz _)) ?_
  have h := hroot (j + 1) (by omega) (by omega)
  push_cast at h
  exact h
end QOU.Knot.FigureEightVolume
