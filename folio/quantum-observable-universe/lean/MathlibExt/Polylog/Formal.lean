import Mathlib.RingTheory.PowerSeries.WellKnown
import Mathlib.RingTheory.MvPowerSeries.Substitution
import Mathlib.RingTheory.Derivation.Basic
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.Algebra.Polynomial.Reverse
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Tactic.LinearCombination

/-!
# Formal polylogarithms: the algebraic half

Mathlib has no polylogarithm. This file develops the part of the theory that is pure algebra:
formal power series, the Euler operator, the Eulerian numerator polynomials and their palindromy,
and the duplication and distribution relations. Nothing here uses `ℝ`, `ℂ`, limits or analytic
continuation.

## Main definitions

* `LiNeg R m : R⟦X⟧`, over any commutative ring `R`: the negative-index polylogarithm
  `Li_{−m}(X) = Σ_{n ≥ 1} n^m X^n`.
* `Li R s : R⟦X⟧`, over a commutative `ℚ`-algebra `R`: the polylogarithm
  `Li_s(X) = Σ_{n ≥ 1} X^n / n^s`, for `s : ℕ`.
* `euler R : Derivation R R⟦X⟧ R⟦X⟧`: the Euler operator `θ = X · d/dX`.
* `eulerian R m : R[X]`: the Eulerian numerator `A_m`, with `A_0 = 1` and
  `A_{m+1} = (1 + mX) A_m + X(1 − X) A_m'`; `negPolylogNum R m = X · A_m`.
* `negPolylogAt m z : R`: the value `z A_m(z) / (1 − z)^{m+1}` of `Li_{−m}` at a point `z` with
  `1 − z` a unit (via `Ring.inverse`).

## Main results

* `euler_Li_succ`: `θ Li_{s+1} = Li_s`; `euler_iterate_LiNeg_zero`: `θ^m Li_0 = Li_{−m}`;
  `one_sub_X_mul_LiNeg_zero`: `(1 − X) Li_0 = X`; `one_sub_X_mul_euler_Li_one`:
  `(1 − X) · θ Li_1 = X` and `one_sub_X_mul_mk_succ_coeff_Li_one`: `(1 − X) · d/dX Li_1 = 1`
  (with `d/dX` written on coefficients).
* `one_sub_X_pow_mul_LiNeg`: `(1 − X)^{m+1} Li_{−m} = X A_m(X)`, over any commutative ring.
* `reflect_negPolylogNum`, `reflect_eulerian`: palindromy of the Eulerian numerators, and
  `negPolylogAt_inverse`: `Li_{−m}(1/z) = (−1)^{m+1} Li_{−m}(z)` for `m ≥ 1` whenever `z` and
  `1 − z` are units.
* `two_pow_mul_Li_add_Li_neg`: duplication `2^s (Li_s(X) + Li_s(−X)) = 2 Li_s(X²)`.
* `natCast_pow_mul_sum_Li_rescale`: distribution `N^s Σ_{j<N} Li_s(ζ^j X) = N Li_s(X^N)` for a
  primitive `N`-th root of unity in a domain, and its negative-index twin
  `sum_LiNeg_rescale`: `Σ_{j<N} Li_{−m}(ζ^j X) = N^{m+1} Li_{−m}(X^N)`.

Substitution `X ↦ X^N` is `expand N`, which is by definition Mathlib's
`PowerSeries.subst (X ^ N)` (written through `MvPowerSeries.subst`), and `X ↦ aX` is
`PowerSeries.rescale a`. The Euler operator is built on coefficients rather than as
`X • PowerSeries.derivative`; both choices keep the imports to modules below
`PowerSeries.Derivative` / `PowerSeries.Substitution`, and either can be swapped for the Mathlib
name by a one-line `rfl`/`ext` lemma when upstreaming.

## Relation to earlier files

This file generalises, and is meant to absorb:

* `QOU.Infra.NegativePolylog` (`MathlibExt/NegativePolylogRational.lean`, PR 11417):
  `negPolylog K k` over a field of characteristic zero is `LiNeg K k` here;
  `eulerianNum K k` is `eulerian K k` (same recursion, now over any commutative ring);
  `negPolylog_succ` is `euler_LiNeg`; `negPolylog_rational` is `one_sub_X_pow_mul_LiNeg`
  (characteristic and field hypotheses dropped). The orthogonality `sum_geom_twist` is the
  special case `y = X` of `sum_pow_pow_of_isPrimitiveRoot` here. The `h`-adic tower and the
  Bernoulli constant term are not treated here.
* `QOU.Core.FiveTwoShapeDilogJet` (PR 11450): its `coeff_symm`, `reflect_eq`, `natDegree_le`,
  `eval_inv_mul_pow` and `negPolylogUnit_inv` are the images under `Int.castRingHom` of
  `coeff_negPolylogNum_symm`, `reflect_negPolylogNum`, `natDegree_negPolylogNum_le`,
  `eval_negPolylogNum_inv_mul_pow` and `negPolylogAt_inverse` here; its `negPolylogNum` over `ℤ`
  satisfies the same recursion as `negPolylogNum ℤ` here (`negPolylogNum_succ`), and
  `map_eulerian` transports from `ℤ` to any ring. The proof of the palindromy is theirs, adapted.

