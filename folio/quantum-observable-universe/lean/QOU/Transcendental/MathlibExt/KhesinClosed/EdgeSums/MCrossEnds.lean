import QOU.Transcendental.MathlibExt.KhesinClosed.EdgeSums.MCrossCongr

/-!
# Crossing numbers and winding numbers add up over edges: `MCross.ends`

One step towards `windingNo_bdry`; see `EdgeSums.lean`.

Archimedean step: T1 MCross.ends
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

lemma MCross.ends (h : MCross μ G e 1 X) {t : ℝ} (ht : t = 0 ∨ t = 1) :
    e t ∉ G '' Metric.closedBall 0 1 := by
  rintro ⟨w, hw, h1⟩
  have h2 : t ∈ Icc (0 : ℝ) 1 := by rcases ht with rfl | rfl <;> norm_num
  have h3 := (h.inner _ ((h.mem w hw t h2).1 h1)).2
  rcases ht with rfl | rfl
  · exact lt_irrefl _ h3.1
  · exact lt_irrefl _ h3.2

end cross

end MathlibExt.KhesinClosed
