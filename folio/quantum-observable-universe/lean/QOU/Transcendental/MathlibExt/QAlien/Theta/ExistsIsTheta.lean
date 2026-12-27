import QOU.Transcendental.MathlibExt.QDiffSummation.ExistsTheta
import QOU.Transcendental.MathlibExt.QDiffSummation.PoleBound


/-!
# The theta function as a function of the variable and the direction: `exists_isTheta`

A step of `Theta`.

Archimedean step: T1 exists_isTheta
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Filter Topology MathlibExt.QDiffSummation

/-- `Θ` is a theta function: `Θ(q z) = z Θ(z)`, with simple zeros on `-q^ℤ` and no other zeros. -/
structure IsTheta (q : ℂ) (Θ : ℂ → ℂ) : Prop where
  q_ne : q ≠ 0
  holo : DifferentiableOn ℂ Θ {0}ᶜ
  shift : ∀ z, z ≠ 0 → Θ (q * z) = z * Θ z
  ne : ∀ z, z ≠ 0 → (∀ n : ℤ, z ≠ -q ^ n) → Θ z ≠ 0
  zero : ∀ n : ℤ, Θ (-q ^ n) = 0 ∧ deriv Θ (-q ^ n) ≠ 0

theorem exists_isTheta {q : ℂ} (hq : 1 < ‖q‖) : ∃ Θ, IsTheta q Θ := by
  obtain ⟨Θ, h1, h2, h3, h4⟩ := exists_theta hq one_ne_zero
  simp only [div_one, neg_mul, one_mul] at h2 h3 h4
  exact ⟨Θ, norm_pos_iff.1 (one_pos.trans hq), h1, h2, h3, h4⟩

end MathlibExt.QAlien
