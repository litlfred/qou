import QOU.Transcendental.MathlibExt.KhesinClosed.Link.SpansEq

/-!
# The linking number of two disjoint loops: `Spans.apart`

One step towards `exists_link`; see `Link.lean`.

Archimedean step: T2 Spans.apart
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
lemma Spans.apart {G : ℂ → M} {a b : ℝ → M} (h : Spans G a) (hd : Apart a b) (s : ℝ) :
    ∀ t ∈ Icc (0 : ℝ) 1, G (ring 0 1 s) ≠ b t := fun t ht => by
  have h1 : Int.fract s ∈ Icc (0 : ℝ) 1 := ⟨Int.fract_nonneg s, (Int.fract_lt_one s).le⟩
  rw [ring_fract, h _ h1]
  exact hd _ h1 t ht

end defs

end MathlibExt.KhesinClosed
