import Mathlib.Algebra.Polynomial.Taylor
import Mathlib.FieldTheory.Finite.Basic
import Mathlib.Tactic

/-!
# Stepanov's method: vanishing to high order on a level set

`shift p` is `p(X + Y)` in `F[X][Y]`. For a point `x` with `g(x) ^ c = 1` in a finite field
with `q` elements, the Taylor expansion of
`R = ∑ t, (∑ j, r t j * X ^ (j * q)) * g ^ (t * c)` at `x`, up to order `L ≤ q`, is the value
at `x` of polynomials `taylorCoeff g c L r ℓ` that do not depend on `x`. When all of them
vanish, `(X - x) ^ L` divides `R` (`pow_dvd_auxPoly`).
-/

set_option autoImplicit false

open Polynomial

namespace Polynomial.Stepanov

variable {F : Type*} [Field F]

/-- `p(X + Y)` in `F[X][Y]`: the inner variable is `X`, the outer one `Y`. -/
noncomputable def shift : F[X] →+* F[X][X] := (compRingHom (C X + X)).comp (mapRingHom C)

theorem shift_apply (p : F[X]) : shift p = (p.map C).comp (C X + X) := rfl

/-- The truncated binomial expansion of `g(X + Y) ^ n`, cleared of the denominators `g(X) ^ k`. -/
noncomputable def trunc (g : F[X]) (L n : ℕ) : F[X][X] :=
  ∑ k ∈ Finset.range L, C (C (n.choose k : F) * g ^ (L - 1 - k)) * (shift g - C g) ^ k

theorem map_shift (p : F[X]) (x : F) : (shift p).map (evalRingHom x) = taylor x p := by
  rw [shift_apply, map_comp, Polynomial.map_map, taylor_apply]
  have : (evalRingHom x).comp C = RingHom.id F := by ext; simp
  rw [this, map_id]
  simp [add_comm]

theorem map_trunc (g : F[X]) (L n : ℕ) (x : F) : (trunc g L n).map (evalRingHom x)
    = ∑ k ∈ Finset.range L, C ((n.choose k : F) * g.eval x ^ (L - 1 - k))
      * (taylor x g - C (g.eval x)) ^ k := by
  simp [trunc, Polynomial.map_sum, map_shift]

/-- The truncated binomial theorem, with the denominators cleared. -/
theorem trunc_binomial {a : F} {V : F[X]} (hV : X ∣ V) (L n : ℕ) :
    X ^ L ∣ C (a ^ (L - 1)) * (C a + V) ^ n
      - C (a ^ n) * ∑ k ∈ Finset.range L, C ((n.choose k : F) * a ^ (L - 1 - k)) * V ^ k := by
  rw [add_comm, add_pow]
  have e1 : ∑ k ∈ Finset.range (n + 1), V ^ k * C a ^ (n - k) * (n.choose k : F[X])
      = ∑ k ∈ Finset.range (n + 1 + L), V ^ k * C a ^ (n - k) * (n.choose k : F[X]) := by
    refine Finset.sum_subset (Finset.range_subset_range.2 (by omega)) fun k hk hk' => ?_
    rw [Finset.mem_range, not_lt] at hk'
    rw [Nat.choose_eq_zero_of_lt (n := n) (k := k) (by omega), Nat.cast_zero, mul_zero]
  have e2 : ∑ k ∈ Finset.range L, C ((n.choose k : F) * a ^ (L - 1 - k)) * V ^ k
      = ∑ k ∈ Finset.range (n + 1 + L),
          if k < L then C ((n.choose k : F) * a ^ (L - 1 - k)) * V ^ k else 0 := by
    rw [Finset.sum_ite, Finset.sum_const_zero, add_zero]
    congr 1
    ext k; simp only [Finset.mem_range, Finset.mem_filter]; omega
  rw [e1, e2, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_sub_distrib]
  refine Finset.dvd_sum fun k hk => ?_
  split_ifs with hkL
  · rcases le_or_gt k n with hkn | hkn
    · have : C (a ^ (L - 1)) * (V ^ k * C a ^ (n - k) * (n.choose k : F[X]))
          - C (a ^ n) * (C ((n.choose k : F) * a ^ (L - 1 - k)) * V ^ k) = 0 := by
        have hp : C a ^ (L - 1) * C a ^ (n - k) = C a ^ n * C a ^ (L - 1 - k) := by
          rw [← pow_add, ← pow_add]; congr 1; omega
        simp only [map_mul, map_natCast, C_pow]
        linear_combination (V ^ k * (n.choose k : F[X])) * hp
      rw [this]; exact dvd_zero _
    · rw [Nat.choose_eq_zero_of_lt hkn]; simp
  · rw [mul_zero, sub_zero]
    refine Dvd.dvd.mul_left (Dvd.dvd.mul_right (Dvd.dvd.mul_right ?_ _) _) _
    exact (pow_dvd_pow_of_dvd hV L).trans (pow_dvd_pow V (not_lt.1 hkL))

variable {d J : ℕ}

/-- Stepanov's auxiliary polynomial. -/
noncomputable def auxPoly (g : F[X]) (c q : ℕ) (r : Fin d → Fin J → F[X]) : F[X] :=
  ∑ t : Fin d, (∑ j : Fin J, r t j * X ^ ((j : ℕ) * q)) * g ^ ((t : ℕ) * c)

