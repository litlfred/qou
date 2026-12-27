import QOU.Transcendental.MathlibExt.KhesinClosed.Link.RingFract

/-!
# The linking number of two disjoint loops: `Spans.eq`

One step towards `exists_link`; see `Link.lean`.

Archimedean step: T2 Spans.eq
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}

section defs

variable {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

omit [TopologicalSpace M] in
lemma Spans.eq {G G' : ℂ → M} {a : ℝ → M} (h : Spans G a) (h' : Spans G' a) (s : ℝ) :
    G (ring 0 1 s) = G' (ring 0 1 s) := by
  have h1 : Int.fract s ∈ Icc (0 : ℝ) 1 := ⟨Int.fract_nonneg s, (Int.fract_lt_one s).le⟩
  rw [ring_fract, h _ h1, h' _ h1]

end defs

end MathlibExt.KhesinClosed
