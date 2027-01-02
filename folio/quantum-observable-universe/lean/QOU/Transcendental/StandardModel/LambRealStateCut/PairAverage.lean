import QOU.Transcendental.StandardModel.LambRealStateCut.Channels
import QOU.Transcendental.StandardModel.LambRealStateCut.EvenPart
import QOU.Transcendental.StandardModel.LambRealStateCut.Kernel

/-!
# The pair average in closed form

If the even part of the integrand is a combination of `1/(1+κ²c²)` and a quadratic polynomial, the
average over the directions of the pair is an arctangent and a rational term.

Archimedean step: T3 pairAverage_closed

LaTeX label: `thm:lamb-real-state-cut`
-/

set_option autoImplicit false

open Complex intervalIntegral

namespace QOU.StandardModel.LambRealStateCut

/-- The pair average in closed form, from the even part of its integrand. -/
theorem pairAverage_closed {N : ℂ → ℂ → ℂ → ℂ → ℂ}
    (hN : ∀ a l3 : ℂ, Continuous fun x : ℂ × ℂ => N a x.1 l3 x.2) {w M β γ δ : ℝ} (hM : 0 < M)
    (hr : 0 < pairMom w M)
    (he : ∀ c : ℝ, (pairIntegrand N w M (pairMom w M) c + pairIntegrand N w M (pairMom w M) (-c)) / 2
      = ((0 / (1 + (2 * pairMom w M / (1 + M)) ^ 2 * c ^ 2) ^ 2
          + β / (1 + (2 * pairMom w M / (1 + M)) ^ 2 * c ^ 2) + γ + δ * c ^ 2 : ℝ) : ℂ)) :
    pairAverage N w M = ((1 / w * (β * (1 + M) * Real.arctan (2 * pairMom w M / (1 + M))
      + 2 * pairMom w M * (γ + δ / 3)) : ℝ) : ℂ) := by
  have hden : ∀ c : ℝ, (1 + M - 2 * I * (pairMom w M) * c : ℂ) ≠ 0 := fun c h => by
    have := congrArg Complex.re h
    simp at this
    linarith
  have hco : Continuous (pairIntegrand N w M (pairMom w M)) := by
    unfold pairIntegrand
    refine Continuous.div ?_ (by fun_prop) hden
    exact (hN _ _).comp (f := fun c : ℝ => ((1 - I * (pairMom w M) * c : ℂ),
      ((pairMom w M : ℝ) : ℂ) ^ 2 * (1 - (c : ℂ) ^ 2))) (by fun_prop)
  have h : pairAverage N w M = (2 * (pairMom w M : ℂ) / w) * ((1 / 2) * ∫ c in (-1 : ℝ)..1,
    pairIntegrand N w M (pairMom w M) c) := rfl
  have hM1 : (1 + M : ℂ) ≠ 0 := by
    have : (1 + M : ℝ) ≠ 0 := by positivity
    exact_mod_cast this
  have hk : 2 * pairMom w M / (1 + M) ≠ 0 := by positivity
  rw [h, integral_even_part hco]
  simp only [he]
  rw [intervalIntegral.integral_ofReal, integral_kernel hk]
  have hr0 : (pairMom w M : ℂ) ≠ 0 := by exact_mod_cast hr.ne'
  push_cast
  generalize (↑(Real.arctan (2 * pairMom w M / (1 + M))) : ℂ) = A
  generalize (pairMom w M : ℂ) = r at *
  by_cases hw : (w : ℂ) = 0
  · simp [hw]
  field_simp
  ring

end QOU.StandardModel.LambRealStateCut
