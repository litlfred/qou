import QCalculus.HabiroTrefoil
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.RingTheory.Localization.FractionRing

/-!
# QCalculus.HabiroTrefoilUniversal — the trefoil cyclotomic expansion with no root-of-unity hypothesis

Bean `qou-28qh`, phase 6.3, follow-up: *drop the not-a-root-of-unity hypothesis*.

`QCalculus.HabiroTrefoil.coloredJonesTrefoil_eq_coloredJonesAt` identifies the
Rosso–Jones twist-eigenvalue sum of the trefoil with Habiro's cyclotomic
polynomial over a field `K`, at every `w` with `w⁴` not a root of unity. That
hypothesis excludes exactly the Kashaev points `q = ζ_N`. It is needed there
because the Rosso–Jones tower is a quotient by the quantum integer `[N]_{w²}`.

This file clears that denominator and proves the resulting identity of
Laurent polynomials, so it holds **for every unit `u` of every commutative ring
`A`**, roots of unity included:

  `w^{-3n(n+2)} ∑_{j ≤ n} (T_j)³ (v^{2j+1} − v^{-(2j+1)})
     = (v^N − v^{-N}) · ∑_{m<N} q^{-m(m+2)} (q^{1+N};q)_m (q^{1-N};q)_m`,

with `n = N − 1`, `v = u²`, `q = u⁴` and `T_j = (−1)^{n−j} u^{2j(j+1) − n(n+2)}`.

## Proof

1. Over a field, at a `w` that is not a root of unity, it is the existing
   theorem multiplied out (`cleared_of_field`).
2. Both sides commute with ring homomorphisms (`numer_map`, `rhs_map`).
3. In the Laurent ring `ℤ[T;T⁻¹]` the variable `T` is a unit that is not a root
   of unity in its fraction field, and `ℤ[T;T⁻¹] → Frac` is injective, so the
   identity holds for the universal unit `T` (`cleared_universal`).
4. Evaluating `T ↦ u` (`LaurentPolynomial.eval₂`) gives it for every unit `u`
   of every commutative ring (`cleared`).

No `ℝ`, no `ℂ`, no order, no analysis. Generic base ring (§7c).

5. In `ℤ[T;T⁻¹]` the common factor `v − v⁻¹` cancels, so the identity also holds with the
   balanced quantum integers `[k]_v = ∑_{i<k} v^{k-1-2i}` (`rjNumer_eq`). Hence the Rosso–Jones
   quotient equals Habiro's sum in every commutative ring where `[N]_v` is a unit
   (`rossoJones_eq_habiroSum`).

## What this does and does not say

At a Kashaev point the factor `v^N − v^{-N}` vanishes, so the cleared identity
there reads `0 = 0` and says nothing about the value. What it does say is that the
identity of step 1 is an identity of Laurent polynomials in `ℤ[u^{±1}]`: the
Rosso–Jones quotient is the Laurent polynomial on the right, so "the colour-`N`
coloured Jones polynomial of the trefoil, evaluated at `ζ_N`" is Habiro's
polynomial at `ζ_N`, which `QCalculus.HabiroTrefoil.evalRoot_trefoil_coloredJones`
identifies with the Kashaev element. The generic-point hypothesis is gone from
that chain; it was an artefact of dividing.
-/

namespace QCalculus.HabiroTrefoilUniversal

open Finset QCalculus.HabiroSeries QCalculus.HabiroTrefoil
open QOU.BraidKnot.AJTrefoil QOU.BraidKnot.AJFigureEight

section Defs

variable {A : Type*} [CommRing A]

/-- `v^k − v^{-k}` for a unit `v` (the cleared balanced quantum integer). -/
def bal (v : Aˣ) (k : ℕ) : A := ((v ^ k : Aˣ) : A) - (((v ^ k)⁻¹ : Aˣ) : A)

/-- The Rosso–Jones twist-eigenvalue sum of the trefoil at colour `N`, with the
    quantum-dimension denominator `v − v⁻¹` cleared: everything is a polynomial in
    `u` and `u⁻¹`. -/
