import QOU.Transcendental.MathlibExt.KhesinClosed.EdgeSums.EdgeSignCongr

/-!
# Crossing numbers and winding numbers add up over edges: `MCross.congr`

One step towards `windingNo_bdry`; see `EdgeSums.lean`.

Archimedean step: T1 MCross.congr
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

section cross

variable {μ : ThreeForm I M} {G : ℂ → M} {e e' : ℝ → M} {X X' Y : Finset (ℂ × ℝ)}

/-- Crossings depend only on the curve on `[0, 1]`. -/
lemma MCross.congr (h : MCross μ G e 1 X) (he : ∀ t ∈ Icc (0 : ℝ) 1, e' t = e t) :
    MCross μ G e' 1 X ∧ mSum μ G e' X = mSum μ G e X := by
  have hev : ∀ p ∈ X, e' =ᶠ[𝓝 p.2] e := fun p hp => by
    filter_upwards [Icc_mem_nhds (h.inner p hp).2.1 (h.inner p hp).2.2] with t ht using he t ht
  refine ⟨⟨fun w hw t ht => by rw [he t ht]; exact h.mem w hw t ht, h.inner,
    fun p hp => (h.diff p hp).congr_of_eventuallyEq (hev p hp),
    fun p hp => by rw [edgeSign_congr (hev p hp)]; exact h.sign p hp⟩, ?_⟩
  exact Finset.sum_congr rfl fun p hp => by rw [edgeSign_congr (hev p hp)]

end cross

end MathlibExt.KhesinClosed
