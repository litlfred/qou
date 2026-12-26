import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.RingTheory.Adjoin.Basic
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Linarith

/-!
# The logarithm of a product of commuting elements, without division

`TruncLog.truncLog D M a` is `D * log (1 + a)` cut after degree `M`. When `D` is divisible by
`1, …, M` its coefficients are integers, so it makes sense in every ring.

* `TruncLog.truncLog_mul`: if `a` and `b` commute and all `a ^ i * b ^ j` with `i + j > M` vanish,
  the truncated logarithm of `(1 + a) (1 + b)` is the sum of those of `1 + a` and `1 + b`.
* `TruncLog.map_truncLog_mul`: the same after an additive map that kills those monomials. This is
  the form needed for coalgebras that are only locally conilpotent.

The proof is an identity in `ℤ[Y][X]`: the derivative in `X` of the defect has no term of total
degree below `M`, and the defect vanishes at `X = 0`.
-/

open Polynomial

namespace TruncLog

/-- `D · log(1 + a)`, cut after degree `M`: the sum of `(-1)^(k-1) (D / k) a^k` for
`1 ≤ k ≤ M`. It has integer coefficients; `D` is meant to be divisible by `1, …, M`. -/
def truncLog {R : Type*} [Ring R] (D M : ℕ) (a : R) : R :=
  ∑ k ∈ Finset.range M, ((-1) ^ k * ((D / (k + 1) : ℕ) : ℤ)) • a ^ (k + 1)

variable {R S : Type*} [Ring R] [Ring S]

theorem map_truncLog (f : R →+* S) (D M : ℕ) (a : R) :
    f (truncLog D M a) = truncLog D M (f a) := by
  simp [truncLog, map_sum]

/-- The defect of additivity, as a polynomial in `X` over `ℤ[Y]`. -/
noncomputable def defect (D M : ℕ) : ℤ[X][X] :=
  truncLog D M (X + C X + X * C X : ℤ[X][X]) - truncLog D M (X : ℤ[X][X]) -
    truncLog D M (C X : ℤ[X][X])

