import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.Order.Archimedean.Basic

/-!
# A bounded slot functional is never extensive under connected sum

Slot form of a mass: `M(L) = Σ_k w_k (f (y_k L) - f 1)`, where each chart `y_k` is multiplicative
under connected sum and sends the unknot to `1`. Requiring `M(L₁ # L₂) = M(L₁) + M(L₂)` for every
connected sum asks, colour by colour, that `f (x * y) = f x + f y - f 1` on the set `S` of values
the chart takes (`S` contains `1` and is closed under multiplication, since `L # L # ⋯ # L`
realises products).

* `pow_sub_eq_of_mul`: on such a set, `f (y ^ n) - f 1 = n * (f y - f 1)`.
* `eq_of_bounded_of_pow`: if `f (y ^ n) - f 1` stays bounded, then `f y = f 1`.
* `const_of_bounded_of_extensive`: a slot functional bounded on `S` and extensive on `S` is
  constant on `S`. So any slot form with a bounded slot functional, for example the colour–fidelity
  tower, whose slot functional `-Li₂^q(-x)` is bounded on `(0, 1]`, cannot be extensive on every
  connected sum unless every chart value is the vacuum value.
* `log_extensive`: the logarithm is extensive on the positive reals; it is unbounded there.

No `sorry`.
-/

namespace QOU.MassTheory.ExtensiveSlotFunctional

theorem pow_sub_eq_of_mul (f : ℝ → ℝ) (S : Set ℝ) (h1 : (1 : ℝ) ∈ S)
    (hmul : ∀ x ∈ S, ∀ y ∈ S, x * y ∈ S)
    (hext : ∀ x ∈ S, ∀ y ∈ S, f (x * y) = f x + f y - f 1)
    {y : ℝ} (hy : y ∈ S) :
    ∀ n : ℕ, y ^ n ∈ S ∧ f (y ^ n) - f 1 = n * (f y - f 1) := by
  intro n
  induction n with
  | zero => simp [h1]
  | succ n ih =>
    obtain ⟨hmem, heq⟩ := ih
    refine ⟨?_, ?_⟩
    · rw [pow_succ]; exact hmul _ hmem _ hy
    · rw [pow_succ, hext _ hmem _ hy]
      push_cast
      linarith

theorem eq_of_bounded_of_pow (f : ℝ → ℝ) (y B : ℝ)
    (hbound : ∀ n : ℕ, |f (y ^ n) - f 1| ≤ B)
    (hpow : ∀ n : ℕ, f (y ^ n) - f 1 = n * (f y - f 1)) :
    f y = f 1 := by
  by_contra h
  have hd : 0 < |f y - f 1| := abs_pos.mpr (sub_ne_zero.mpr h)
  obtain ⟨n, hn⟩ := exists_nat_gt (B / |f y - f 1|)
  have hb := hbound n
  rw [hpow n, abs_mul, Nat.abs_cast] at hb
  have hlt : B < (n : ℝ) * |f y - f 1| := by
    rwa [div_lt_iff₀ hd] at hn
  linarith

theorem const_of_bounded_of_extensive (f : ℝ → ℝ) (S : Set ℝ) (B : ℝ) (h1 : (1 : ℝ) ∈ S)
    (hmul : ∀ x ∈ S, ∀ y ∈ S, x * y ∈ S)
    (hext : ∀ x ∈ S, ∀ y ∈ S, f (x * y) = f x + f y - f 1)
    (hbound : ∀ x ∈ S, |f x - f 1| ≤ B) :
    ∀ y ∈ S, f y = f 1 := by
  intro y hy
  have hp := pow_sub_eq_of_mul f S h1 hmul hext hy
  exact eq_of_bounded_of_pow f y B (fun n => hbound _ (hp n).1) (fun n => (hp n).2)

theorem log_extensive {x y : ℝ} (hx : 0 < x) (hy : 0 < y) :
    Real.log (x * y) = Real.log x + Real.log y - Real.log 1 := by
  rw [Real.log_mul hx.ne' hy.ne', Real.log_one, sub_zero]

end QOU.MassTheory.ExtensiveSlotFunctional
