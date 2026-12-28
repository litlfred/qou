import QOU.Core.QFaithfulObservableUniverseWitness
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# The electromagnetic coupling needs the calibration of `q`

The paper defines the coupling by the cleared relation `q · [9] · [10] · α = 1` and calibrates `q`
(`Cal_q`). Once `q` is given, the relation determines `α`. This file shows that the calibration
cannot be dropped: the definition of a quantum observable universe alone, with `q` not calibrated,
has models with different values of `q · [9] · [10]`. Nothing here is a statement about the
calibrated paper. The scalar that the definition attaches to the fundamental object is its twist
scalar `s`, and `q` is a power of `s`.

* `exists_model_twistScalar`: over a commutative Noetherian ring, every generic unit `s` with
  `s - s⁻¹` and `6` units is the twist scalar of some model of the axioms.
* `eq_const_of_forall_model`: so a function of the twist scalar that takes one value on all models
  is constant on all generic units. The axioms fix no non-constant function of it.
* `inverseCoupling_ge`: over a linearly ordered commutative ring, `q · [9] · [10] ≥ 90 q` for `q ≥ 0`.
* `exists_model_inverseCoupling_gt`: over a linearly ordered commutative ring with units above every
  bound, some model has an inverse coupling above any given bound. `ℚ` is such a ring.
* `not_exists_coupling`: hence no `α` satisfies the defining relation in every model.

The convention `q = s ^ k` is left open (`k ≥ 1`), so the results hold for both readings, `q = s`
and `q = s²`. No measured value appears.

LaTeX: supports `prop:em-coupling-projection`, `prop:quantum-observable-universe-exists`.
-/

namespace QOU.Observations.CouplingNotFixedByAxioms

universe w

/-- The `q`-integer `[n] = q^{n-1} + q^{n-3} + ⋯ + q^{1-n}`, with `p` the inverse of `q`. -/
def qInt {R : Type*} [CommRing R] (q p : R) (n : ℕ) : R :=
  ∑ i ∈ Finset.range n, q ^ (n - 1 - i) * p ^ i

/-- The inverse coupling `q · [9] · [10]` of `prop:em-coupling-projection`. -/
def inverseCoupling {R : Type*} [CommRing R] (q p : R) : R := q * qInt q p 9 * qInt q p 10

section ring

variable (R : Type w) [CommRing R] [IsNoetherianRing R]

/-- The units that the existence theorem accepts as deformation parameter. -/
structure Admissible (s p : R) : Prop where
  mul_inv : s * p = 1
  sub_unit : IsUnit (s - p)
  six_unit : IsUnit (6 : R)
  generic : ∀ k : ℕ, 2 ≤ k → s ^ k ≠ 1

variable {R}

/-- **Every admissible unit is the twist scalar of a model of the axioms.** -/
theorem exists_model_twistScalar {s p : R} (h : Admissible R s p) :
    ∃ Q : QOU.QuantumObservableUniverse.{w + 1, w, w} R,
      Q.twistScalar = s ∧ Q.twistScalarInv = p :=
  ⟨QOU.QFaithfulWitness.qFaithfulQOU R s p h.mul_inv h.sub_unit h.six_unit h.generic, rfl, rfl⟩

/-- **The axioms fix only constant functions of the twist scalar.** -/
theorem eq_const_of_forall_model {X : Type*} (f : R → R → X) (c : X)
    (hf : ∀ Q : QOU.QuantumObservableUniverse.{w + 1, w, w} R,
      f Q.twistScalar Q.twistScalarInv = c)
    {s p : R} (h : Admissible R s p) : f s p = c := by
  obtain ⟨Q, hs, hp⟩ := exists_model_twistScalar h
  simpa [hs, hp] using hf Q

end ring

section ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

theorem two_le_pow_add_pow {q p : R} (hp : 0 ≤ p) (hqp : q * p = 1) (j : ℕ) :
    2 ≤ q ^ j + p ^ j := by
  have h1 : q ^ j * p ^ j = 1 := by rw [← mul_pow, hqp, one_pow]
  have h2 : 0 ≤ p ^ j * (q ^ j - 1) ^ 2 := mul_nonneg (pow_nonneg hp j) (sq_nonneg _)
  have h3 : p ^ j * (q ^ j - 1) ^ 2 = q ^ j + p ^ j - 2 := by
    linear_combination (q ^ j - 2) * h1
  linarith

theorem qInt_nine {q p : R} (hqp : q * p = 1) :
    qInt q p 9 = (q ^ 8 + p ^ 8) + (q ^ 6 + p ^ 6) + (q ^ 4 + p ^ 4) + (q ^ 2 + p ^ 2) + 1 := by
  have e (a b : ℕ) : q ^ (a + b) * p ^ b = q ^ a := by
    rw [pow_add, mul_assoc, ← mul_pow, hqp, one_pow, mul_one]
  have e' (a b : ℕ) : q ^ b * p ^ (a + b) = p ^ a := by
    rw [pow_add, mul_left_comm, ← mul_pow, hqp, one_pow, mul_one]
  simp only [qInt, Finset.sum_range_succ, Finset.sum_range_zero]
  have := e 6 1; have := e 4 2; have := e 2 3; have := e 0 4
  have := e' 2 3; have := e' 4 2; have := e' 6 1
  norm_num at *
  linarith