def numer (u : Aˣ) (N : ℕ) : A :=
  ((u ^ (-(3 : ℤ) * (((N - 1) * (N - 1 + 2) : ℕ) : ℤ)) : Aˣ) : A) *
    ∑ j ∈ range (N - 1 + 1),
      ((-1 : A) ^ (N - 1 - j) *
          ((u ^ (((2 * j * (j + 1) : ℕ) : ℤ) - (((N - 1) * (N - 1 + 2) : ℕ) : ℤ)) : Aˣ) : A)) ^ 3 *
        bal (u ^ 2) (2 * j + 1)

/-- Habiro's side, multiplied by the same cleared denominator `v^N − v^{-N}`. -/
def rhs (u : Aˣ) (N : ℕ) : A :=
  bal (u ^ 2) N *
    coloredJonesAt ((u ^ 4 : Aˣ) : A) (((u ^ 4)⁻¹ : Aˣ) : A)
      (fun m => (((u ^ 4)⁻¹ ^ (m * (m + 2)) : Aˣ) : A)) N

end Defs

section Naturality

variable {A B : Type*} [CommRing A] [CommRing B] (f : A →+* B)

private theorem map_unit_zpow (u : Aˣ) (z : ℤ) :
    f ((u ^ z : Aˣ) : A) = ((Units.map (f : A →* B) u ^ z : Bˣ) : B) := by
  rw [← map_zpow]; rfl

private theorem map_unit_pow (u : Aˣ) (k : ℕ) :
    f ((u ^ k : Aˣ) : A) = ((Units.map (f : A →* B) u ^ k : Bˣ) : B) := by
  rw [← map_pow]; rfl

private theorem map_unit_inv (u : Aˣ) :
    f (((u)⁻¹ : Aˣ) : A) = (((Units.map (f : A →* B) u)⁻¹ : Bˣ) : B) := by
  rw [← map_inv]; rfl

theorem bal_map (v : Aˣ) (k : ℕ) : f (bal v k) = bal (Units.map (f : A →* B) v) k := by
  simp only [bal, map_sub]
  rw [map_unit_pow, map_unit_inv, map_pow]

theorem numer_map (u : Aˣ) (N : ℕ) : f (numer u N) = numer (Units.map (f : A →* B) u) N := by
  simp only [numer, map_mul, map_sum, map_pow, map_neg, map_one, map_unit_zpow, bal_map]

theorem rhs_map (u : Aˣ) (N : ℕ) : f (rhs u N) = rhs (Units.map (f : A →* B) u) N := by
  simp only [rhs, coloredJonesAt, map_mul, map_sum, map_prod, map_sub, map_one, map_pow,
    bal_map, map_unit_pow, map_unit_inv]
  simp only [map_inv, map_pow]

end Naturality

section Field

variable {K : Type*} [Field K]

theorem d_ne_zero {w : K} (hw : w ≠ 0) (h4 : w ^ 4 ≠ 1) : w ^ 2 - (w ^ 2)⁻¹ ≠ 0 := by
  have hw2 : w ^ 2 ≠ 0 := pow_ne_zero _ hw
  intro h
  apply h4
  have : w ^ 2 * w ^ 2 = 1 := by
    have := congrArg (· * w ^ 2) (sub_eq_zero.mp h)
    simpa [inv_mul_cancel₀ hw2] using this
  rw [← this]; ring

theorem qIntBal_ne_zero {w : K} (hw : w ≠ 0) (h4 : w ^ 4 ≠ 1) {N : ℕ}
    (hN4 : (w ^ 4) ^ N ≠ 1) : qIntBal (w ^ 2) N ≠ 0 := by
  have hN0 : (w ^ 2) ^ N ≠ 0 := pow_ne_zero _ (pow_ne_zero _ hw)
  refine div_ne_zero ?_ (d_ne_zero hw h4)
  intro h
  apply hN4
  have : (w ^ 2) ^ N * (w ^ 2) ^ N = 1 := by
    have := congrArg (· * (w ^ 2) ^ N) (sub_eq_zero.mp h)
    simpa [inv_mul_cancel₀ hN0] using this
  rw [← this, ← mul_pow, ← pow_add]

