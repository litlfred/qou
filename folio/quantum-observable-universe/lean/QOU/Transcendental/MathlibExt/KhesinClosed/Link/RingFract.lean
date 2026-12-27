import QOU.Transcendental.MathlibExt.KhesinClosed.Link.ApartSymm

/-!
# The linking number of two disjoint loops: `ring_fract`

One step towards `exists_link`; see `Link.lean`.

Archimedean step: T2 ring_fract
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}

section defs

variable {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- The disc `G` spans the loop `a`. -/
def Spans (G : ℂ → M) (a : ℝ → M) : Prop := ∀ s ∈ Icc (0 : ℝ) 1, G (ring 0 1 s) = a s

/-- **The linking number** of the loops `a` and `b` is `n`. -/
def Link (μ : ThreeForm I M) (a b : ℝ → M) (n : ℤ) : Prop :=
  Apart a b ∧ ∃ (G : ℂ → M) (X : Finset (ℂ × ℝ)), IsDisc I G ∧ Spans G a ∧ MCross μ G b 1 X ∧
    mSum μ G b X = n

/-- The boundary points of a disc, for all times. -/
lemma ring_fract (s : ℝ) : ring 0 1 s = ring 0 1 (Int.fract s) := by
  have h2 : Circle.exp (2 * Real.pi * s) = Circle.exp (2 * Real.pi * Int.fract s) := by
    refine Circle.exp_eq_exp.2 ⟨⌊s⌋, ?_⟩
    have := Int.self_sub_floor s
    rw [← this]; ring
  rw [ring, h2, ring]

end defs

end MathlibExt.KhesinClosed
