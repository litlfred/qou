import QOU.Transcendental.MassTheory.ObtuseTiling.MeasurableSetObtuseWedges

/-!
# `ObtuseTiling`, step 10 of 20: `obtuseWedges_subset_inscribedTriangle_of_ne`

Split from `QOU.Transcendental.MassTheory.ObtuseTiling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ObtuseTiling.lean`.

Archimedean step: T3 obtuseWedges_subset_inscribedTriangle_of_ne
-/

namespace QOU.Archimedean.HyperbolicVolume
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open Real Set MeasureTheory

/-- **The reverse inclusion.**  A point of the obtuse figure off the `γ`-chord
LINE lies in the triangle.

Its own wedge supplies one chord directly and the neighbouring one through
`wedgeAt_lt_chord_next` / `_prev` — both usable because `α` and `β` are acute.
The `γ`-chord is the one that cannot be proved directly (`γ` obtuse puts
`R cos γ < 0`, outside every chord helper's range, and `W_α ⊄ chordHalfplane R
(t+γ) γ` in fact); it is extracted from `w ∉ W_sub` by
`gamma_chord_of_mem_alpha` / `_beta`, which conclude `≤`.  Ruling out the
equality case is exactly the hypothesis `hchord`, and is why this direction is
a.e. rather than strict. -/
theorem obtuseWedges_subset_inscribedTriangle_of_ne {R t α β γ : ℝ}
    (hα0 : 0 < α) (hβ0 : 0 < β) (hγ : π / 2 < γ) (hsum : α + β + γ = π)
    {w : ℝ × ℝ} (hw : w ∈ obtuseWedges R t α β γ)
    (hchord : w.1 * Real.cos (t + γ) + w.2 * Real.sin (t + γ) ≠ R * Real.cos γ) :
    w ∈ inscribedTriangle R t α β γ := by
  obtain ⟨hα, hβ⟩ := acute_of_obtuse_third hα0 hβ0 hγ hsum
  obtain ⟨hmem, hnot⟩ := hw
  rcases hmem with hwα | hwβ
  · -- in `W_α`: the α-chord is its own, the β-chord is its NEXT neighbour's
    refine ⟨⟨?_, hwα.1⟩, ?_⟩
    · exact lt_of_le_of_ne
        (gamma_chord_of_mem_alpha hα0 hβ0 hγ hsum hwα hnot) hchord
    · have h := wedgeAt_lt_chord_next hα0 hα hβ0 hβ w hwα
      rwa [show t + 2 * γ + α + α + β = t + 2 * γ + 2 * α + β by ring] at h
  · -- in `W_β`: the β-chord is its own, the α-chord is its PREVIOUS neighbour's
    refine ⟨⟨?_, ?_⟩, hwβ.1⟩
    · exact lt_of_le_of_ne
        (gamma_chord_of_mem_beta hα0 hβ0 hγ hsum hwβ hnot) hchord
    · have h := wedgeAt_lt_chord_prev hβ0 hβ hα0 hα w hwβ
      rwa [show t + 2 * γ + 2 * α + β - β - α = t + 2 * γ + α by ring] at h

end QOU.Archimedean.HyperbolicVolume