theorem bal_mk0 {w : K} (hw : w ≠ 0) (h4 : w ^ 4 ≠ 1) (k : ℕ) :
    bal (Units.mk0 w hw ^ 2) k = qIntBal (w ^ 2) k * (w ^ 2 - (w ^ 2)⁻¹) := by
  simp only [bal, qIntBal, Units.val_pow_eq_pow_val, Units.val_inv_eq_inv_val, Units.val_mk0]
  rw [div_mul_cancel₀ _ (d_ne_zero hw h4)]

/-- The undivided Rosso–Jones expression: `coloredJonesTrefoil` before the division by
    `[N]_{w²}`. -/
def rjUndivided (w : K) (N : ℕ) : K :=
  w ^ (-(3 : ℤ) * (((N - 1) * (N - 1 + 2) : ℕ) : ℤ)) *
    ∑ j ∈ range (N - 1 + 1), twistEigenvalue w (N - 1) j ^ 3 * qIntBal (w ^ 2) (2 * j + 1)

theorem coloredJonesTrefoil_eq_div (w : K) (N : ℕ) :
    coloredJonesTrefoil w N = rjUndivided w N / qIntBal (w ^ 2) N := by
  simp only [coloredJonesTrefoil, rjUndivided]; push_cast; rfl

theorem numer_mk0 {w : K} (hw : w ≠ 0) (h4 : w ^ 4 ≠ 1) (N : ℕ) :
    numer (Units.mk0 w hw) N = (w ^ 2 - (w ^ 2)⁻¹) * rjUndivided w N := by
  simp only [numer, rjUndivided, bal_mk0 hw h4, Units.val_zpow_eq_zpow_val, Units.val_mk0,
    mul_sum]
  refine sum_congr rfl fun j _ => ?_
  simp only [twistEigenvalue]
  push_cast
  ring

theorem rhs_mk0 {w : K} (hw : w ≠ 0) (h4 : w ^ 4 ≠ 1) (N : ℕ) :
    rhs (Units.mk0 w hw) N = (w ^ 2 - (w ^ 2)⁻¹) * qIntBal (w ^ 2) N *
      coloredJonesAt (w ^ 4) (w ^ 4)⁻¹ (trefoilCoeff (w ^ 4)) N := by
  simp only [rhs, bal_mk0 hw h4, Units.val_pow_eq_pow_val, Units.val_inv_eq_inv_val,
    Units.val_mk0]
  rw [mul_comm (qIntBal (w ^ 2) N) _]
  rfl

/-- Over a field, at a `w` with `w⁴` not a root of unity, the cleared identity is the
    existing theorem multiplied out. -/
theorem cleared_of_field {w : K} (hw : w ≠ 0)
    (hroot : ∀ k : ℕ, 0 < k → (w ^ 4) ^ k ≠ 1) {N : ℕ} (hN : 1 ≤ N) :
    numer (Units.mk0 w hw) N = rhs (Units.mk0 w hw) N := by
  have h4 : w ^ 4 ≠ 1 := by simpa using hroot 1 one_pos
  have hqN := qIntBal_ne_zero hw h4 (hroot N (by omega))
  have key := coloredJonesTrefoil_eq_coloredJonesAt hw hroot hN
  rw [coloredJonesTrefoil_eq_div, div_eq_iff hqN] at key
  rw [numer_mk0 hw h4, rhs_mk0 hw h4, key]
  ring

end Field

section Universal

open LaurentPolynomial

/-- The universal unit: `T` in the Laurent ring `ℤ[T;T⁻¹]`. -/
noncomputable def univT : (LaurentPolynomial ℤ)ˣ := (isUnit_T (R := ℤ) 1).unit