## References

* L. Lewin, *Polylogarithms and Associated Functions*, North-Holland, 1981, §7.1 (distribution).
* T. K. Petersen, *Eulerian Numbers*, Birkhäuser, 2015, Ch. 1 (Eulerian polynomials).
-/

namespace MathlibExt.Polylog.Formal

/-! ## The negative-index polylogarithm and the Euler operator -/

section NegIndex

open PowerSeries

variable (R : Type*) [CommRing R]

/-- The negative-index polylogarithm as a formal power series:
`Li_{−m}(X) = Σ_{n ≥ 1} n^m X^n` (the constant coefficient is `0`). -/
noncomputable def LiNeg (m : ℕ) : R⟦X⟧ :=
  mk fun n => if n = 0 then 0 else (n : R) ^ m

variable {R}

/-- The `n`-th coefficient of `Li_{−m}` is `n^m` for `n ≥ 1` and `0` for `n = 0`. -/
@[simp]
theorem coeff_LiNeg (m n : ℕ) : coeff n (LiNeg R m) = if n = 0 then 0 else (n : R) ^ m :=
  coeff_mk _ _

/-- The Euler operator `θ = X · d/dX` on `R⟦X⟧` as a linear map: it multiplies the `n`-th
coefficient by `n`. -/
noncomputable def eulerLinear : R⟦X⟧ →ₗ[R] R⟦X⟧ where
  toFun f := mk fun n => (n : R) * coeff n f
  map_add' f g := by ext n; simp [mul_add]
  map_smul' r f := by ext n; simp only [coeff_mk, map_smul, smul_eq_mul, RingHom.id_apply]; ring

