import QOU.Transcendental.MathlibExt.KhesinClosed.EdgeSums.IsLoopBdry

/-!
# Crossing numbers and winding numbers add up over edges: `bdry_mem`

One step towards `windingNo_bdry`; see `EdgeSums.lean`.

Archimedean step: T1 bdry_mem
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

section cells

variable {e₁ e₂ e₃ e₄ : ℝ → M}

lemma bdry_mem {Y : Type*} {e₁ e₂ e₃ e₄ : ℝ → Y} {A : Set Y} (h₁ : ∀ s ∈ Icc (0 : ℝ) 1, e₁ s ∈ A)
    (h₂ : ∀ s ∈ Icc (0 : ℝ) 1, e₂ s ∈ A) (h₃ : ∀ s ∈ Icc (0 : ℝ) 1, e₃ s ∈ A)
    (h₄ : ∀ s ∈ Icc (0 : ℝ) 1, e₄ s ∈ A) : ∀ s ∈ Icc (0 : ℝ) 1, bdry e₁ e₂ e₃ e₄ s ∈ A :=
  jn_mem (jn_mem h₁ h₂) (jn_mem (rev_mem h₃) (rev_mem h₄))

end cells

end MathlibExt.KhesinClosed