private theorem T_ne_T_zero {k : ℤ} (hk : k ≠ 0) : (T k : LaurentPolynomial ℤ) ≠ T 0 := by
  intro h
  apply hk
  have := congrArg (fun f : LaurentPolynomial ℤ => f.coeff k) h
  simp only [T_apply] at this
  by_contra h0
  rw [if_neg (Ne.symm (by simpa using h0) : (0 : ℤ) ≠ k)] at this
  exact one_ne_zero this

/-- The cleared identity for the universal unit `T ∈ ℤ[T;T⁻¹]`: it is an identity of
    Laurent polynomials. Proof: `T` is not a root of unity in the fraction field, and
    the fraction-field map is injective. -/
theorem cleared_universal {N : ℕ} (hN : 1 ≤ N) : numer univT N = rhs univT N := by
  set K := FractionRing (LaurentPolynomial ℤ)
  set φ := algebraMap (LaurentPolynomial ℤ) K
  have hinj : Function.Injective φ := IsFractionRing.injective _ _
  have hw : φ (T 1) ≠ 0 := by
    rw [← map_zero φ]; intro h
    exact (isUnit_T (R := ℤ) 1).ne_zero (hinj h)
  have hroot : ∀ k : ℕ, 0 < k → (φ (T 1) ^ 4) ^ k ≠ 1 := by
    intro k hk h
    rw [← map_pow, ← map_pow, T_pow, T_pow, ← map_one φ, ← T_zero] at h
    exact T_ne_T_zero (by push_cast; positivity) (hinj h)
  have hU : Units.map (φ : LaurentPolynomial ℤ →* K) univT = Units.mk0 _ hw := by
    ext; rfl
  apply hinj
  rw [numer_map, rhs_map, hU]
  exact cleared_of_field hw hroot hN

/-- **The trefoil's cleared cyclotomic expansion, for every unit of every commutative
    ring.** No root-of-unity hypothesis: at `u⁴ = ζ_N` both sides are defined and equal.
    With `n = N − 1`, `v = u²`, `q = u⁴`:
    `u^{-3n(n+2)} ∑_{j≤n} T_j³ (v^{2j+1} − v^{-(2j+1)})
       = (v^N − v^{-N}) ∑_{m<N} q^{-m(m+2)} (q^{1+N};q)_m (q^{1-N};q)_m`. -/
theorem cleared {A : Type*} [CommRing A] (u : Aˣ) {N : ℕ} (hN : 1 ≤ N) :
    numer u N = rhs u N := by
  set ψ := LaurentPolynomial.eval₂ (Int.castRingHom A) u
  have hU : Units.map (ψ : LaurentPolynomial ℤ →* A) univT = u := by
    ext
    change ψ (T 1) = (u : A)
    rw [eval₂_T, zpow_one]
  rw [← hU, ← numer_map, ← rhs_map, cleared_universal hN]

end Universal

section QuantumInteger

variable {A B : Type*} [CommRing A] [CommRing B]

/-- The balanced quantum integer `[k]_v = ∑_{i<k} v^{k-1-2i}`, without division. -/
def qIntU (v : Aˣ) (k : ℕ) : A := ∑ i ∈ range k, ((v ^ ((k : ℤ) - 1 - 2 * i) : Aˣ) : A)