theorem qInt_ten {q p : R} (hqp : q * p = 1) :
    qInt q p 10 = (q ^ 9 + p ^ 9) + (q ^ 7 + p ^ 7) + (q ^ 5 + p ^ 5) + (q ^ 3 + p ^ 3)
      + (q ^ 1 + p ^ 1) := by
  have e (a b : ℕ) : q ^ (a + b) * p ^ b = q ^ a := by
    rw [pow_add, mul_assoc, ← mul_pow, hqp, one_pow, mul_one]
  have e' (a b : ℕ) : q ^ b * p ^ (a + b) = p ^ a := by
    rw [pow_add, mul_left_comm, ← mul_pow, hqp, one_pow, mul_one]
  simp only [qInt, Finset.sum_range_succ, Finset.sum_range_zero]
  have := e 7 1; have := e 5 2; have := e 3 3; have := e 1 4
  have := e' 1 4; have := e' 3 3; have := e' 5 2; have := e' 7 1
  norm_num at *
  linarith

/-- **The inverse coupling is at least `90 q`,** with `90 = 9 · 10` its value at `q = 1`. -/
theorem inverseCoupling_ge {q p : R} (hq : 0 ≤ q) (hp : 0 ≤ p) (hqp : q * p = 1) :
    90 * q ≤ inverseCoupling q p := by
  have t := two_le_pow_add_pow hp hqp
  have h9 : 9 ≤ qInt q p 9 := by
    rw [qInt_nine hqp]; linarith [t 8, t 6, t 4, t 2]
  have h10 : 10 ≤ qInt q p 10 := by
    rw [qInt_ten hqp]; linarith [t 9, t 7, t 5, t 3, t 1]
  have h90 : 90 ≤ qInt q p 9 * qInt q p 10 := by nlinarith
  calc 90 * q ≤ (qInt q p 9 * qInt q p 10) * q := mul_le_mul_of_nonneg_right h90 hq
    _ = inverseCoupling q p := by rw [inverseCoupling]; ring

/-- A unit `s > 1` is generic. -/
theorem admissible_of_one_lt {s p : R} (hs : 1 < s) (hsp : s * p = 1)
    (hsub : IsUnit (s - p)) (h6 : IsUnit (6 : R)) : Admissible R s p :=
  ⟨hsp, hsub, h6, fun _ hk => (one_lt_pow₀ hs (by omega)).ne'⟩

end ordered

section cofinal

variable {R : Type w} [CommRing R] [IsNoetherianRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Above every bound there is a unit `s` with `s - s⁻¹` a unit. Every linearly ordered field has
this property, see `unitsCofinal_rat` for `ℚ`. -/
def UnitsCofinal (R : Type*) [CommRing R] [LinearOrder R] : Prop :=
  ∀ c : R, ∃ s p : R, c < s ∧ s * p = 1 ∧ IsUnit (s - p)

/-- **Models of the axioms have inverse couplings above any bound.** -/
theorem exists_model_inverseCoupling_gt (h6 : IsUnit (6 : R)) (hR : UnitsCofinal R)
    (k : ℕ) (hk : k ≠ 0) (c : R) :
    ∃ Q : QOU.QuantumObservableUniverse.{w + 1, w, w} R, 1 < Q.twistScalar ∧
      c < inverseCoupling (Q.twistScalar ^ k) (Q.twistScalarInv ^ k) := by
  obtain ⟨s, p, hcs, hsp, hsub⟩ := hR (|c| + 1)
  have hs : (1 : R) < s := by linarith [abs_nonneg c]
  have h0 : (0 : R) < s := one_pos.trans hs
  have hp : (0 : R) ≤ p := (pos_of_mul_pos_right (hsp ▸ one_pos) h0.le).le
  obtain ⟨Q, h1, h2⟩ := exists_model_twistScalar (admissible_of_one_lt hs hsp hsub h6)
  refine ⟨Q, h1 ▸ hs, ?_⟩
  rw [h1, h2]
  have hge := inverseCoupling_ge (pow_nonneg h0.le k) (pow_nonneg hp k)
    (by rw [← mul_pow, hsp, one_pow])
  have := le_self_pow₀ hs.le hk
  linarith [le_abs_self c, abs_nonneg c]

/-- **No value of the coupling satisfies its defining relation in every model of the axioms.** -/
theorem not_exists_coupling (h6 : IsUnit (6 : R)) (hR : UnitsCofinal R) (k : ℕ) (hk : k ≠ 0) :
    ¬ ∃ α : R, ∀ Q : QOU.QuantumObservableUniverse.{w + 1, w, w} R,
      inverseCoupling (Q.twistScalar ^ k) (Q.twistScalarInv ^ k) * α = 1 := by
  rintro ⟨α, h⟩
  obtain ⟨Q₁, -, -⟩ := exists_model_inverseCoupling_gt h6 hR k hk 0
  obtain ⟨Q₂, -, h₂⟩ := exists_model_inverseCoupling_gt h6 hR k hk
    (inverseCoupling (Q₁.twistScalar ^ k) (Q₁.twistScalarInv ^ k))
  refine h₂.ne ?_
  linear_combination
    inverseCoupling (Q₂.twistScalar ^ k) (Q₂.twistScalarInv ^ k) * h Q₁
      - inverseCoupling (Q₁.twistScalar ^ k) (Q₁.twistScalarInv ^ k) * h Q₂

theorem unitsCofinal_rat : UnitsCofinal ℚ := fun c => by
  have hs : (1 : ℚ) < |c| + 2 := by linarith [abs_nonneg c]
  have h0 : (0 : ℚ) < |c| + 2 := one_pos.trans hs
  exact ⟨|c| + 2, (|c| + 2)⁻¹, by linarith [le_abs_self c], mul_inv_cancel₀ h0.ne',
    IsUnit.mk0 _ (sub_pos.2 ((inv_lt_one_of_one_lt₀ hs).trans hs)).ne'⟩

end cofinal

end QOU.Observations.CouplingNotFixedByAxioms
