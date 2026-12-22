import QOU.Transcendental.BraidKnotOctonion.WhiteheadBraidVolumeConjecture.KashaevSigmaSq
import QOU.Transcendental.BraidKnotOctonion.WhiteheadBraidVolumeConjecture.TendstoBraidJonesRTWhitehead
import BraidKnotOctonion.WhiteheadMarkovClosure
import QOU.Transcendental.BraidKnotOctonion.WhiteheadVolumeConjectureUnconditional

/-!
# `WhiteheadBraidVolumeConjecture`, step 7 of 7: `whiteheadBraid_volume_conjecture`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadBraidVolumeConjecture` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 whiteheadBraid_volume_conjecture
-/

namespace QOU.Knot.FigureEightVolume
open Filter Topology Complex
open QOU.Mass.QuantumSl2.Alg
open QOU.IwahoriHecke.BraidGroup (BraidGroupN)
open QOU.Torsion.MassTraceMarkovClass (artinTower)
open QOU.MathlibExt.MarkovMoves

/-- **The volume conjecture for the coloured Jones of the Whitehead braid closure.** For every
braid `p` Markov-equivalent to the Whitehead braid, the normalised invariant `[N]⁻¹ J_N(p)` has
a limit `K N` at the Kashaev point, and `(2π/N) log ‖K N‖ → Vol(W) = Vol(Borromean)/2`. -/
theorem whiteheadBraid_volume_conjecture {p : Tot BraidGroupN}
    (hp : MarkovEquiv artinTower ⟨2, whiteheadWord⟩ p) :
    ∃ K : ℕ → ℂ,
      (∀ N, 1 ≤ N →
        Tendsto (fun σ : GenericPt (N - 1) => braidJonesRT (N - 1) p σ σ.2)
          (genericNhds (N - 1) (kashaevSigma N)) (𝓝 (K N))) ∧
      Tendsto (fun N : ℕ => (2 * Real.pi / N) * Real.log ‖K N‖) atTop
        (𝓝 (ClausenFunctionMathlibFiller.Vol_Borromean / 2)) :=
  ⟨whiteheadLinkKashaev, fun _ hN => tendsto_braidJonesRT_whitehead hN hp,
    whiteheadLink_volume_conjecture⟩

/-- **The generic approach is not vacuous**: every punctured neighbourhood of `σ₀` contains a
generic point, because the generic hypotheses hold on a punctured neighbourhood. -/
example (m : ℕ) (σ₀ : ℂ) : (genericNhds m σ₀).NeBot := by
  refine Filter.comap_neBot fun t ht => ?_
  haveI : (𝓝[≠] σ₀).NeBot := NormedField.nhdsNE_neBot _
  obtain ⟨σ, hσt, hσg⟩ := Filter.nonempty_of_mem (Filter.inter_mem ht (eventually_braidGeneric m σ₀))
  exact ⟨⟨σ, hσg⟩, hσt⟩

end QOU.Knot.FigureEightVolume
