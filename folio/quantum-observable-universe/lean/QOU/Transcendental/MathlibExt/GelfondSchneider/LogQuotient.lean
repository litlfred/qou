import QOU.Transcendental.MathlibExt.GelfondSchneider.TranscendentalExp

/-!
# Quotients of logarithms of algebraic numbers

Archimedean step: T1 exists_rat_or_transcendental_div
-/

set_option autoImplicit false

namespace MathlibExt.GelfondSchneider

/-- A quotient of two logarithms of algebraic numbers is rational or transcendental. -/
theorem exists_rat_or_transcendental_div {L M : ℂ} (hL : L ≠ 0) (h1 : IsAlgebraic ℚ (Complex.exp L)) (h2 : IsAlgebraic ℚ (Complex.exp M)) :
    (∃ r : ℚ, M / L = r) ∨ Transcendental ℚ (M / L) := by
  by_contra h
  rw [not_or, not_exists] at h
  exact transcendental_exp hL h1 (not_not.1 h.2) h.1 (by rwa [div_mul_cancel₀ _ hL])

end MathlibExt.GelfondSchneider