/-- `(v − v⁻¹)[k]_v = v^k − v^{-k}`. -/
theorem bal_one_mul_qIntU (v : Aˣ) (k : ℕ) : bal v 1 * qIntU v k = bal v k := by
  have h : ∀ i ∈ range k, bal v 1 * ((v ^ ((k : ℤ) - 1 - 2 * i) : Aˣ) : A) =
      ((v ^ ((k : ℤ) - 2 * i) : Aˣ) : A) - ((v ^ ((k : ℤ) - 2 * ((i + 1 : ℕ) : ℤ)) : Aˣ) : A) := by
    intro i _
    simp only [bal, pow_one, sub_mul, ← Units.val_mul]
    rw [← zpow_one_add, ← zpow_neg_one, ← zpow_add]
    have e1 : 1 + ((k : ℤ) - 1 - 2 * i) = (k : ℤ) - 2 * i := by ring
    have e2 : -1 + ((k : ℤ) - 1 - 2 * i) = (k : ℤ) - 2 * ((i + 1 : ℕ) : ℤ) := by push_cast; ring
    rw [e1, e2]
  rw [qIntU, mul_sum, sum_congr rfl h,
    sum_range_sub' (fun i : ℕ => ((v ^ ((k : ℤ) - 2 * (i : ℤ)) : Aˣ) : A))]
  simp only [bal, Nat.cast_zero, mul_zero, sub_zero, zpow_natCast]
  rw [show (k : ℤ) - 2 * (k : ℤ) = -(k : ℤ) by ring, zpow_neg, zpow_natCast]

theorem qIntU_map (f : A →+* B) (v : Aˣ) (k : ℕ) :
    f (qIntU v k) = qIntU (Units.map (f : A →* B) v) k := by
  simp only [qIntU, map_sum, map_unit_zpow]

/-- The numerator `w^{-3n(n+2)} ∑_{j ≤ n} T_j³ [2j+1]_v` of the Rosso–Jones sum. -/
def rjNumer (u : Aˣ) (N : ℕ) : A :=
  ((u ^ (-(3 : ℤ) * (((N - 1) * (N - 1 + 2) : ℕ) : ℤ)) : Aˣ) : A) *
    ∑ j ∈ range (N - 1 + 1),
      ((-1 : A) ^ (N - 1 - j) *
          ((u ^ (((2 * j * (j + 1) : ℕ) : ℤ) - (((N - 1) * (N - 1 + 2) : ℕ) : ℤ)) : Aˣ) : A)) ^ 3 *
        qIntU (u ^ 2) (2 * j + 1)

/-- Habiro's cyclotomic polynomial of the trefoil at the unit `u`. -/
def habiroSum (u : Aˣ) (N : ℕ) : A :=
  coloredJonesAt ((u ^ 4 : Aˣ) : A) (((u ^ 4)⁻¹ : Aˣ) : A)
    (fun m => (((u ^ 4)⁻¹ ^ (m * (m + 2)) : Aˣ) : A)) N

theorem rjNumer_map (f : A →+* B) (u : Aˣ) (N : ℕ) :
    f (rjNumer u N) = rjNumer (Units.map (f : A →* B) u) N := by
  simp only [rjNumer, map_mul, map_sum, map_pow, map_neg, map_one, map_unit_zpow, qIntU_map]

theorem habiroSum_map (f : A →+* B) (u : Aˣ) (N : ℕ) :
    f (habiroSum u N) = habiroSum (Units.map (f : A →* B) u) N := by
  simp only [habiroSum, coloredJonesAt, map_mul, map_sum, map_prod, map_sub, map_one, map_pow,
    map_unit_pow, map_unit_inv]
  simp only [map_inv, map_pow]

theorem bal_one_mul_rjNumer (u : Aˣ) (N : ℕ) : bal (u ^ 2) 1 * rjNumer u N = numer u N := by
  simp only [rjNumer, numer, ← bal_one_mul_qIntU (u ^ 2) (2 * _ + 1), mul_sum]
  exact sum_congr rfl fun j _ => by ring

open LaurentPolynomial in
/-- **The trefoil expansion with quantum integers, for every unit of every commutative ring:**
    `u^{-3n(n+2)} ∑_{j≤n} T_j³ [2j+1]_v = [N]_v ∑_{m<N} q^{-m(m+2)} (q^{1+N};q)_m (q^{1-N};q)_m`.
    It is `cleared` with the factor `v − v⁻¹` cancelled in `ℤ[T;T⁻¹]`, which has no zero
    divisors. -/
theorem rjNumer_eq (u : Aˣ) {N : ℕ} (hN : 1 ≤ N) :
    rjNumer u N = qIntU (u ^ 2) N * habiroSum u N := by
  have h0 : bal (univT ^ 2) 1 ≠ 0 := by
    intro h
    have h1 : (T 2 : LaurentPolynomial ℤ) = T (-2) := by
      have h2 := sub_eq_zero.1 h
      rw [pow_one] at h2
      have h3 : ((univT ^ 2 : (LaurentPolynomial ℤ)ˣ) : LaurentPolynomial ℤ) = T 2 := by
        rw [Units.val_pow_eq_pow_val]; exact (T_pow 1 2).trans (by norm_num)
      have h4 : (((univT ^ 2)⁻¹ : (LaurentPolynomial ℤ)ˣ) : LaurentPolynomial ℤ) = T (-2) :=
        Units.inv_eq_of_mul_eq_one_right (by rw [h3, ← T_add]; norm_num [T_zero])
      rwa [h3, h4] at h2
    have h5 : (T 4 : LaurentPolynomial ℤ) = T 0 := by
      have := congrArg (· * (T 2 : LaurentPolynomial ℤ)) h1
      simpa only [← T_add, show (2 : ℤ) + 2 = 4 by norm_num, show (-2 : ℤ) + 2 = 0 by norm_num]
        using this
    exact T_ne_T_zero (by norm_num) h5
  have key : rjNumer univT N = qIntU (univT ^ 2) N * habiroSum univT N := by
    apply mul_left_cancel₀ h0
    rw [bal_one_mul_rjNumer, cleared_universal hN, ← mul_assoc, bal_one_mul_qIntU]
    rfl
  set ψ := LaurentPolynomial.eval₂ (Int.castRingHom A) u
  have hU : Units.map (ψ : LaurentPolynomial ℤ →* A) univT = u := by
    ext
    change ψ (T 1) = (u : A)
    rw [eval₂_T, zpow_one]
  rw [← hU, ← map_pow, ← rjNumer_map, ← habiroSum_map, ← qIntU_map, key, map_mul]

/-- **The coloured Jones polynomial of the trefoil in a commutative ring:** wherever `[N]_v` is
    a unit, the Rosso–Jones quotient is Habiro's sum. No other denominator occurs. -/
theorem rossoJones_eq_habiroSum (u : Aˣ) {N : ℕ} (hN : 1 ≤ N) (h : IsUnit (qIntU (u ^ 2) N)) :
    rjNumer u N * Ring.inverse (qIntU (u ^ 2) N) = habiroSum u N := by
  rw [rjNumer_eq u hN, mul_right_comm, Ring.mul_inverse_cancel _ h, one_mul]

end QuantumInteger

section Corollary

variable {K : Type*} [Field K]

/-- **Sharpened field form.** The Rosso–Jones tower of the trefoil equals Habiro's
    cyclotomic polynomial at colour `N` as soon as `w⁴ ≠ 1` and `w^{4N} ≠ 1` — the
    two denominators actually divided by. The earlier statement
    (`coloredJonesTrefoil_eq_coloredJonesAt`) asked that `w⁴` be no root of unity at all. -/
theorem coloredJonesTrefoil_eq_coloredJonesAt' {w : K} (hw : w ≠ 0) (h4 : w ^ 4 ≠ 1)
    {N : ℕ} (hN : 1 ≤ N) (hN4 : (w ^ 4) ^ N ≠ 1) :
    coloredJonesTrefoil w N = coloredJonesAt (w ^ 4) (w ^ 4)⁻¹ (trefoilCoeff (w ^ 4)) N := by
  have hqN := qIntBal_ne_zero hw h4 hN4
  have h := cleared (Units.mk0 w hw) hN
  rw [numer_mk0 hw h4, rhs_mk0 hw h4, mul_assoc] at h
  have h' := mul_left_cancel₀ (d_ne_zero hw h4) h
  rw [coloredJonesTrefoil_eq_div, h', mul_div_cancel_left₀ _ hqN]

end Corollary

end QCalculus.HabiroTrefoilUniversal

