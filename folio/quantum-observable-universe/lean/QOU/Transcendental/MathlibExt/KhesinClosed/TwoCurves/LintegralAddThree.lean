import QOU.Transcendental.MathlibExt.KhesinClosed.TwoCurves.LintegralShiftLe

/-!
# The absolute Gauss integral of two short, almost straight curves: `lintegral_add_three`

One step towards `lintegral_two_curves`; see `TwoCurves.lean`.

Archimedean step: T3 lintegral_add_three
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set ENNReal QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

lemma lintegral_add_three (A : ℝ≥0∞) (S T : Set ℝ) {G₁ G₂ G₃ : ℝ × ℝ → ℝ≥0∞} (h₁ : Measurable G₁)
    (h₂ : Measurable G₂) (h₃ : Measurable G₃) :
    ∫⁻ σ in S, ∫⁻ τ in T, A * (G₁ (σ, τ) + G₂ (σ, τ) + G₃ (σ, τ)) =
      A * ((∫⁻ σ in S, ∫⁻ τ in T, G₁ (σ, τ)) + (∫⁻ σ in S, ∫⁻ τ in T, G₂ (σ, τ)) +
        ∫⁻ σ in S, ∫⁻ τ in T, G₃ (σ, τ)) := by
  have e : ∀ σ, ∫⁻ τ in T, A * (G₁ (σ, τ) + G₂ (σ, τ) + G₃ (σ, τ)) =
      A * ((∫⁻ τ in T, G₁ (σ, τ)) + (∫⁻ τ in T, G₂ (σ, τ)) + ∫⁻ τ in T, G₃ (σ, τ)) := fun σ => by
    have k1 : Measurable fun τ => G₁ (σ, τ) := h₁.comp measurable_prodMk_left
    have k2 : Measurable fun τ => G₂ (σ, τ) := h₂.comp measurable_prodMk_left
    have k3 : Measurable fun τ => G₃ (σ, τ) := h₃.comp measurable_prodMk_left
    refine (lintegral_const_mul A ((k1.add k2).add k3)).trans (congrArg (A * ·) ?_)
    exact (lintegral_add_right _ k3).trans (congrArg (· + _) (lintegral_add_right _ k2))
  simp_rw [e]
  have j1 : Measurable fun σ => ∫⁻ τ in T, G₁ (σ, τ) := h₁.lintegral_prod_right'
  have j2 : Measurable fun σ => ∫⁻ τ in T, G₂ (σ, τ) := h₂.lintegral_prod_right'
  have j3 : Measurable fun σ => ∫⁻ τ in T, G₃ (σ, τ) := h₃.lintegral_prod_right'
  refine (lintegral_const_mul A ((j1.add j2).add j3)).trans (congrArg (A * ·) ?_)
  exact (lintegral_add_right _ j3).trans (congrArg (· + _) (lintegral_add_right _ j2))

end MathlibExt.KhesinClosed
