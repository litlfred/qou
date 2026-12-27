import QOU.Transcendental.MathlibExt.KhesinClosed.PiecewiseCurves

/-!
# The linking number of two disjoint loops: `Apart.symm`

One step towards `exists_link`; see `Link.lean`.

Archimedean step: T2 Apart.symm
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}

section defs

variable {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

variable (I) in
/-- A piecewise `C¹` loop, run through in unit time. -/
structure IsLoop (a : ℝ → M) : Prop where
  piecewise : PiecewiseC1 I a 1
  closed : a 1 = a 0

/-- The curves do not meet. -/
def Apart (a b : ℝ → M) : Prop := ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, a s ≠ b t

omit [TopologicalSpace M] in
lemma Apart.symm {a b : ℝ → M} (h : Apart a b) : Apart b a := fun s hs t ht e => h t ht s hs e.symm

end defs

end MathlibExt.KhesinClosed
