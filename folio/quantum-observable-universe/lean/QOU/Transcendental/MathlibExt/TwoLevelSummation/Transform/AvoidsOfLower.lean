import QOU.Transcendental.MathlibExt.TwoLevelSummation.Phi
import QOU.Transcendental.MathlibExt.TwoLevelSummation.GaussKernel

/-!
# The sum of the square, for a general kernel: `Avoids.of_lower`

A step of `Transform`.

Archimedean step: T2 Avoids.of_lower
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology MeasureTheory

namespace LaplaceKernel

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} {L : LaplaceKernel S μ}

theorem Avoids.of_lower {δ : ℝ} (hδ : 0 < δ) (h1 : ∀ s, δ ≤ ‖1 - Complex.exp (L.ω s)‖)
    (h2 : ∀ s, δ ≤ ‖1 - Complex.exp (L.ω s) ^ 2 / Complex.exp L.ℓ‖) : L.Avoids := by
  have hP := norm_pos_iff.2 (Complex.exp_ne_zero L.ℓ)
  set P := ‖Complex.exp L.ℓ‖
  refine ⟨fun s => norm_pos_iff.1 (hδ.trans_le (h1 s)),
      fun s => norm_pos_iff.1 (hδ.trans_le (h2 s)),
    ⟨δ⁻¹, fun s => ?_⟩, ⟨δ⁻¹, fun s => ?_⟩, ⟨P + (1 + P) / δ, fun s => ?_⟩⟩
  · rw [norm_inv]; exact inv_anti₀ hδ (h1 s)
  · rw [norm_inv]; exact inv_anti₀ hδ (h2 s)
  · set z := Complex.exp (L.ω s)
    have h := h2 s
    set D := ‖1 - z ^ 2 / Complex.exp L.ℓ‖
    have hD : 0 < D := hδ.trans_le h
    have h3 : ‖z‖ ^ 2 ≤ P * (D + 1) := by
      have h4 : ‖z ^ 2 / Complex.exp L.ℓ‖ ≤ D + 1 := by
        have := norm_sub_norm_le (z ^ 2 / Complex.exp L.ℓ) 1
        rw [norm_sub_rev, norm_one] at this; linarith
      rwa [norm_div, norm_pow, div_le_iff₀' hP] at h4
    have h5 : ‖z‖ ≤ 1 + ‖z‖ ^ 2 := by nlinarith [sq_nonneg (‖z‖ - 1)]
    rw [norm_mul, norm_inv, ← div_eq_mul_inv, div_le_iff₀ hD, add_mul, div_mul_eq_mul_div]
    have h6 : 1 + P ≤ (1 + P) * D / δ := by rw [le_div_iff₀ hδ]; gcongr
    nlinarith

end LaplaceKernel

end MathlibExt.TwoLevel
