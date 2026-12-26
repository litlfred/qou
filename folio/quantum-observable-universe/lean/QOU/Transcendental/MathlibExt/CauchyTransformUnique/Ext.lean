import QOU.Transcendental.MathlibExt.CauchyTransformUnique.SpanAlgebra
import QOU.Transcendental.MathlibExt.CauchyTransformUnique.Mass
import Mathlib.MeasureTheory.Measure.FiniteMeasureExt

/-!
# The Cauchy transform determines a measure

Two finite measures on the real line with the same Cauchy transform
`∫ dP(x) / (z - x)` at every `z` off the real axis are equal (`ext_of_cauchyTransform`).

**Why.** The functions `r_z(x) = 1 / (z - x)` separate the points of the line. By
`r_z r_w = (r_z - r_w) / (w - z)` the product of two of them is a combination of two of them, and `r_z²` is a uniform limit
of such combinations. So the closed span of `1` and the `r_z` is a star algebra, on which the two integrals agree, and a
star algebra of bounded continuous functions that separates points determines a finite measure.

Archimedean step: T1 ext_of_cauchyTransform
-/

set_option autoImplicit false

namespace MeasureTheory.CauchyTransform

open MeasureTheory BoundedContinuousFunction Filter Topology

/-- The star algebra of the functions `c + g` with `g` in the closed span of the `1 / (z - x)`. -/
noncomputable def resAlg : StarSubalgebra ℂ (ℝ →ᵇ ℂ) where
  carrier := {f | ∃ c : ℂ, f - algebraMap ℂ _ c ∈ resSpan}
  mul_mem' := by
    rintro f g ⟨c, hf⟩ ⟨d, hg⟩
    refine ⟨c * d, ?_⟩
    have h := resSpan.add_mem (resSpan_mul_star.1 _ hf _ hg) (resSpan.add_mem (resSpan.smul_mem d hf) (resSpan.smul_mem c hg))
    convert h using 1
    rw [map_mul, Algebra.smul_def, Algebra.smul_def]
    ring
  add_mem' := by
    rintro f g ⟨c, hf⟩ ⟨d, hg⟩
    refine ⟨c + d, ?_⟩
    convert resSpan.add_mem hf hg using 1
    rw [map_add]; ring
  algebraMap_mem' := fun c => ⟨c, by rw [sub_self]; exact resSpan.zero_mem⟩
  star_mem' := by
    rintro f ⟨c, hf⟩
    refine ⟨star c, ?_⟩
    convert resSpan_mul_star.2 _ hf using 1
    rw [star_sub, algebraMap_star_comm]

/-- **The Cauchy transform determines a finite measure on the line.** -/
theorem ext_of_cauchyTransform {P Q : Measure ℝ} [IsFiniteMeasure P] [IsFiniteMeasure Q]
    (h : ∀ z : ℂ, z.im ≠ 0 → ∫ x, 1 / (z - x) ∂P = ∫ x, 1 / (z - x) ∂Q) : P = Q := by
  have h0 := mass_eq_of_cauchyTransform h
  refine ext_of_forall_mem_subalgebra_integral_eq_of_pseudoEMetric_complete_countable (𝕜 := ℂ) (A := resAlg) ?_ ?_
  · intro x y hxy
    refine ⟨fun x => (Complex.I - x)⁻¹, ⟨_, ⟨res Complex.I (by simp), ⟨0, ?_⟩, rfl⟩, rfl⟩, fun he => hxy ?_⟩
    · rw [map_zero, sub_zero]; exact Submodule.le_topologicalClosure _ (Submodule.subset_span ⟨_, _, rfl⟩)
    · have := sub_right_injective (inv_injective he)
      exact_mod_cast this
  · rintro f ⟨c, hf⟩
    have hint : ∀ (R : Measure ℝ) [IsFiniteMeasure R] (g : ℝ →ᵇ ℂ), Integrable g R := fun R _ g => g.integrable R
    have key : ∀ g ∈ resSpan, ∫ x, g x ∂P = ∫ x, g x ∂Q := by
      let N : Submodule ℂ (ℝ →ᵇ ℂ) :=
        { carrier := {g | ∫ x, g x ∂P = ∫ x, g x ∂Q}
          add_mem' := fun {f g} hf hg => by
            simp only [Set.mem_setOf_eq, BoundedContinuousFunction.add_apply] at *
            rw [integral_add (hint P f) (hint P g), integral_add (hint Q f) (hint Q g), hf, hg]
          zero_mem' := by simp
          smul_mem' := fun a g hg => by
            simp only [Set.mem_setOf_eq, BoundedContinuousFunction.smul_apply] at *
            rw [integral_smul, integral_smul, hg] }
      have hcont : ∀ (R : Measure ℝ) [IsFiniteMeasure R], Continuous fun g : ℝ →ᵇ ℂ => ∫ x, g x ∂R := fun R _ => by
        refine continuous_iff_continuousAt.2 fun g => ?_
        rw [ContinuousAt, tendsto_iff_norm_sub_tendsto_zero]
        refine squeeze_zero (fun _ => norm_nonneg _) (fun f => ?_) (g := fun f => R.real Set.univ * ‖f - g‖) ?_
        · rw [← integral_sub (hint R f) (hint R g)]
          simpa using (f - g).norm_integral_le_mul_norm R
        · have := (continuous_const.mul (continuous_id.sub continuous_const).norm : Continuous fun f => R.real Set.univ * ‖id f - g‖).tendsto g
          simpa [Function.comp_def, Pi.mul_def, Pi.add_def, Pi.sub_def, Pi.neg_def, Pi.smul_def] using this
      have hN : IsClosed (N : Set (ℝ →ᵇ ℂ)) := isClosed_eq (hcont P) (hcont Q)
      refine Submodule.topologicalClosure_minimal _ (Submodule.span_le.2 ?_) hN
      rintro _ ⟨z, hz, rfl⟩
      have := h z hz
      simp only [one_div] at this
      exact this
    have h1 := key _ hf
    have e : ∀ x, (f - algebraMap ℂ (ℝ →ᵇ ℂ) c) x = f x - c := fun x => rfl
    simp only [e] at h1
    rw [integral_sub (hint P f) (integrable_const _), integral_sub (hint Q f) (integrable_const _), integral_const,
      integral_const, Measure.real, Measure.real, h0] at h1
    exact sub_left_injective h1

end MeasureTheory.CauchyTransform
