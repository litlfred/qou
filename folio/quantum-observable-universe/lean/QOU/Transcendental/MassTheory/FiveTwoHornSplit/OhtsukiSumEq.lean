import QOU.Transcendental.MassTheory.FiveTwoHornSplit.OhtsukiTermEq

/-!
# `FiveTwoHornSplit`, step 12 of 20: `ohtsukiSum_eq`

Split from `QOU.Transcendental.MassTheory.FiveTwoHornSplit` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoHornSplit.lean`.

Archimedean step: T3 ohtsukiSum_eq
-/

namespace QOU.Knot.FiveTwoHorn

open Real QOU.Archimedean QOU.Knot.FigureEightVolume
open _root_.BlochWignerLobachevsky

/-- The Ohtsuki sum of the 5₂ knot at `ζ = e^{2πi/N}`. -/
noncomputable def ohtsukiSum (N : ℕ) : ℂ :=
  ∑ p ∈ (Finset.range N ×ˢ Finset.range N).filter (fun p => p.1 + p.2 < N),
    ohtsukiTerm N p.1 p.2

/-- **Only the phase is left.** `O_N` is a sum of explicit unit phases
`i^{i+2j}·w^{Φ(i,j)}` weighted by positive horn amplitudes `N²/(S_i S_j²)`. -/
theorem ohtsukiSum_eq (N : ℕ) :
    ohtsukiSum N
      = ∑ p ∈ (Finset.range N ×ˢ Finset.range N).filter (fun p => p.1 + p.2 < N),
          ohtsukiPhase N p.1 p.2 * (ohtsukiAmp N p.1 p.2 : ℂ) := by
  unfold ohtsukiSum
  refine Finset.sum_congr rfl (fun p hp => ?_)
  obtain ⟨hp1, -⟩ := Finset.mem_filter.mp hp
  obtain ⟨hi, hj⟩ := Finset.mem_product.mp hp1
  exact ohtsukiTerm_eq (Finset.mem_range.mp hi) (Finset.mem_range.mp hj)

/-! ## The horn product is the 4₁ Kashaev term; its minimum -/

end QOU.Knot.FiveTwoHorn
