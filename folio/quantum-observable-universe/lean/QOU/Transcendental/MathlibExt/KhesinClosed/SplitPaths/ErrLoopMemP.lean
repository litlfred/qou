import QOU.Transcendental.MathlibExt.KhesinClosed.SplitPaths.LegLoopMemP

/-!
# Closed orbits for a general system of paths: `errLoop_memP`

One step towards `split_paths`; see `SplitPaths.lean`.

Archimedean step: T1 the angle along a curve
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]
variable {g : ℝ → M → M} {c : M → M → ℝ → M} {C C' : M → ℝ → M}

omit [MetricSpace M] [ChartedSpace H M] in
/-- A set that contains the curves contains the end loop. -/
lemma errLoop_memP (h0 : ∀ x, g 0 x = x) {T : ℝ} {N : ℕ} (y : M) {S : Set M}
    (hS : ∀ i, ∀ s ∈ Icc (0 : ℝ) 1, crvP g c C T N i y s ∈ S) :
    ∀ s ∈ Icc (0 : ℝ) 1, errLoop c C (g T y) y s ∈ S := by
  have a5 := hS (Sum.inl 0)
  have e5 : crvP g c C T N (Sum.inl 0) y = C y := by simp [crvP, h0]
  rw [e5] at a5
  exact jn_mem (hS (Sum.inr 2)) (jn_mem a5 (rev_mem (hS (Sum.inr 1))))

end

end MathlibExt.KhesinClosed
