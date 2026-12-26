import QOU.Transcendental.MassTheory.ObtuseTiling.IdealTetVolumeOfVerticesNonacute
import QOU.Transcendental.MassTheory.ObtuseTiling.IdealTetVolumeOfVerticesObtuse

/-!
# `ObtuseTiling`, step 4 of 4: `idealTetVolume_of_vertices_unconditional`

Split from `QOU.Transcendental.MassTheory.ObtuseTiling` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 idealTetVolume_of_vertices_unconditional
-/


namespace QOU.Archimedean.HyperbolicVolume

open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open Real Set MeasureTheory


/-- **MILNOR'S IDENTITY, UNCONDITIONAL.**

    Vol(idealTetrahedron P₁ P₂ P₃) = Λ(α) + Λ(β) + Λ(γ)

for EVERY positive triple summing to `π` — no acuteness, no distinguished angle,
no case hypothesis at all.  The region is the independently-defined one (four
geodesic half-spaces from the four ideal vertices).

The proof is a four-way split.  All three acute is
`MostowIdealTetVolume.idealTetVolume_of_vertices` (File A4).  `γ` non-acute is
`idealTetVolume_of_vertices_nonacute`.  The other two are that same theorem after
a cyclic relabel, which `idealTetrahedron_cyclic` and `circlePoint_add_two_pi`
show is the identity on the region.  `at_most_one_obtuse` is not needed: the
split is by cases rather than by exclusion, and a triple with two non-acute
angles simply lands in a branch whose hypotheses `linarith` refutes.

Closed modulo the single cited totally-geodesic / normalized-position
identification (File A1's `geodesicPlaneThrough`), which the acute theorem
already rested on; the non-acute cases add nothing to it. -/
theorem idealTetVolume_of_vertices_unconditional {t α β γ : ℝ}
    (hα0 : 0 < α) (hβ0 : 0 < β) (hγ0 : 0 < γ) (hsum : α + β + γ = π) :
    hypVolume (idealTetrahedron (circlePoint 1 t) (circlePoint 1 (t + 2 * γ))
        (circlePoint 1 (t + 2 * γ + 2 * α)))
      = ENNReal.ofReal (Lob α + Lob β + Lob γ) := by
  rcases le_or_gt (π / 2) γ with hγ | hγ
  · exact idealTetVolume_of_vertices_nonacute hα0 hβ0 hγ hsum
  rcases le_or_gt (π / 2) α with hα | hα
  · -- relabel `(α,β,γ) ↦ (β,γ,α)` and shift the base angle to `t + 2γ`
    have hregion : idealTetrahedron (circlePoint 1 (t + 2 * γ))
          (circlePoint 1 (t + 2 * γ + 2 * α))
          (circlePoint 1 (t + 2 * γ + 2 * α + 2 * β))
        = idealTetrahedron (circlePoint 1 t) (circlePoint 1 (t + 2 * γ))
            (circlePoint 1 (t + 2 * γ + 2 * α)) := by
      rw [show t + 2 * γ + 2 * α + 2 * β = t + 2 * π by linarith,
        circlePoint_add_two_pi]
      exact idealTetrahedron_cyclic _ _ _
    have := idealTetVolume_of_vertices_nonacute (t := t + 2 * γ) (α := β)
      (β := γ) (γ := α) hβ0 hγ0 hα (by linarith)
    rw [hregion] at this
    rw [this]; ring_nf
  rcases le_or_gt (π / 2) β with hβ | hβ
  · -- relabel twice: `(α,β,γ) ↦ (γ,α,β)`, base angle `t + 2γ + 2α`
    have hregion : idealTetrahedron (circlePoint 1 (t + 2 * γ + 2 * α))
          (circlePoint 1 (t + 2 * γ + 2 * α + 2 * β))
          (circlePoint 1 (t + 2 * γ + 2 * α + 2 * β + 2 * γ))
        = idealTetrahedron (circlePoint 1 t) (circlePoint 1 (t + 2 * γ))
            (circlePoint 1 (t + 2 * γ + 2 * α)) := by
      rw [show t + 2 * γ + 2 * α + 2 * β = t + 2 * π by linarith,
        show t + 2 * π + 2 * γ = (t + 2 * γ) + 2 * π by ring,
        circlePoint_add_two_pi, circlePoint_add_two_pi]
      rw [idealTetrahedron_cyclic, idealTetrahedron_cyclic]
    have := idealTetVolume_of_vertices_nonacute (t := t + 2 * γ + 2 * α) (α := γ)
      (β := α) (γ := β) hγ0 hα0 hβ (by linarith)
    rw [hregion] at this
    rw [this]; ring_nf
  · -- all three acute
    exact MostowIdealTetVolume.idealTetVolume_of_vertices hα0 hβ0 hγ0 hα hβ hγ hsum


end QOU.Archimedean.HyperbolicVolume
