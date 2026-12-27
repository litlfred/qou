import QOU.Transcendental.BraidKnotOctonion.WhiteheadBraidVolumeConjecture.WhiteheadBraidVolumeConjecture
import QOU.BraidsAndKnots.WhiteheadCarrier
import QOU.BraidsAndKnots.GenBraid.PathFinal

/-!
# The Whitehead volume conjecture for every braid presentation

`whiteheadBraid_volume_conjecture` is stated for braids Markov equivalent, in the Artin tower, to
the Whitehead word. Markov's theorem (`GeomBraid.markov`) turns "the closure is the Whitehead
link" into Markov equivalence in the link carrier, and `markovEquiv_toTot` carries that to the
Artin tower. So the statement holds for every braid, on any number of strands, whose closure is
Δ-equivalent to the Whitehead link: it is a statement about the link.

Archimedean step: T2 whiteheadLink_volume_conjecture_of_braidLink

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Knot.FigureEightVolume
open Filter Topology Complex
open QOU.Mass.QuantumSl2.Alg
open QOU.LinkCarrier (AnyBraid toTot whiteheadBraid whiteheadLink toCox_whiteheadBraid
  markovEquiv_toTot)

/-- **The volume conjecture for the Whitehead link, for every braid presentation.** Let `a` be
a braid, on any number of strands, whose closure is Δ-equivalent to the Whitehead link. Then the
normalised coloured Jones invariant `[N]⁻¹ J_N(a)` has a limit `K N` at the Kashaev point, and
`(2π/N) log ‖K N‖ → Vol(W) = Vol(Borromean)/2`. -/
theorem whiteheadLink_volume_conjecture_of_braidLink (a : AnyBraid)
    (ha : QOU.MathlibExt.PL.GeomBraid.braidLink a.1 a.2 = whiteheadLink) :
    ∃ K : ℕ → ℂ,
      (∀ N, 1 ≤ N →
        Tendsto (fun σ : GenericPt (N - 1) => braidJonesRT (N - 1) (toTot a) σ σ.2)
          (genericNhds (N - 1) (kashaevSigma N)) (nhds (K N))) ∧
      Tendsto (fun N : ℕ => (2 * Real.pi / N) * Real.log ‖K N‖) atTop
        (nhds (ClausenFunctionMathlibFiller.Vol_Borromean / 2)) := by
  have hm := (QOU.MathlibExt.PL.GeomBraid.markov a ⟨2, whiteheadBraid⟩).mp ha
  have ht := markovEquiv_toTot hm
  rw [show toTot ⟨2, whiteheadBraid⟩ = ⟨2, whiteheadWord⟩ by
    simp [toTot, toCox_whiteheadBraid]] at ht
  exact whiteheadBraid_volume_conjecture (Relation.EqvGen.symm _ _ ht)

end QOU.Knot.FigureEightVolume
