import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Data.Real.Basic

set_option autoImplicit false

/-!
# The algebraic part of `BlochDefectCalculus`

**Algebraic part, moved out of `QOU.Transcendental.MassTheory.BlochDefectCalculus`**
(archimedean rewrite, owner ruling 2026-12-06, issue #12311). `succ_pos'` is a positivity fact
about the successor cast; `multiplicative_succ_mul` is the law `E(−(n+1)y) = E(−y)^(n+1)` for any
function `E` that turns sums into products. The module applies it to `Real.exp` (its one
archimedean input, `Real.exp_add`) instead of restating it as an `exp` statement.
-/

namespace QOU.Archimedean.BlochDefectCalculus

theorem succ_pos' (n : ℕ) : (0 : ℝ) < (n : ℝ) + 1 := by positivity

/-- A function turning sums into products satisfies `E(−(n+1)y) = E(−y)^(n+1)`. -/
theorem multiplicative_succ_mul (E : ℝ → ℝ) (hE : ∀ a b, E (a + b) = E a * E b) (n : ℕ)
    (y : ℝ) : E (-(((n : ℝ) + 1) * y)) = E (-y) ^ (n + 1) := by
  induction n with
  | zero => simp
  | succ k ih =>
    have : -((((k + 1 : ℕ) : ℝ) + 1) * y) = -(((k : ℝ) + 1) * y) + -y := by push_cast; ring
    rw [this, hE, ih]; ring
end QOU.Archimedean.BlochDefectCalculus
