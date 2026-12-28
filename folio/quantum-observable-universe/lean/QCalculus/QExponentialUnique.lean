import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.RingTheory.PowerSeries.Substitution
import Mathlib.Algebra.Ring.Regular
import Mathlib.Algebra.Order.Ring.GeomSum
import Mathlib.Tactic.LinearCombination

/-!
# Uniqueness of the `q`-exponential

An element `e` with `D e = e` and `ε(e) = 1` is unique as soon as `D x = x`, `ε(x) = 0` forces `x = 0`.
For formal power series over a commutative ring, with the Jackson derivative
`D(∑ aₙ xⁿ) = ∑ [n + 1] aₙ₊₁ xⁿ` and `ε` the constant term, this holds when no `[n]`, `n ≥ 1`, is a zero
divisor.  When every `[n]` is a unit, the `q`-exponential `∑ xⁿ/[n]!` exists and is the only solution.
-/

set_option autoImplicit false

namespace QOU.QCalculus.QExponentialUnique

open PowerSeries Finset
open scoped nonZeroDivisors

variable {R : Type*} [CommRing R]

/-- `[n] = 1 + q + ⋯ + q^{n-1}`. -/
def qnum (q : R) (n : ℕ) : R := ∑ i ∈ range n, q ^ i

/-- The Jackson derivative of formal power series. -/
noncomputable def jackson (q : R) : R⟦X⟧ →+ R⟦X⟧ where
  toFun f := PowerSeries.mk fun n => qnum q (n + 1) * coeff n.succ f
  map_zero' := by ext n; simp
  map_add' f g := by ext n; simp [mul_add]

theorem coeff_jackson (q : R) (f : R⟦X⟧) (n : ℕ) :
    coeff n (jackson q f) = qnum q (n + 1) * coeff (n + 1) f := by
  simp [jackson]

/-- `(q - 1) x · D f = f(q x) - f(x)`. -/
theorem jackson_difference (q : R) (f : R⟦X⟧) :
    C (q - 1) * (X * jackson q f) = rescale q f - f := by
  ext n
  rw [coeff_C_mul, map_sub, coeff_rescale]
  cases n with
  | zero => simp
  | succ n =>
    rw [coeff_succ_X_mul, coeff_jackson]
    have h : (q - 1) * qnum q (n + 1) = q ^ (n + 1) - 1 := mul_geom_sum q (n + 1)
    linear_combination coeff (n + 1) f * h

/-- Rigidity of the flow equation. -/
theorem jackson_rigid {q : R} (h : ∀ n, qnum q (n + 1) ∈ R⁰) {f : R⟦X⟧} (hf : jackson q f = f)
    (h0 : constantCoeff f = 0) : f = 0 := by
  ext n
  rw [map_zero]
  induction n with
  | zero => simpa using h0
  | succ n ih =>
    have e := coeff_jackson q f n
    rw [hf, ih] at e
    exact (mul_left_mem_nonZeroDivisors_eq_zero_iff (h n)).1 e.symm

/-- **`prop:q-exponential-unique`**, every item. -/
theorem q_exponential_unique_every_item :
    (∀ {H K : Type*} [AddCommGroup H] [AddCommGroup K] (D : H →+ H) (ε : H →+ K) (c : K),
      (∀ x : H, D x = x → ε x = 0 → x = 0) →
      ∀ e₁ e₂ : H, D e₁ = e₁ → ε e₁ = c → D e₂ = e₂ → ε e₂ = c → e₁ = e₂) ∧
    ∀ {R : Type*} [CommRing R] (q : R),
      (∀ f : R⟦X⟧, C (q - 1) * (X * jackson q f) = rescale q f - f) ∧
      ((∀ n, qnum q (n + 1) ∈ R⁰) →
        (∀ f : R⟦X⟧, jackson q f = f → constantCoeff f = 0 → f = 0) ∧
        ∀ e₁ e₂ : R⟦X⟧, jackson q e₁ = e₁ → constantCoeff e₁ = 1 → jackson q e₂ = e₂ →
          constantCoeff e₂ = 1 → e₁ = e₂) ∧
      ((∀ n, IsUnit (qnum q (n + 1))) →
        ∃! e : R⟦X⟧, (jackson q e = e ∧ constantCoeff e = 1) ∧
          ∀ n, (∏ k ∈ range n, qnum q (k + 1)) * coeff n e = 1) := by
  have key : ∀ {H K : Type _} [AddCommGroup H] [AddCommGroup K] (D : H →+ H) (ε : H →+ K) (c : K),
      (∀ x : H, D x = x → ε x = 0 → x = 0) →
      ∀ e₁ e₂ : H, D e₁ = e₁ → ε e₁ = c → D e₂ = e₂ → ε e₂ = c → e₁ = e₂ := by
    intro H K _ _ D ε c h e₁ e₂ h1 h2 h3 h4
    exact sub_eq_zero.1 (h _ (by rw [map_sub, h1, h3]) (by rw [map_sub, h2, h4, sub_self]))
  refine ⟨key, fun q => ⟨jackson_difference q, fun h => ?_, fun h => ?_⟩⟩
  · have r := fun f : _⟦X⟧ => jackson_rigid h (f := f)
    refine ⟨r, fun e₁ e₂ h1 h2 h3 h4 => sub_eq_zero.1 (r _ (by rw [map_sub, h1, h3]) ?_)⟩
    rw [map_sub, h2, h4, sub_self]
  · have hu : ∀ n, IsUnit (∏ k ∈ range n, qnum q (k + 1)) := fun n =>
      Finset.prod_induction _ IsUnit (fun _ _ => IsUnit.mul) isUnit_one fun k _ => h k
    refine ⟨PowerSeries.mk fun n => Ring.inverse (∏ k ∈ range n, qnum q (k + 1)), ⟨⟨?_, ?_⟩, fun n => ?_⟩, ?_⟩
    · ext n
      rw [coeff_jackson, coeff_mk, coeff_mk]
      refine (hu n).mul_left_cancel ?_
      rw [Ring.mul_inverse_cancel _ (hu n), ← mul_assoc, ← prod_range_succ,
        Ring.mul_inverse_cancel _ (hu (n + 1))]
    · simp [← coeff_zero_eq_constantCoeff_apply]
    · rw [coeff_mk, Ring.mul_inverse_cancel _ (hu n)]
    · rintro f ⟨-, hf⟩
      ext n
      rw [coeff_mk]
      exact (hu n).mul_left_cancel (by rw [hf, Ring.mul_inverse_cancel _ (hu n)])

end QOU.QCalculus.QExponentialUnique
