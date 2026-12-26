import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-!
# The bound for iterated integrals

`norm_iterated_le`: if `f_{n+1}(t) = ∫₀ᵗ Y f_n`, `‖Y‖ ≤ M` and `‖f₀‖ ≤ C` on `[0, 1]`, then `‖f_n(t)‖ ≤ C (M t)ⁿ / n!`.

Archimedean step: T3 `norm_iterated_le`
-/

set_option autoImplicit false

open Set MeasureTheory

namespace KZHolonomy

theorem norm_iterated_le {A : Type*} [NormedRing A] [NormedAlgebra ℝ A] {Y : ℝ → A} {f : ℕ → ℝ → A} {M C : ℝ} (hM : 0 ≤ M)
    (hY : ∀ t ∈ Icc (0 : ℝ) 1, ‖Y t‖ ≤ M) (h0 : ∀ t ∈ Icc (0 : ℝ) 1, ‖f 0 t‖ ≤ C)
    (hs : ∀ n, ∀ t ∈ Icc (0 : ℝ) 1, f (n + 1) t = ∫ s in (0 : ℝ)..t, Y s * f n s) (n : ℕ) :
    ∀ t ∈ Icc (0 : ℝ) 1, ‖f n t‖ ≤ C * M ^ n / n.factorial * t ^ n := by
  induction n with
  | zero => intro t ht; simpa using h0 t ht
  | succ n ih =>
    intro t ht
    rw [hs n t ht]
    have hint : ∫ s in (0 : ℝ)..t, M * (C * M ^ n / n.factorial * s ^ n) = C * M ^ (n + 1) / (n + 1).factorial * t ^ (n + 1) := by
      rw [intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul, integral_pow, Nat.factorial_succ]
      push_cast
      field_simp
      ring
    rw [← hint]
    refine intervalIntegral.norm_integral_le_of_norm_le ht.1 (Filter.Eventually.of_forall fun s hs => ?_) (Continuous.intervalIntegrable (by fun_prop) _ _)
    have hs' : s ∈ Icc (0 : ℝ) 1 := ⟨hs.1.le, hs.2.trans ht.2⟩
    exact (norm_mul_le _ _).trans (mul_le_mul (hY s hs') (ih s hs') (norm_nonneg _) hM)

end KZHolonomy
