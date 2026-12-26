import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import Mathlib.Analysis.SpecialFunctions.NonIntegrable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.LoopDefs

/-!
# The Möbius energy of a rectifiable loop: `isRoundCircle_range_roundCircle`

Archimedean step: T3 `isRoundCircle_range_roundCircle`

-- Ref: [bryson-freedman-he-wang1993] Theorem A
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace ENNReal

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
variable {c e f : E} {ρ : ℝ} (hρ : 0 < ρ) (he : ‖e‖ = 1) (hf : ‖f‖ = 1) (hef : ⟪e, f⟫ = 0)
include hρ he hf hef

theorem isRoundCircle_range_roundCircle : IsRoundCircle (range (roundCircle c e f ρ)) := by
  refine ⟨c, e, f, ρ, hρ, he, hf, hef, ?_⟩
  ext z
  constructor
  · rintro ⟨t, rfl⟩
    exact ⟨ρ * Real.cos (t / ρ), ρ * Real.sin (t / ρ), by
      linear_combination ρ ^ 2 * Real.sin_sq_add_cos_sq (t / ρ), by rw [roundCircle, add_assoc]⟩
  · rintro ⟨x, y, hxy, rfl⟩
    have hn : ‖(⟨x, y⟩ : ℂ)‖ = ρ := by
      rw [← pow_left_inj₀ (norm_nonneg _) hρ.le two_ne_zero, ← Complex.normSq_eq_norm_sq, Complex.normSq_mk]
      linarith
    refine ⟨ρ * Complex.arg ⟨x, y⟩, ?_⟩
    have h1 := Complex.norm_mul_cos_arg (⟨x, y⟩ : ℂ)
    have h2 := Complex.norm_mul_sin_arg (⟨x, y⟩ : ℂ)
    rw [hn] at h1 h2
    rw [roundCircle, mul_div_cancel_left₀ _ hρ.ne', h1, h2, add_assoc]

end MobiusEnergy
