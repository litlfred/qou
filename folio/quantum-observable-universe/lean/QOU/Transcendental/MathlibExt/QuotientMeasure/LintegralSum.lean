import QOU.Transcendental.MathlibExt.QuotientMeasure.SmulInvariantMeasure

/-!
# The invariant measure on the quotient by a group with a set of representatives of finite measure, step 2 of 4: `lintegral_sum`

The overview is in `QOU.Transcendental.MathlibExt.QuotientMeasure`.

Archimedean step: T3 `QuotientMeasure.lintegral_sum`
-/

namespace MathlibExt.QuotientMeasure

open Set MeasureTheory TopologicalSpace
open scoped ENNReal Topology Pointwise

attribute [-instance] Quotient.instMeasurableSpace Quot.instMeasurableSpace

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [PolishSpace G]
  [MeasurableSpace G] [BorelSpace G] (l : Measure G) {Λ : Subgroup G} [Countable Λ] {D : Set G}

variable [l.IsMulLeftInvariant] [l.IsMulRightInvariant] [MeasurableSpace (G ⧸ Λ)]
  [BorelSpace (G ⧸ Λ)] {F : Set G}

omit [PolishSpace G] [l.IsMulLeftInvariant] [MeasurableSpace (G ⧸ Λ)] [BorelSpace (G ⧸ Λ)] in
/-- The sum over the cosets has the same integral. -/
theorem lintegral_sum (hF : IsFundamentalDomain Λ.op F l) {w : G → ℝ≥0∞} (hw : Measurable w) :
    ∫⁻ x in F, ∑' γ : Λ, w (x * γ) ∂l = ∫⁻ x, w x ∂l := by
  refine (lintegral_tsum fun γ : Λ =>
    (hw.comp (measurable_mul_const (γ : G))).aemeasurable).trans ?_
  rw [hF.lintegral_eq_tsum'', ← (Subgroup.equivOp Λ).tsum_eq]
  rfl

end MathlibExt.QuotientMeasure
