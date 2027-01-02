/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.ChernSimonsForm.CubedManifold

/-!
# The flux through the boundary of a cube

Archimedean step: T3 `sum_faceIntegral`
-/

set_option autoImplicit false

open MeasureTheory Set QOU.Core.ChernSimonsVariation

namespace MathlibExt.ChernSimonsForm

variable {𝔸 : Type*} [NormedRing 𝔸] [NormedAlgebra ℂ 𝔸]

/-- The flux through the boundary of the cube is minus the integral of `τ (A ∧ ∂ₜA)` over the
oriented boundary. -/
theorem sum_faceIntegral (τ : 𝔸 →L[ℂ] ℂ) (a : ℝ × (Fin 3 → ℝ) → Fin 3 → 𝔸) (t : ℝ) :
    ∑ i, (faceIntegral τ a t i 1 - faceIntegral τ a t i 0) =
      -∑ s : Side, (s.sgn : ℂ) *
        sideIntegral τ (fun x => a (t, x)) (fun x => velocity a (t, x)) s := by
  have h : ∀ s : Side, faceIntegral τ a t s.1 s.level = -((![1, -1, 1] s.1 : ℝ) : ℂ) *
      sideIntegral τ (fun x => a (t, x)) (fun x => velocity a (t, x)) s := by
    rintro ⟨i, b⟩
    rw [faceIntegral, sideIntegral, ← integral_const_mul]
    refine integral_congr_ae (Filter.Eventually.of_forall fun y => ?_)
    fin_cases i
    · show τ (_ - _) = -((1 : ℝ) : ℂ) * τ (_ - _)
      rw [Complex.ofReal_one, neg_one_mul, ← map_neg, neg_sub]
      rfl
    · show τ (_ - _) = -((-1 : ℝ) : ℂ) * τ (_ - _)
      rw [Complex.ofReal_neg, Complex.ofReal_one, neg_neg, one_mul]
      rfl
    · show τ (_ - _) = -((1 : ℝ) : ℂ) * τ (_ - _)
      rw [Complex.ofReal_one, neg_one_mul, ← map_neg, neg_sub]
      rfl
  rw [Fintype.sum_prod_type, ← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  have h1 := h (i, true)
  have h0 := h (i, false)
  simp only [Side.level, ite_true, Bool.false_eq_true, ite_false] at h1 h0
  rw [h1, h0, Fintype.sum_bool]
  simp only [Side.sgn, ite_true, Bool.false_eq_true, ite_false]
  push_cast
  ring

end MathlibExt.ChernSimonsForm