/-- The Euler operator `θ = X · d/dX` on `R⟦X⟧`, a derivation. (With Mathlib's
`PowerSeries.derivative` it is `X • d⁄dX R`; it is defined here on coefficients so that this file
only needs `PowerSeries.Basic`.) -/
noncomputable def euler (R : Type*) [CommRing R] : Derivation R R⟦X⟧ R⟦X⟧ where
  toLinearMap := eulerLinear
  map_one_eq_zero' := by
    ext n
    simp only [eulerLinear, LinearMap.coe_mk, AddHom.coe_mk, coeff_mk, coeff_one, map_zero]
    split_ifs with h <;> simp [h]
  leibniz' f g := by
    ext n
    simp only [eulerLinear, LinearMap.coe_mk, AddHom.coe_mk, smul_eq_mul, map_add, coeff_mk]
    rw [mul_comm g, coeff_mul, coeff_mul, coeff_mul, Finset.mul_sum, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun p hp => ?_
    rw [Finset.mem_antidiagonal] at hp
    simp only [coeff_mk]
    rw [← hp]
    push_cast
    ring

/-- `θ` multiplies the `n`-th coefficient by `n`. -/
@[simp]
theorem coeff_euler (f : R⟦X⟧) (n : ℕ) : coeff n (euler R f) = n * coeff n f := by
  show coeff n (mk fun n => (n : R) * coeff n f) = _
  exact coeff_mk _ _

/-- `θ X = X`. -/
@[simp]
theorem euler_X : euler R (X : R⟦X⟧) = X := by
  ext n
  simp only [coeff_euler, coeff_X]
  split_ifs with h <;> simp [h]

/-- On a polynomial, `θ p = X · p'`. -/
theorem euler_coe (p : Polynomial R) :
    euler R (p : R⟦X⟧) = ((Polynomial.X * Polynomial.derivative p : Polynomial R) : R⟦X⟧) := by
  ext n
  rw [coeff_euler, Polynomial.coeff_coe, Polynomial.coeff_coe]
  rcases n with _ | n
  · simp
  · rw [Polynomial.coeff_X_mul, Polynomial.coeff_derivative]
    push_cast
    ring

/-- `θ Li_{−m} = Li_{−(m+1)}`: the Euler operator lowers the index by one. -/
theorem euler_LiNeg (m : ℕ) : euler R (LiNeg R m) = LiNeg R (m + 1) := by
  ext n
  simp only [coeff_euler, coeff_LiNeg]
  split_ifs <;> simp [pow_succ, mul_comm]

/-- `θ^m Li_0 = Li_{−m}`. -/
theorem euler_iterate_LiNeg_zero (m : ℕ) : (⇑(euler R))^[m] (LiNeg R 0) = LiNeg R m := by
  induction m with
  | zero => rfl
  | succ m ih => rw [Function.iterate_succ_apply', ih, euler_LiNeg]

/-- `(1 − X) · Li_0(X) = X`, that is `Li_0(X) = X/(1 − X)`. -/
theorem one_sub_X_mul_LiNeg_zero : (1 - X) * LiNeg R 0 = X := by
  ext n
  rcases n with _ | _ | n
  · rw [sub_mul, one_mul, map_sub, coeff_zero_X_mul]
    simp
  · simp [sub_mul, coeff_X]
  · rw [sub_mul, one_mul, map_sub, coeff_succ_X_mul]
    simp [coeff_X]

/-! ## The Eulerian numerator -/

variable (R)

/-- The Eulerian numerator polynomial `A_m`: `A_0 = 1` and
`A_{m+1}(X) = (1 + mX) A_m(X) + X(1 − X) A_m'(X)`. For example `A_1 = 1`, `A_2 = 1 + X`,
`A_3 = 1 + 4X + X²`. -/
noncomputable def eulerian : ℕ → Polynomial R
  | 0 => 1
  | m + 1 => (1 + Polynomial.C (m : R) * Polynomial.X) * eulerian m
      + Polynomial.X * (1 - Polynomial.X) * Polynomial.derivative (eulerian m)

/-- The full numerator `P_m = X · A_m` of `Li_{−m}(X) = P_m(X)/(1 − X)^{m+1}`. -/
noncomputable def negPolylogNum (m : ℕ) : Polynomial R :=
  Polynomial.X * eulerian R m

variable {R}

/-- `A_0 = 1`. -/
@[simp] theorem eulerian_zero : eulerian R 0 = 1 := rfl

/-- `A_1 = 1`. -/
@[simp] theorem eulerian_one : eulerian R 1 = 1 := by simp [eulerian]

/-- The Eulerian polynomials are defined over `ℤ`: mapping `A_m` along any ring
homomorphism `f : R →+* S` gives `A_m` over `S`. -/
theorem map_eulerian {S : Type*} [CommRing S] (f : R →+* S) (m : ℕ) :
    (eulerian R m).map f = eulerian S m := by
  induction m with
  | zero => simp
  | succ m ih =>
    simp only [eulerian, Polynomial.map_add, Polynomial.map_mul, Polynomial.map_one,
      Polynomial.map_X, Polynomial.map_sub, ← Polynomial.derivative_map, ih,
      map_natCast, Polynomial.map_natCast]

/-- `P_{m+1} = X · ((1 − X) P_m' + (m + 1) P_m)`: the recursion of `negPolylogNum` used in
`QOU.Core.FourOneShapeDilogJet`. -/
theorem negPolylogNum_succ (m : ℕ) :
    negPolylogNum R (m + 1) = Polynomial.X * ((1 - Polynomial.X) *
      Polynomial.derivative (negPolylogNum R m) + ((m + 1 : ℕ) : Polynomial R) *
        negPolylogNum R m) := by
  simp only [negPolylogNum, eulerian, Polynomial.derivative_mul, Polynomial.derivative_X,
    one_mul, Polynomial.C_eq_natCast]
  push_cast
  ring

/-- **Rational form.** `(1 − X)^{m+1} · Li_{−m}(X) = X · A_m(X)` in `R⟦X⟧`, over any commutative
ring: `Li_{−m}` is the rational function `X A_m(X)/(1 − X)^{m+1}`. -/
theorem one_sub_X_pow_mul_LiNeg (m : ℕ) :
    (1 - X) ^ (m + 1) * LiNeg R m = X * ((eulerian R m : Polynomial R) : R⟦X⟧) := by
  induction m with
  | zero =>
    simpa using one_sub_X_mul_LiNeg_zero
  | succ k ih =>
    have h := congrArg (euler R) ih
    simp only [Derivation.leibniz, Derivation.leibniz_pow, map_sub, Derivation.map_one_eq_zero,
      euler_X, euler_coe, smul_eq_mul, nsmul_eq_mul, Nat.add_sub_cancel, Nat.cast_add,
      Nat.cast_one, Polynomial.coe_mul, Polynomial.coe_X] at h
    rw [← euler_LiNeg, eulerian]
    simp only [Polynomial.coe_add, Polynomial.coe_mul, Polynomial.coe_X, Polynomial.coe_one,
      Polynomial.coe_sub, Polynomial.coe_C]
    have hk : C (k : R) = (k : R⟦X⟧) := map_natCast _ _
    rw [hk]
    linear_combination (1 - X) * h + ((k : R⟦X⟧) + 1) * X * ih

end NegIndex

/-! ## Eulerian palindromy

`A_{m+1}`'s coefficients satisfy `a_{m+1}(k+1) = (k+2) a_m(k+1) + (m − k) a_m(k)`, hence those
of `P_m = X A_m` satisfy `p_{m+1}(k+1) = (k+1) p_m(k+1) + (m + 1 − k) p_m(k)`. From this, `P_m` has
degree `≤ m + 1` and, for `m ≥ 1`, `p_m(m + 1 − i) = p_m(i)`. The induction is the one of
`QOU.Core.FiveTwoShapeDilogJet.coeff_symm` (PR 11450), over an arbitrary commutative ring. -/

section Palindromy

variable {R : Type*} [CommRing R]

open Polynomial

private theorem eulerian_succ_expand (m : ℕ) :
    eulerian R (m + 1) = eulerian R m + C (m : R) * (X * eulerian R m)
      + X * derivative (eulerian R m) - X * (X * derivative (eulerian R m)) := by
  rw [eulerian]; ring

/-- The constant coefficient of `A_m` does not change with `m` (it is `1`). -/
theorem coeff_eulerian_succ_zero (m : ℕ) :
    (eulerian R (m + 1)).coeff 0 = (eulerian R m).coeff 0 := by
  rw [eulerian_succ_expand]
  simp

/-- The Eulerian recursion on coefficients:
`a_{m+1}(k+1) = (k+2) a_m(k+1) + (m − k) a_m(k)`. -/
theorem coeff_eulerian_succ_succ (m k : ℕ) :
    (eulerian R (m + 1)).coeff (k + 1)
      = ((k : R) + 2) * (eulerian R m).coeff (k + 1) + ((m : R) - k) * (eulerian R m).coeff k := by
  rw [eulerian_succ_expand]
  simp only [coeff_add, coeff_sub, coeff_C_mul, coeff_X_mul, coeff_derivative]
  rcases k with _ | k
  · simp only [coeff_X_mul_zero]
    push_cast
    ring
  · rw [coeff_X_mul, coeff_derivative]
    push_cast
    ring

/-- `P_{m+1}` has zero constant coefficient. -/
theorem coeff_negPolylogNum_zero (m : ℕ) : (negPolylogNum R m).coeff 0 = 0 := by
  simp [negPolylogNum]

/-- The recursion on the coefficients of `P_m = X A_m`:
`p_{m+1}(k+1) = (k+1) p_m(k+1) + (m + 1 − k) p_m(k)`. -/
theorem coeff_negPolylogNum_succ_succ (m k : ℕ) :
    (negPolylogNum R (m + 1)).coeff (k + 1)
      = ((k : R) + 1) * (negPolylogNum R m).coeff (k + 1)
        + ((m : R) + 1 - k) * (negPolylogNum R m).coeff k := by
  simp only [negPolylogNum, coeff_X_mul]
  rcases k with _ | k
  · simp [coeff_eulerian_succ_zero]
  · rw [coeff_X_mul, coeff_eulerian_succ_succ]
    push_cast
    ring

/-- `P_m` has degree at most `m + 1`: its coefficients vanish beyond `m + 1`. -/
theorem coeff_negPolylogNum_eq_zero_of_lt :
    ∀ (m i : ℕ), m + 1 < i → (negPolylogNum R m).coeff i = 0
  | 0, i, h => by
    simp only [negPolylogNum, eulerian_zero, mul_one, coeff_X]
    exact if_neg (by omega)
  | m + 1, i, h => by
    obtain ⟨k, rfl⟩ : ∃ k, i = k + 1 := ⟨i - 1, by omega⟩
    rw [coeff_negPolylogNum_succ_succ, coeff_negPolylogNum_eq_zero_of_lt m (k + 1) (by omega),
      coeff_negPolylogNum_eq_zero_of_lt m k (by omega)]
    ring

/-- `P_m` has degree at most `m + 1`. -/
theorem natDegree_negPolylogNum_le (m : ℕ) : (negPolylogNum R m).natDegree ≤ m + 1 :=
  natDegree_le_iff_coeff_eq_zero.mpr fun i hi =>
    coeff_negPolylogNum_eq_zero_of_lt m i (by exact_mod_cast hi)

/-- **Eulerian palindromy.** For `m ≥ 1`, `p_m(m + 1 − i) = p_m(i)` for `i ≤ m + 1`. -/
theorem coeff_negPolylogNum_symm : ∀ (m : ℕ), 1 ≤ m → ∀ i, i ≤ m + 1 →
    (negPolylogNum R m).coeff (m + 1 - i) = (negPolylogNum R m).coeff i
  | 0, h, _, _ => absurd h (by norm_num)
  | 1, _, i, hi => by
    simp only [negPolylogNum, eulerian_one, mul_one]
    rcases i with _ | _ | _ | i
    · simp [coeff_X]
    · simp [coeff_X]
    · simp [coeff_X]
    · omega
  | m + 2, _, i, hi => by
    have S := coeff_negPolylogNum_symm (m + 1) (by omega)
    have V := coeff_negPolylogNum_eq_zero_of_lt (R := R) (m + 1)
    have Rc := coeff_negPolylogNum_succ_succ (R := R) (m + 1)
    have R0 := coeff_negPolylogNum_zero (R := R) (m + 2)
    have top : (negPolylogNum R (m + 2)).coeff (m + 2 + 1) = 0 := by
      rw [Rc (m + 2), V (m + 2 + 1) (by omega)]; push_cast; ring
    rcases i with _ | k
    · rw [Nat.sub_zero, top, R0]
    · rcases Nat.lt_or_ge k (m + 2) with hk | hk
      · obtain ⟨j, hjk⟩ : ∃ j, j + k = m + 1 := ⟨m + 1 - k, by omega⟩
        rw [show m + 2 + 1 - (k + 1) = j + 1 by omega, Rc j, Rc k]
        have h1 := S k (by omega)
        have h2 := S (k + 1) (by omega)
        rw [show m + 1 + 1 - k = j + 1 by omega] at h1
        rw [show m + 1 + 1 - (k + 1) = j by omega] at h2
        rw [h1, h2]
        have hz : (j : R) + k = m + 1 := by
          have := congrArg (Nat.cast : ℕ → R) hjk
          push_cast at this
          exact this
        push_cast
        linear_combination
          ((negPolylogNum R (m + 1)).coeff k - (negPolylogNum R (m + 1)).coeff (k + 1)) * hz
      · have hk' : k = m + 2 := by omega
        subst hk'
        rw [show m + 2 + 1 - (m + 2 + 1) = 0 by omega, R0, top]

/-- **Palindromy of `P_m`.** For `m ≥ 1`, `X^{m+1} P_m(1/X) = P_m(X)`, stated with
`Polynomial.reflect`. -/
theorem reflect_negPolylogNum (m : ℕ) (hm : 1 ≤ m) :
    reflect (m + 1) (negPolylogNum R m) = negPolylogNum R m := by
  ext i
  rw [coeff_reflect]
  rcases Nat.lt_or_ge (m + 1) i with h | h
  · rw [revAt_eq_self_of_lt h]
  · rw [revAt_le h, coeff_negPolylogNum_symm m hm i h]

/-- **Palindromy of `A_m`.** For `m ≥ 1`, `X^{m−1} A_m(1/X) = A_m(X)` (the Eulerian numbers
`A(m, i)` are symmetric, `A(m, m − 1 − i) = A(m, i)`). Equivalently, by
`reflect_negPolylogNum`, `X^{m+1} · (X A_m)(1/X) = X A_m(X)`. -/
theorem reflect_eulerian (m : ℕ) (hm : 1 ≤ m) :
    reflect (m - 1) (eulerian R m) = eulerian R m := by
  ext i
  rw [coeff_reflect]
  have hP : ∀ j, (eulerian R m).coeff j = (negPolylogNum R m).coeff (j + 1) := fun j => by
    simp [negPolylogNum, coeff_X_mul]
  rcases Nat.lt_or_ge (m - 1) i with h | h
  · rw [revAt_eq_self_of_lt h]
  · rw [revAt_le h, hP, hP, ← coeff_negPolylogNum_symm m hm (i + 1) (by omega)]
    congr 1
    omega

/-- **Palindromy, evaluated.** If `z w = 1` and `m ≥ 1`, then `P_m(w) · z^{m+1} = P_m(z)`. -/
theorem eval_negPolylogNum_inv_mul_pow {z w : R} (hzw : z * w = 1) (m : ℕ) (hm : 1 ≤ m) :
    (negPolylogNum R m).eval w * z ^ (m + 1) = (negPolylogNum R m).eval z := by
  letI : Invertible z := ⟨w, by rw [mul_comm]; exact hzw, hzw⟩
  have hw : w = ⅟z := rfl
  have := eval₂_reflect_mul_pow (RingHom.id R) z (m + 1) (negPolylogNum R m)
    (natDegree_negPolylogNum_le m)
  rw [reflect_negPolylogNum m hm, ← hw] at this
  exact this

end Palindromy

/-! ## Values at points where `1 − z` is a unit -/

section Values

variable {R : Type*} [CommRing R]

/-- The value of `Li_{−m}` at `z`, as the rational function `z A_m(z) / (1 − z)^{m+1}`. The
inverse is `Ring.inverse`, so this is meaningful when `1 − z` is a unit. -/
noncomputable def negPolylogAt (m : ℕ) (z : R) : R :=
  z * (eulerian R m).eval z * Ring.inverse (1 - z) ^ (m + 1)

/-- If `1 − z` is a unit then `(1 − z)^{m+1} · Li_{−m}(z) = z A_m(z)`. -/
theorem one_sub_pow_mul_negPolylogAt {z : R} (hz : IsUnit (1 - z)) (m : ℕ) :
    (1 - z) ^ (m + 1) * negPolylogAt m z = z * (eulerian R m).eval z := by
  have h := Ring.mul_inverse_cancel _ hz
  unfold negPolylogAt
  rw [show (1 - z) ^ (m + 1) * (z * (eulerian R m).eval z * Ring.inverse (1 - z) ^ (m + 1))
      = z * (eulerian R m).eval z * ((1 - z) ^ (m + 1) * Ring.inverse (1 - z) ^ (m + 1)) by ring,
    ← mul_pow, h, one_pow, mul_one]

private theorem inverse_eq_of_mul_eq_one {a b : R} (ha : IsUnit a) (h : a * b = 1) :
    Ring.inverse a = b := by
  calc Ring.inverse a = Ring.inverse a * (a * b) := by rw [h, mul_one]
    _ = (Ring.inverse a * a) * b := by ring
    _ = b := by rw [Ring.inverse_mul_cancel _ ha, one_mul]

/-- **Inversion parity.** If `z` and `1 − z` are units and `m ≥ 1`, then
`Li_{−m}(1/z) = (−1)^{m+1} Li_{−m}(z)`. -/
theorem negPolylogAt_inverse {z : R} (hz : IsUnit z) (hz1 : IsUnit (1 - z)) (m : ℕ)
    (hm : 1 ≤ m) :
    negPolylogAt m (Ring.inverse z) = (-1) ^ (m + 1) * negPolylogAt m z := by
  set w := Ring.inverse z with hwdef
  set u := Ring.inverse (1 - z) with hudef
  have hzw : z * w = 1 := Ring.mul_inverse_cancel _ hz
  have hu : (1 - z) * u = 1 := Ring.mul_inverse_cancel _ hz1
  have hw1 : (1 - w) * (-z * u) = 1 := by linear_combination hu + u * hzw
  have hw1u : IsUnit (1 - w) := isUnit_of_mul_eq_one _ _ hw1
  have hinv : Ring.inverse (1 - w) = -z * u := inverse_eq_of_mul_eq_one hw1u hw1
  have hpal := eval_negPolylogNum_inv_mul_pow hzw m hm
  simp only [negPolylogNum, Polynomial.eval_mul, Polynomial.eval_X] at hpal
  unfold negPolylogAt
  rw [hinv, ← hudef]
  rw [show w * (eulerian R m).eval w * (-z * u) ^ (m + 1)
      = (-1) ^ (m + 1) * (w * (eulerian R m).eval w * z ^ (m + 1)) * u ^ (m + 1) by
    rw [neg_mul, neg_pow, mul_pow]; ring, hpal]
  ring

end Values

/-! ## The polylogarithm `Li_s` for `s : ℕ` -/

section Li

open PowerSeries

variable (R : Type*) [CommRing R] [Algebra ℚ R]

/-- The polylogarithm as a formal power series over a `ℚ`-algebra:
`Li_s(X) = Σ_{n ≥ 1} X^n / n^s` for `s : ℕ`. -/
noncomputable def Li (s : ℕ) : R⟦X⟧ :=
  mk fun n => if n = 0 then 0 else algebraMap ℚ R ((n : ℚ) ^ s)⁻¹

variable {R}

/-- The `n`-th coefficient of `Li_s` is `1/n^s` for `n ≥ 1` and `0` for `n = 0`. -/
@[simp]
theorem coeff_Li (s n : ℕ) :
    coeff n (Li R s) = if n = 0 then 0 else algebraMap ℚ R ((n : ℚ) ^ s)⁻¹ :=
  coeff_mk _ _

/-- `Li_0 = Li_{−0}`, i.e. `Li_0(X) = Σ_{n ≥ 1} X^n = X/(1 − X)`. -/
theorem Li_zero : Li R 0 = LiNeg R 0 := by
  ext n
  simp

/-- `θ Li_{s+1} = Li_s`: the Euler operator lowers the weight by one. -/
theorem euler_Li_succ (s : ℕ) : euler R (Li R (s + 1)) = Li R s := by
  ext n
  simp only [coeff_euler, coeff_Li]
  split_ifs with hn
  · simp
  · rw [← map_natCast (algebraMap ℚ R), ← map_mul]
    congr 1
    have : (n : ℚ) ≠ 0 := by exact_mod_cast hn
    rw [pow_succ, mul_inv, mul_left_comm, mul_inv_cancel₀ this, mul_one]

/-- `θ^m Li_{s+m} = Li_s`. -/
theorem euler_iterate_Li (s m : ℕ) : (⇑(euler R))^[m] (Li R (s + m)) = Li R s := by
  induction m generalizing s with
  | zero => rfl
  | succ m ih =>
    rw [Function.iterate_succ_apply, show s + (m + 1) = (s + m) + 1 by omega,
      euler_Li_succ, ih]

/-- `θ Li_1 = Li_0`, so `(1 − X) · θ Li_1 = X`: dividing by `X`, this is
`(1 − X) · d/dX Li_1 = 1`, i.e. `Li_1 = −log(1 − X)`. -/
theorem one_sub_X_mul_euler_Li_one : (1 - X) * euler R (Li R 1) = X := by
  rw [euler_Li_succ, Li_zero, one_sub_X_mul_LiNeg_zero]

/-- `(1 − X) · d/dX Li_1 = 1`, with the derivative written on coefficients: the series
`Σ_n (n + 1) c_{n+1} X^n` (where `c_n = 1/n` are the coefficients of `Li_1`) is `Σ_n X^n`, and
`(1 − X) · Σ_n X^n = 1`. -/
theorem one_sub_X_mul_mk_succ_coeff_Li_one :
    (1 - X) * mk (fun n => ((n : R) + 1) * coeff (n + 1) (Li R 1)) = 1 := by
  have : mk (fun n => ((n : R) + 1) * coeff (n + 1) (Li R 1)) = mk 1 := by
    ext n
    rw [coeff_mk, coeff_Li, if_neg (Nat.succ_ne_zero n), coeff_mk, Pi.one_apply,
      ← map_natCast (algebraMap ℚ R), ← map_one (algebraMap ℚ R), ← map_add, ← map_mul]
    congr 1
    have : ((n + 1 : ℕ) : ℚ) ≠ 0 := by exact_mod_cast Nat.succ_ne_zero n
    push_cast at this ⊢
    rw [pow_one, mul_inv_cancel₀ this]
  rw [this, mul_comm, mk_one_mul_one_sub_eq_one]

end Li

/-! ## Duplication and distribution -/

section Distribution

open PowerSeries

variable {R : Type*} [CommRing R]

/-- `f(X^N)`: the substitution `X ↦ X^N` in a power series, as Mathlib's
`MvPowerSeries.subst`. By definition this is `PowerSeries.subst (X ^ N) f`. -/
noncomputable def expand (N : ℕ) (f : R⟦X⟧) : R⟦X⟧ :=
  MvPowerSeries.subst (fun _ : Unit => (X : R⟦X⟧) ^ N) f

/-- `X^N` (`N ≠ 0`) can be substituted. -/
theorem hasSubst_X_pow {N : ℕ} (hN : N ≠ 0) :
    MvPowerSeries.HasSubst (fun _ : Unit => (X : R⟦X⟧) ^ N) :=
  ⟨fun _ => by
    rw [show MvPowerSeries.constantCoeff ((X : R⟦X⟧) ^ N)
      = PowerSeries.constantCoeff ((X : R⟦X⟧) ^ N) from rfl]
    simp [hN], fun _ => Set.toFinite _⟩

/-- Substituting `X ↦ X^N` (`N ≠ 0`) spreads the coefficients out: the `n`-th coefficient of
`f(X^N)` is the `(n/N)`-th coefficient of `f` when `N ∣ n`, and `0` otherwise. -/
theorem coeff_expand {N : ℕ} (hN : N ≠ 0) (f : R⟦X⟧) (n : ℕ) :
    coeff n (expand N f) = if N ∣ n then coeff (n / N) f else 0 := by
  rw [expand, coeff, MvPowerSeries.coeff_subst (hasSubst_X_pow hN),
    ← finsum_comp_equiv (Equiv.finsuppUnique (M := ℕ) (ι := Unit)).symm]
  have key : ∀ k : ℕ, MvPowerSeries.coeff (Equiv.finsuppUnique.symm k) f •
      MvPowerSeries.coeff (Finsupp.single () n)
        (((Equiv.finsuppUnique (M := ℕ) (ι := Unit)).symm k).prod
          (fun _ e => ((X : R⟦X⟧) ^ N) ^ e))
      = coeff k f * if n = N * k then 1 else 0 := by
    intro k
    have he : (Equiv.finsuppUnique (M := ℕ) (ι := Unit)).symm k = Finsupp.single () k := by
      ext; simp
    rw [he, Finsupp.prod_single_index (by simp), ← pow_mul, smul_eq_mul]
    show coeff k f * coeff n ((X : R⟦X⟧) ^ (N * k)) = _
    rw [coeff_X_pow]
  simp_rw [key, mul_ite, mul_one, mul_zero]
  split_ifs with h
  · obtain ⟨k, rfl⟩ := h
    rw [finsum_eq_single _ k]
    · simp [Nat.mul_div_cancel_left k (Nat.pos_of_ne_zero hN)]
    · intro d hd
      rw [if_neg]
      intro h'
      exact hd (Nat.eq_of_mul_eq_mul_left (Nat.pos_of_ne_zero hN) h').symm
  · rw [finsum_eq_zero_of_forall_eq_zero]
    intro d
    rw [if_neg]
    rintro rfl
    exact h ⟨d, rfl⟩

/-- **Orthogonality of characters.** If `ζ` is a primitive `N`-th root of unity in a domain, then
`Σ_{j<N} (ζ^j)^n = N` if `N ∣ n` and `0` otherwise. -/
theorem sum_pow_pow_of_isPrimitiveRoot [IsDomain R] {ζ : R} {N : ℕ}
    (hζ : IsPrimitiveRoot ζ N) (n : ℕ) :
    ∑ j ∈ Finset.range N, (ζ ^ j) ^ n = if N ∣ n then (N : R) else 0 := by
  simp_rw [← pow_mul, mul_comm _ n, pow_mul]
  split_ifs with h
  · rw [(hζ.pow_eq_one_iff_dvd n).mpr h]
    simp
  · have hne : ζ ^ n ≠ 1 := fun h' => h ((hζ.pow_eq_one_iff_dvd n).mp h')
    have hroot : (ζ ^ n) ^ N = 1 := by
      rw [← pow_mul, mul_comm, pow_mul, hζ.pow_eq_one, one_pow]
    have := geom_sum_mul (ζ ^ n) N
    rw [hroot, sub_self] at this
    exact (mul_eq_zero.mp this).resolve_right (sub_ne_zero.mpr hne)

/-- Orthogonality for `ζ = −1`, `N = 2`, in any commutative ring:
`1 + (−1)^n = 2` if `n` is even and `0` otherwise. -/
theorem sum_neg_one_pow_pow (n : ℕ) :
    ∑ j ∈ Finset.range 2, ((-1 : R) ^ j) ^ n = if 2 ∣ n then ((2 : ℕ) : R) else 0 := by
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, pow_zero, one_pow, zero_add, pow_one]
  rcases Nat.even_or_odd n with h | h
  · rw [h.neg_one_pow, if_pos (even_iff_two_dvd.mp h)]
    norm_num
  · rw [h.neg_one_pow, if_neg (Nat.not_even_iff_odd.mpr h ∘ even_iff_two_dvd.mpr)]
    norm_num

/-- **Distribution relation for `Li_{−m}`, from orthogonality.** If `N ≠ 0` and `ζ` satisfies
`Σ_{j<N} (ζ^j)^n = N·[N ∣ n]` for every `n`, then
`Σ_{j<N} Li_{−m}(ζ^j X) = N^{m+1} Li_{−m}(X^N)`. -/
theorem sum_LiNeg_rescale_of_orth {N : ℕ} (hN : N ≠ 0) {ζ : R}
    (horth : ∀ n, ∑ j ∈ Finset.range N, (ζ ^ j) ^ n = if N ∣ n then (N : R) else 0) (m : ℕ) :
    ∑ j ∈ Finset.range N, rescale (ζ ^ j) (LiNeg R m)
      = (N : R⟦X⟧) ^ (m + 1) * expand N (LiNeg R m) := by
  ext n
  rw [map_sum, ← map_natCast (C (R := R)), ← map_pow, coeff_C_mul, coeff_expand hN]
  simp_rw [coeff_rescale]
  rw [← Finset.sum_mul, horth]
  split_ifs with h
  · obtain ⟨k, rfl⟩ := h
    rw [Nat.mul_div_cancel_left k (Nat.pos_of_ne_zero hN)]
    simp only [coeff_LiNeg, mul_eq_zero, hN, false_or]
    split_ifs <;> push_cast <;> ring
  · simp

/-- **Distribution relation for `Li_{−m}`.** For a primitive `N`-th root of unity `ζ` in a
domain, `Σ_{j<N} Li_{−m}(ζ^j X) = N^{m+1} Li_{−m}(X^N)`. -/
theorem sum_LiNeg_rescale [IsDomain R] {N : ℕ} (hN : N ≠ 0) {ζ : R} (hζ : IsPrimitiveRoot ζ N)
    (m : ℕ) :
    ∑ j ∈ Finset.range N, rescale (ζ ^ j) (LiNeg R m)
      = (N : R⟦X⟧) ^ (m + 1) * expand N (LiNeg R m) :=
  sum_LiNeg_rescale_of_orth hN (sum_pow_pow_of_isPrimitiveRoot hζ) m

variable [Algebra ℚ R]

/-- **Distribution relation for `Li_s`, from orthogonality.** If `N ≠ 0` and `ζ` satisfies
`Σ_{j<N} (ζ^j)^n = N·[N ∣ n]` for every `n`, then
`N^s · Σ_{j<N} Li_s(ζ^j X) = N · Li_s(X^N)`, i.e. `Σ_j Li_s(ζ^j X) = N^{1−s} Li_s(X^N)`. -/
theorem natCast_pow_mul_sum_Li_rescale_of_orth {N : ℕ} (hN : N ≠ 0) {ζ : R}
    (horth : ∀ n, ∑ j ∈ Finset.range N, (ζ ^ j) ^ n = if N ∣ n then (N : R) else 0) (s : ℕ) :
    (N : R⟦X⟧) ^ s * ∑ j ∈ Finset.range N, rescale (ζ ^ j) (Li R s)
      = (N : R⟦X⟧) * expand N (Li R s) := by
  ext n
  rw [← map_natCast (C (R := R)), ← map_pow, coeff_C_mul, coeff_C_mul, coeff_expand hN,
    map_sum]
  simp_rw [coeff_rescale]
  rw [← Finset.sum_mul, horth]
  split_ifs with h
  · obtain ⟨k, rfl⟩ := h
    rw [Nat.mul_div_cancel_left k (Nat.pos_of_ne_zero hN)]
    simp only [coeff_Li, mul_eq_zero, hN, false_or]
    by_cases hk : k = 0
    · simp [hk]
    · simp only [if_neg hk]
      rw [← map_natCast (algebraMap ℚ R),
        ← map_pow, ← map_mul, ← map_mul, ← map_mul]
      congr 1
      have h1 : (N : ℚ) ≠ 0 := by exact_mod_cast hN
      have h2 : (k : ℚ) ≠ 0 := by exact_mod_cast hk
      push_cast
      have h3 : (N : ℚ) ^ s ≠ 0 := pow_ne_zero _ h1
      rw [mul_pow, mul_inv, mul_left_comm, ← mul_assoc ((N : ℚ) ^ s), mul_inv_cancel₀ h3,
        one_mul]
  · simp

/-- **Distribution relation for `Li_s`.** For a primitive `N`-th root of unity `ζ` in a domain
that is a `ℚ`-algebra, `N^s · Σ_{j<N} Li_s(ζ^j X) = N · Li_s(X^N)`, i.e.
`Σ_{j<N} Li_s(ζ^j X) = N^{1−s} Li_s(X^N)` (Lewin §7.1). -/
theorem natCast_pow_mul_sum_Li_rescale [IsDomain R] {N : ℕ} (hN : N ≠ 0) {ζ : R}
    (hζ : IsPrimitiveRoot ζ N) (s : ℕ) :
    (N : R⟦X⟧) ^ s * ∑ j ∈ Finset.range N, rescale (ζ ^ j) (Li R s)
      = (N : R⟦X⟧) * expand N (Li R s) :=
  natCast_pow_mul_sum_Li_rescale_of_orth hN (sum_pow_pow_of_isPrimitiveRoot hζ) s

/-- **Duplication.** Over any commutative `ℚ`-algebra,
`2^s (Li_s(X) + Li_s(−X)) = 2 Li_s(X²)`, i.e. `Li_s(X) + Li_s(−X) = 2^{1−s} Li_s(X²)`. -/
theorem two_pow_mul_Li_add_Li_neg (s : ℕ) :
    (2 : R⟦X⟧) ^ s * (Li R s + rescale (-1) (Li R s))
      = 2 * expand 2 (Li R s) := by
  have h := natCast_pow_mul_sum_Li_rescale_of_orth (R := R) (N := 2) two_ne_zero
    (ζ := -1) sum_neg_one_pow_pow s
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, pow_zero, pow_one, zero_add,
    rescale_one, RingHom.id_apply, Nat.cast_ofNat] at h
  exact h

end Distribution

end MathlibExt.Polylog.Formal
