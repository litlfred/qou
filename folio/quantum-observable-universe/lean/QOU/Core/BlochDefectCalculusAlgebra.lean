import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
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

/-! ### Term bounds for any sum-to-product `E`
The four bounds below are stated for an abstract `E : ℝ → ℝ`; the Transcendental module applies
them to `Real.exp` (its one archimedean input: `Real.exp_add`, `Real.exp_pos`, `Real.exp_le_exp`)
instead of restating them as `exp` statements. -/

/-- `E(−y) ≤ 1` and `0 < E(−y)` give `0 < E(−(n+1)y) ≤ 1`. -/
theorem mul_succ_mem_Ioc (E : ℝ → ℝ) (hE : ∀ a b, E (a + b) = E a * E b) (n : ℕ) (y : ℝ)
    (h0 : 0 < E (-y)) (h1 : E (-y) ≤ 1) :
    0 < E (-(((n : ℝ) + 1) * y)) ∧ E (-(((n : ℝ) + 1) * y)) ≤ 1 := by
  rw [multiplicative_succ_mul E hE n y]
  exact ⟨pow_pos h0 _, pow_le_one₀ h0.le h1⟩

/-- `|(1 − e)/(n+1)³| ≤ 1/(n+1)³` for `0 < e ≤ 1`. -/
theorem abs_one_sub_div_le (n : ℕ) {e : ℝ} (h0 : 0 < e) (h1 : e ≤ 1) :
    |(1 - e) / ((n : ℝ) + 1) ^ 3| ≤ 1 / ((n : ℝ) + 1) ^ 3 := by
  have hc := succ_pos' n
  rw [abs_div, abs_of_pos (by positivity : (0:ℝ) < ((n:ℝ)+1)^3)]
  apply div_le_div_of_nonneg_right _ (by positivity)
  rw [abs_le]; constructor <;> linarith

/-- `|e/(n+1)²| ≤ 1/(n+1)²` for `0 < e ≤ 1`. -/
theorem abs_div_sq_le (n : ℕ) {e : ℝ} (h0 : 0 < e) (h1 : e ≤ 1) :
    |e / ((n : ℝ) + 1) ^ 2| ≤ 1 / ((n : ℝ) + 1) ^ 2 := by
  have hc := succ_pos' n
  rw [abs_div, abs_of_pos h0, abs_of_pos (by positivity : (0:ℝ) < ((n:ℝ)+1)^2)]
  exact div_le_div_of_nonneg_right h1 (by positivity)

/-- `|−(e/(n+1))| ≤ r^(n+1)` when `0 < e` and `e ≤ r^(n+1)`. -/
theorem abs_neg_div_le (n : ℕ) {e r : ℝ} (h0 : 0 < e) (h1 : e ≤ r ^ (n + 1)) :
    |-(e / ((n : ℝ) + 1))| ≤ r ^ (n + 1) := by
  have hc := succ_pos' n
  rw [abs_neg, abs_div, abs_of_pos h0, abs_of_pos hc]
  exact (div_le_self h0.le (by linarith)).trans h1

end QOU.Archimedean.BlochDefectCalculus