theorem derivative_truncLog {A : Type*} [CommRing A] {D M : ℕ}
    (hD : ∀ k, 1 ≤ k → k ≤ M → k ∣ D) (p : A[X]) :
    (1 + p) * derivative (truncLog D M p) = derivative p * (D : A[X]) * (1 - (-p) ^ M) := by
  have h1 : derivative (truncLog D M p) =
      derivative p * (D : A[X]) * ∑ k ∈ Finset.range M, (-p) ^ k := by
    rw [truncLog, derivative_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun k hk => ?_
    obtain ⟨c, hc⟩ := hD (k + 1) (by omega) (by have := Finset.mem_range.1 hk; omega)
    have : D / (k + 1) = c := by rw [hc]; exact Nat.mul_div_cancel_left _ (by omega)
    rw [this, hc, derivative_smul, derivative_pow, neg_pow p k, zsmul_eq_mul]
    push_cast
    simp only [map_add, map_natCast, map_one]
    ring
  rw [h1, ← mul_neg_geom_sum (-p) M]
  ring

theorem coeff_defect {D M : ℕ} (hD : ∀ k, 1 ≤ k → k ≤ M → k ∣ D) (i j : ℕ) (hij : i + j ≤ M) :
    ((defect D M).coeff i).coeff j = 0 := by
  -- the derivative of the defect only has terms of total degree at least `M`
  have hder : (1 + X) * derivative (defect D M) =
      (D : ℤ[X][X]) * ((-(X : ℤ[X][X])) ^ M - (-(X + C X + X * C X : ℤ[X][X])) ^ M) := by
    have e1 := derivative_truncLog (A := ℤ[X]) hD (X + C X + X * C X : ℤ[X][X])
    have e2 := derivative_truncLog (A := ℤ[X]) hD (X : ℤ[X][X])
    have e3 : derivative (truncLog D M (C X : ℤ[X][X])) = 0 := by
      rw [← map_truncLog (C : ℤ[X] →+* ℤ[X][X]), derivative_C]
    have e4 : derivative (X + C X + X * C X : ℤ[X][X]) = 1 + C X := by simp
    have hne : (1 + C X : ℤ[X][X]) ≠ 0 := by
      intro h
      have := congrArg (fun p : ℤ[X][X] => (p.coeff 0).coeff 0) h
      simp at this
    apply mul_left_cancel₀ hne
    rw [e4] at e1
    rw [derivative_X, one_mul] at e2
    rw [defect, derivative_sub, derivative_sub, e3]
    linear_combination e1 - (1 + C X) * e2
  have hhom : ∀ n i j, i + j < n → (((X + C X + X * C X : ℤ[X][X]) ^ n).coeff i).coeff j = 0 := by
    intro n
    induction n with
    | zero => intro i j h; omega
    | succ n ih =>
      intro i j h
      have e : (X + C X + X * C X : ℤ[X][X]) ^ (n + 1) =
          (X + C X + X * C X) ^ n * X + (X + C X + X * C X) ^ n * C X +
            (X + C X + X * C X) ^ n * X * C X := by ring
      rw [e, coeff_add, coeff_add, coeff_add, coeff_add, coeff_mul_C, coeff_mul_C]
      have t1 : ∀ i j, i + j < n + 1 → (((X + C X + X * C X : ℤ[X][X]) ^ n * X).coeff i).coeff j
          = 0 := by
        intro i j h
        cases i with
        | zero => simp
        | succ i => rw [coeff_mul_X]; exact ih _ _ (by omega)
      rw [t1 i j h, zero_add]
      cases j with
      | zero => simp
      | succ j =>
        rw [coeff_mul_X, coeff_mul_X, ih _ _ (by omega), t1 _ _ (by omega), add_zero]
  have hR : ∀ i j, i + j < M → (((1 + X) * derivative (defect D M)).coeff i).coeff j = 0 := by
    intro i j h
    have c : (D : ℤ[X][X]) = C (C (D : ℤ)) := by simp
    rw [hder, neg_pow (X : ℤ[X][X]), neg_pow (X + C X + X * C X : ℤ[X][X]), ← mul_sub, ← mul_assoc,
      c,
      show ((-1 : ℤ[X][X]) ^ M) = C (C ((-1) ^ M)) by simp, ← C_mul, ← C_mul, coeff_C_mul,
      coeff_C_mul, coeff_sub, coeff_sub, hhom _ _ _ h, coeff_X_pow, if_neg (by omega)]
    simp
  induction i with
  | zero =>
    rw [coeff_zero_eq_eval_zero, defect]
    have := map_truncLog (evalRingHom (0 : ℤ[X])) D M
    simp only [coe_evalRingHom] at this
    rw [eval_sub, eval_sub, this, this, this]
    simp [truncLog]
  | succ i ih =>
    have h := hR i j (by omega)
    have h0 : ((derivative (defect D M)).coeff i).coeff j = 0 := by
      have key : ∀ m, m ≤ i → ((derivative (defect D M)).coeff m).coeff j = 0 := by
        intro m
        induction m with
        | zero =>
          intro _
          have := hR 0 j (by omega)
          simpa [add_mul] using this
        | succ m ihm =>
          intro hm
          have := hR (m + 1) j (by omega)
          rw [add_mul, one_mul, coeff_add, coeff_X_mul, coeff_add, ihm (by omega), add_zero]
            at this
          exact this
      exact key i le_rfl
    rw [coeff_derivative] at h0
    have e : ((i : ℤ[X]) + 1) = C ((i : ℤ) + 1) := by simp
    rw [e, coeff_mul_C] at h0
    exact (mul_eq_zero.1 h0).resolve_right (by positivity)

/-- `D · log((1 + a)(1 + b)) = D · log(1 + a) + D · log(1 + b)` for commuting `a` and `b`, cut
after degree `M`, after applying any additive map `θ` that kills all monomials `a ^ i * b ^ j` of
degree above `M`. No division is needed. -/
theorem map_truncLog_mul {T : Type*} [AddCommGroup T] (θ : R →+ T) {D M : ℕ}
    (hD : ∀ k, 1 ≤ k → k ≤ M → k ∣ D) {a b : R} (hab : Commute a b)
    (h : ∀ i j, M < i + j → θ (a ^ i * b ^ j) = 0) :
    θ (truncLog D M (a + b + a * b)) = θ (truncLog D M a) + θ (truncLog D M b) := by
  let f : ℤ[X] →+* R := eval₂RingHom' (Int.castRingHom R) b fun n => (Int.cast_commute n b)
  have hf : ∀ p : ℤ[X], f p = p.sum fun j c => (c : R) * b ^ j := fun p => eval₂_eq_sum
  have hc : ∀ p : ℤ[X], Commute (f p) a := fun p => by
    rw [hf, Polynomial.sum]
    exact Commute.sum_left _ _ _ fun j _ =>
      (Int.cast_commute _ a).mul_left (hab.symm.pow_left j)
  let g : ℤ[X][X] →+* R := eval₂RingHom' f a hc
  have gX : g X = a := eval₂_X _ _
  have gC : g (C X) = b := (eval₂_C _ _).trans (eval₂_X _ _)
  have h0 : θ (g (defect D M)) = 0 := by
    change θ (eval₂ f a (defect D M)) = 0
    rw [eval₂_eq_sum, Polynomial.sum, map_sum]
    refine Finset.sum_eq_zero fun i _ => ?_
    rw [hf, Polynomial.sum, Finset.sum_mul, map_sum]
    refine Finset.sum_eq_zero fun j _ => ?_
    by_cases hij : i + j ≤ M
    · rw [coeff_defect hD i j hij]; simp
    · rw [mul_assoc, ← (hab.pow_pow i j).eq, ← zsmul_eq_mul, map_zsmul, h i j (by omega),
        smul_zero]
  have h1 : g (defect D M) = truncLog D M (a + b + a * b) - truncLog D M a - truncLog D M b := by
    rw [defect, map_sub, map_sub, map_truncLog, map_truncLog, map_truncLog, map_add, map_add,
      map_mul, gX, gC]
  rw [h1, sub_sub, map_sub, map_add, sub_eq_zero] at h0
  exact h0

/-- The case where the monomials of degree above `M` vanish themselves. -/
theorem truncLog_mul {D M : ℕ} (hD : ∀ k, 1 ≤ k → k ≤ M → k ∣ D) {a b : R} (hab : Commute a b)
    (h : ∀ i j, M < i + j → a ^ i * b ^ j = 0) :
    truncLog D M (a + b + a * b) = truncLog D M a + truncLog D M b :=
  map_truncLog_mul (AddMonoidHom.id R) hD hab h

end TruncLog
