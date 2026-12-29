import Mathlib.Algebra.Order.Ring.Pow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# The prefactor of the deep tail on four strands

On four strands the only deep block is the one-row partition, whose Molien weight `w` satisfies
`w * ((1 + q²) (1 + q² + q⁴) (1 + q² + q⁴ + q⁶)) = 1`. If the logarithm of the deep trace is
`α * (w * ℓ)` for one argument with regular logarithm `ℓ`, then `α * w = 1`, so `α ≥ 24` for
`q ≥ 1`. If the tail is itself the sum `s` of the strata, then `α = 1`. Neither value is `8 G` for
a number `G` with `1 < 8 G` and `G < 3`, such as Catalan's constant.

## References
- [leitner2026] information-theory/gravity-spectral-prefactor
-/

set_option autoImplicit false

namespace QOU.MassTheory.TailPrefactor

/-- **The tail prefactor is not `8 G`.** -/
-- Ref: [leitner2026] information-theory/gravity-spectral-prefactor
theorem tail_prefactor_ne {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q w G : R} (hq : 1 ≤ q)
    (hw : w * ((1 + q ^ 2) * (1 + q ^ 2 + q ^ 4) * (1 + q ^ 2 + q ^ 4 + q ^ 6)) = 1)
    (hG : 1 < 8 * G) (hG' : G < 3) :
    (∀ α ℓ : R, ℓ ≠ 0 → ℓ = α * (w * ℓ) → 24 ≤ α ∧ α ≠ 8 * G) ∧
      ∀ α s : R, s ≠ 0 → s = α * s → α = 1 ∧ α ≠ 8 * G := by
  constructor
  · intro α ℓ hℓ h
    have h1 : α * w = 1 := mul_right_cancel₀ hℓ (by rw [mul_assoc, ← h, one_mul])
    have h2 : α = (1 + q ^ 2) * (1 + q ^ 2 + q ^ 4) * (1 + q ^ 2 + q ^ 4 + q ^ 6) := by
      calc α = α * (w * ((1 + q ^ 2) * (1 + q ^ 2 + q ^ 4) * (1 + q ^ 2 + q ^ 4 + q ^ 6))) := by
            rw [hw, mul_one]
        _ = _ := by rw [← mul_assoc, h1, one_mul]
    have p : ∀ k : ℕ, 1 ≤ q ^ k := fun k => one_le_pow₀ hq
    have a : 2 ≤ 1 + q ^ 2 := by linarith [p 2]
    have b : 3 ≤ 1 + q ^ 2 + q ^ 4 := by linarith [p 2, p 4]
    have c : 4 ≤ 1 + q ^ 2 + q ^ 4 + q ^ 6 := by linarith [p 2, p 4, p 6]
    have ab : 2 * 3 ≤ (1 + q ^ 2) * (1 + q ^ 2 + q ^ 4) :=
      mul_le_mul a b (by norm_num) (by linarith)
    have abc := mul_le_mul ab c (by norm_num) (by linarith)
    have h3 : 24 ≤ α := by rw [h2]; linarith
    exact ⟨h3, fun h4 => by linarith⟩
  · intro α s hs h
    have h1 : α = 1 := mul_right_cancel₀ hs (by rw [← h, one_mul])
    exact ⟨h1, fun h2 => by linarith⟩

end QOU.MassTheory.TailPrefactor