/-- The Taylor coefficients of `auxPoly` on the level set `g ^ c = 1`, as polynomials. -/
noncomputable def taylorCoeff (g : F[X]) (c L : ℕ) (r : Fin d → Fin J → F[X]) (ℓ : ℕ) :
    F[X] :=
  ∑ t : Fin d, ∑ j : Fin J,
    (shift (r t j) * trunc g L ((t : ℕ) * c)).coeff ℓ * X ^ (j : ℕ)

theorem X_pow_dvd_iff_X_sub_C_pow_dvd (x : F) (L : ℕ) (R : F[X]) :
    X ^ L ∣ taylor x R → (X - C x) ^ L ∣ R := by
  rintro ⟨S, hS⟩
  have h := congrArg (taylor (-x)) hS
  rw [taylor_taylor, neg_add_cancel, taylor_zero', taylor_mul, taylor_pow, taylor_X, map_neg,
    ← sub_eq_add_neg] at h
  exact ⟨_, h⟩

theorem pow_dvd_auxPoly [Fintype F] {g : F[X]} {c L : ℕ} (hL : L ≤ Fintype.card F)
    (r : Fin d → Fin J → F[X]) {x : F} (hx : g.eval x ^ c = 1) (hc : 0 < c)
    (h : ∀ ℓ < L, taylorCoeff g c L r ℓ = 0) :
    (X - C x) ^ L ∣ auxPoly g c (Fintype.card F) r := by
  set q := Fintype.card F
  set a := g.eval x with ha_def
  have ha : a ≠ 0 := by rintro h0; rw [h0, zero_pow hc.ne'] at hx; exact zero_ne_one hx
  set V : F[X] := taylor x g - C a with hVdef
  have hV : X ∣ V := by
    rw [X_dvd_iff, hVdef, coeff_sub, taylor_coeff_zero, coeff_C_zero, sub_self]
  have hfrob : (X + C x : F[X]) ^ q = X ^ q + C x := by
    rw [← FiniteField.expand_card]; simp [q]
  have hα : ∀ j : ℕ, X ^ L ∣ (X + C x) ^ (j * q) - C (x ^ j) := fun j => by
    rw [mul_comm, pow_mul, hfrob, C_pow]
    refine (pow_dvd_pow X hL).trans ?_
    have := sub_dvd_pow_sub_pow (X ^ q + C x) (C x) j
    rwa [add_sub_cancel_right] at this
  have hβ : ∀ t : ℕ, X ^ L ∣ C (a ^ (L - 1)) * taylor x g ^ (t * c)
      - (trunc g L (t * c)).map (evalRingHom x) := fun t => by
    have := trunc_binomial hV L (t * c) (a := a)
    have hac : a ^ (t * c) = 1 := by rw [mul_comm, pow_mul, hx, one_pow]
    rw [add_sub_cancel, hac, C_1, one_mul] at this
    rw [map_trunc]
    exact this
  set W : F[X] := ∑ t : Fin d, ∑ j : Fin J,
    C (x ^ (j : ℕ)) * (shift (r t j) * trunc g L ((t : ℕ) * c)).map (evalRingHom x)
  have hW : X ^ L ∣ W := by
    rw [X_pow_dvd_iff]
    intro ℓ hℓ
    have := congrArg (eval x) (h ℓ hℓ)
    simp only [taylorCoeff, eval_finset_sum, eval_mul, eval_pow, eval_X, eval_zero] at this
    simp only [W, finset_sum_coeff, coeff_C_mul, coeff_map, coe_evalRingHom]
    rw [← this]
    refine Finset.sum_congr rfl fun t _ => Finset.sum_congr rfl fun j _ => mul_comm _ _
  have key : X ^ L ∣ C (a ^ (L - 1)) * taylor x (auxPoly g c q r) - W := by
    simp only [auxPoly, map_sum, taylor_mul, taylor_pow, taylor_X, Finset.sum_mul, Finset.mul_sum,
      W, ← Finset.sum_sub_distrib]
    refine Finset.dvd_sum fun t _ => Finset.dvd_sum fun j _ => ?_
    rw [Polynomial.map_mul, map_shift]
    have e : C (a ^ (L - 1)) * (taylor x (r t j) * (X + C x) ^ ((j : ℕ) * q)
        * taylor x g ^ ((t : ℕ) * c)) - C (x ^ (j : ℕ)) * (taylor x (r t j)
          * (trunc g L ((t : ℕ) * c)).map (evalRingHom x))
        = taylor x (r t j) * ((X + C x) ^ ((j : ℕ) * q)
          * (C (a ^ (L - 1)) * taylor x g ^ ((t : ℕ) * c)
            - (trunc g L ((t : ℕ) * c)).map (evalRingHom x))
          + ((X + C x) ^ ((j : ℕ) * q) - C (x ^ (j : ℕ)))
            * (trunc g L ((t : ℕ) * c)).map (evalRingHom x)) := by ring
    rw [e]
    exact Dvd.dvd.mul_left (dvd_add (Dvd.dvd.mul_left (hβ t) _)
      (Dvd.dvd.mul_right (hα j) _)) _
  have h2 : X ^ L ∣ C (a ^ (L - 1)) * taylor x (auxPoly g c q r) := by
    have := dvd_add key hW
    rwa [sub_add_cancel] at this
  apply X_pow_dvd_iff_X_sub_C_pow_dvd x L
  exact (IsUnit.dvd_mul_left (isUnit_C.2 (pow_ne_zero _ ha).isUnit)).1 h2

end Polynomial.Stepanov
