import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Algebraic Hoefsmit Seminormal Weights & Symmetric Quadratic Block (`[CommRing K]`, `0` `Real.sqrt`)

-- Ref: [hoefsmit1974] P. N. Hoefsmit, *Representations of Hecke algebras of finite groups with
--   BN-pairs of classical type*, Ph.D. thesis, Univ. British Columbia (1974), §2.2.

Commutative-ring (`q : Kˣ`, `Ring.inverse` for division) and strict-ordered-ring formalisation
(`0` `ℝ`/`ℂ` imports, `0` `Real.sqrt`, `0 sorry`) of Hoefsmit's axial-distance weights; over a
field every unit hypothesis below is the old nonvanishing one:

* `hAField ρ q = (q - q⁻¹) / (1 - q^{-2ρ})`, `hA'Field ρ q = (q - q⁻¹) / (1 - q^{2ρ})`, and
  the rational squared off-diagonal weight `hBSqField ρ q = hAField ρ q * hA'Field ρ q + 1`.
* `hAField_add_hA'Field`: `hAField ρ q + hA'Field ρ q = q - q⁻¹` when `1 - q^{2ρ}` is a unit.
* `hoefsmitBlock_quadratic_and_intertwine`: over **any `[CommRing R]`** and any root `b : R`
  satisfying `b² = a * a' + 1` with `a + a' = h`, the `2 × 2` symmetric Hoefsmit matrix
  `!![a, b; b, a']` satisfies the Hecke quadratic relation `H² = h • H + 1` and intertwines
  Young's rational seminormal block `!![a, 1; a a' + 1, a']` via `diag(b, 1)`.
* `hBSqField_m2_pos`, `hBSqField_m3_pos`, `hBSqField_m4_pos`: strict positivity `0 < hBSqField ρ q`
  at the `(4,2)` axial distances `ρ = -2, -3, -4` over any strict ordered comm ring `K` (`1 < q`,
  `1 - q^{-2ρ}` a unit).

The orthogonal form on `(4,2)` with `b = √|aa′ + 1|` lives in `QOU/Core/HeckeBlockHoefsmitOrth42.lean`,
over any ordered field with square roots of nonnegatives (`QOU.Core.EuclideanSqrt`).
-/

set_option autoImplicit false

namespace QOU.Mass.HoefsmitAlgebraic

/-- Hoefsmit's diagonal entry `a = (q - q⁻¹) / (1 - q^{-2ρ})` (`q` a unit; `Ring.inverse`). -/
noncomputable def hAField {K : Type*} [CommRing K] (ρ : ℤ) (q : Kˣ) : K :=
  ((q : K) - ↑q⁻¹) * Ring.inverse (1 - ((q ^ (-2 * ρ) : Kˣ) : K))

/-- Hoefsmit's paired diagonal entry `a' = (q - q⁻¹) / (1 - q^{2ρ})` (`Ring.inverse`). -/
noncomputable def hA'Field {K : Type*} [CommRing K] (ρ : ℤ) (q : Kˣ) : K :=
  ((q : K) - ↑q⁻¹) * Ring.inverse (1 - ((q ^ (2 * ρ) : Kˣ) : K))

/-- Hoefsmit's rational squared off-diagonal weight `b² = a a' + 1`. -/
noncomputable def hBSqField {K : Type*} [CommRing K] (ρ : ℤ) (q : Kˣ) : K :=
  hAField ρ q * hA'Field ρ q + 1

/-- `(1 - v⁻¹)⁻¹ = -v (1 - v)⁻¹` for a unit `v`, unconditionally (both sides are `0` when
`1 - v` is not a unit). -/
private theorem inverse_one_sub_inv {K : Type*} [CommRing K] (v : Kˣ) :
    Ring.inverse (1 - (↑v⁻¹ : K)) = -(v : K) * Ring.inverse (1 - (v : K)) := by
  have e : (v : K) * ↑v⁻¹ = 1 := v.mul_inv
  have h1 : (1 : K) - ↑v⁻¹ = (1 - (v : K)) * ↑(-v⁻¹) := by
    rw [Units.val_neg]; linear_combination (-1 : K) * e
  rw [h1, Ring.mul_inverse_rev, Ring.inverse_unit, inv_neg, inv_inv, Units.val_neg]

/-- Trace identity `a + a' = q - q⁻¹` (`1 - q^{2ρ}` a unit). -/
theorem hAField_add_hA'Field {K : Type*} [CommRing K] (ρ : ℤ) (q : Kˣ)
    (hρ : IsUnit (1 - ((q ^ (2 * ρ) : Kˣ) : K))) :
    hAField ρ q + hA'Field ρ q = (q : K) - ↑q⁻¹ := by
  unfold hAField hA'Field
  rw [show -2 * ρ = -(2 * ρ) by ring, zpow_neg, inverse_one_sub_inv]
  have e := Ring.mul_inverse_cancel _ hρ
  linear_combination ((q : K) - ↑q⁻¹) * e

/-- For `ρ = -n`: `b² = 1 - (q - q⁻¹)² q^{2n} ((1 - q^{2n})⁻¹)²`. -/
private theorem hBSqField_neg_nat {K : Type*} [CommRing K] (n : ℕ) (q : Kˣ) :
    hBSqField (-(n : ℤ)) q =
      ((q : K) - ↑q⁻¹) * Ring.inverse (1 - (q : K) ^ (2 * n)) *
        (((q : K) - ↑q⁻¹) * (-((q : K) ^ (2 * n)) * Ring.inverse (1 - (q : K) ^ (2 * n)))) + 1 := by
  unfold hBSqField hAField hA'Field
  rw [show -2 * -(n : ℤ) = ((2 * n : ℕ) : ℤ) by push_cast; ring,
    show 2 * -(n : ℤ) = -((2 * n : ℕ) : ℤ) by push_cast; ring, zpow_neg, zpow_natCast,
    inverse_one_sub_inv, Units.val_pow_eq_pow_val]

/-- `0 < x⁻¹` for a positive unit `x` of a strict ordered comm ring. -/
private theorem inverse_pos_of_isUnit {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] {x : K} (hx : 0 < x) (hu : IsUnit x) : 0 < Ring.inverse x := by
  have e := Ring.mul_inverse_cancel x hu
  by_contra h
  push_neg at h
  nlinarith

/-- Cleared form of `b²` at `ρ = -n`: if `(q² - 1)² D = (1 - q^{2n})²` and `N = D - q^{2n-2}`
then `b² · D = N` (`1 - q^{2n}` a unit). -/
private theorem hBSqField_neg_nat_mul {K : Type*} [CommRing K] (n : ℕ) (q : Kˣ)
    (h : IsUnit (1 - (q : K) ^ (2 * (n + 1)))) (D N : K)
    (hD : ((q : K) ^ 2 - 1) ^ 2 * D = (1 - (q : K) ^ (2 * (n + 1))) ^ 2)
    (hN : N = D - (q : K) ^ (2 * n)) :
    hBSqField (-((n + 1 : ℕ) : ℤ)) q * D = N := by
  rw [hBSqField_neg_nat, hN]
  have hqu : (q : K) * ↑q⁻¹ = 1 := q.mul_inv
  have hJ := Ring.mul_inverse_cancel _ h
  have hk : (q : K) ^ (2 * (n + 1)) = (q : K) ^ (2 * n) * (q : K) ^ 2 := by ring
  rw [hk] at hJ hD ⊢
  generalize Ring.inverse (1 - (q : K) ^ (2 * n) * (q : K) ^ 2) = J at *
  have hsq : ((q : K) ^ 2 - 1) ^ 2 * D * J ^ 2 = 1 := by
    rw [hD]; linear_combination ((1 - (q : K) ^ (2 * n) * (q : K) ^ 2) * J + 1) * hJ
  generalize (q : K) ^ (2 * n) = P at *
  generalize (↑q⁻¹ : K) = u at *
  linear_combination (-P) * hsq + J ^ 2 * D * P * (2 * (q : K) ^ 2 - (q : K) * u - 1) * hqu

/-- From `b² · D = N` with `D` a unit: `b² = N · D⁻¹`. -/
private theorem eq_mul_inverse_of_mul_eq {K : Type*} [CommRing K] {b D N : K} (hu : IsUnit D)
    (h : b * D = N) : b = N * Ring.inverse D := by
  rw [← h, mul_assoc, Ring.mul_inverse_cancel _ hu, mul_one]

/-- Symmetric `2 × 2` Hoefsmit block `!![a, b; b, a']` for any root `b` of `b² = a a' + 1`. -/
def hoefsmitBlock {R : Type*} [CommRing R] (a a' b : R) : Matrix (Fin 2) (Fin 2) R :=
  !![a, b; b, a']

/-- Young's rational `2 × 2` seminormal block `!![a, 1; s, a']` (`s = a a' + 1`). -/
def youngBlock {R : Type*} [CommRing R] (a a' s : R) : Matrix (Fin 2) (Fin 2) R :=
  !![a, 1; s, a']

/-- **Algebraic `2 × 2` Hoefsmit Quadratic & Intertwining Theorem (`[CommRing R]`, `0` `sqrt`):**
Whenever `a + a' = h` and `b² = a a' + 1`, `H = hoefsmitBlock a a' b` is symmetric, satisfies the
Hecke quadratic relation `H² = h • H + 1`, and satisfies
`diag(b, 1) * youngBlock a a' (a a' + 1) = H * diag(b, 1)`. -/
theorem hoefsmitBlock_quadratic_and_intertwine {R : Type*} [CommRing R]
    {a a' b h : R} (htr : a + a' = h) (hb2 : b ^ 2 = a * a' + 1) :
    (hoefsmitBlock a a' b).transpose = hoefsmitBlock a a' b ∧
      hoefsmitBlock a a' b ^ 2 = h • hoefsmitBlock a a' b + 1 ∧
      Matrix.diagonal ![b, 1] * youngBlock a a' (a * a' + 1) =
        hoefsmitBlock a a' b * Matrix.diagonal ![b, 1] := by
  refine ⟨?_, ?_, ?_⟩
  · ext i j; fin_cases i <;> fin_cases j <;> rfl
  · rw [sq]
    ext i j; fin_cases i <;> fin_cases j
    · simp [hoefsmitBlock, Matrix.mul_apply, Fin.sum_univ_two]
      linear_combination a * htr + hb2
    · simp [hoefsmitBlock, Matrix.mul_apply, Fin.sum_univ_two]
      linear_combination b * htr
    · simp [hoefsmitBlock, Matrix.mul_apply, Fin.sum_univ_two]
      linear_combination b * htr
    · simp [hoefsmitBlock, Matrix.mul_apply, Fin.sum_univ_two]
      linear_combination a' * htr + hb2
  · ext i j; fin_cases i <;> fin_cases j
    · simp [hoefsmitBlock, youngBlock, Matrix.mul_apply, Matrix.diagonal]; ring
    · simp [hoefsmitBlock, youngBlock, Matrix.mul_apply, Matrix.diagonal]
    · simp [hoefsmitBlock, youngBlock, Matrix.mul_apply, Matrix.diagonal]
      linear_combination -hb2
    · simp [hoefsmitBlock, youngBlock, Matrix.mul_apply, Matrix.diagonal]

/-- Exact cyclotomic formula & strict positivity of `hBSqField (-2) q` for `1 < q` over any strict
ordered comm ring `K` (`1 - q⁴` a unit; automatic over a field). -/
theorem hBSqField_m2_pos {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q : Kˣ) (hq : 1 < (q : K)) (h4 : IsUnit (1 - (q : K) ^ 4)) :
    hBSqField (-2) q =
        ((q : K) ^ 2 - q + 1) * ((q : K) ^ 2 + q + 1) * Ring.inverse (((q : K) ^ 2 + 1) ^ 2) ∧
      0 < hBSqField (-2) q := by
  have hD : IsUnit (((q : K) ^ 2 + 1) ^ 2) := by
    have h : (1 : K) - (q : K) ^ 4 = (1 - (q : K) ^ 2) * ((q : K) ^ 2 + 1) := by ring
    exact (isUnit_of_mul_isUnit_right (h ▸ h4)).pow 2
  have hc := hBSqField_neg_nat_mul 1 q (by simpa using h4) (((q : K) ^ 2 + 1) ^ 2)
    (((q : K) ^ 2 - q + 1) * ((q : K) ^ 2 + q + 1)) (by ring) (by ring)
  have heq := eq_mul_inverse_of_mul_eq hD hc
  refine ⟨by simpa using heq, ?_⟩
  have h1 : (0 : K) < q := by linarith
  have hf1 : (0 : K) < (q : K) ^ 2 - q + 1 := by nlinarith [sq_nonneg ((q : K) - 1)]
  have hf2 : (0 : K) < (q : K) ^ 2 + q + 1 := by positivity
  have hd : (0 : K) < ((q : K) ^ 2 + 1) ^ 2 := by positivity
  rw [show (-2 : ℤ) = -((1 + 1 : ℕ) : ℤ) by norm_num, heq]
  exact mul_pos (mul_pos hf1 hf2) (inverse_pos_of_isUnit hd hD)

/-- Exact cyclotomic formula & strict positivity of `hBSqField (-3) q` for `1 < q` over any strict
ordered comm ring `K` (`1 - q⁶` a unit; automatic over a field). -/
theorem hBSqField_m3_pos {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q : Kˣ) (hq : 1 < (q : K)) (h6 : IsUnit (1 - (q : K) ^ 6)) :
    hBSqField (-3) q =
        ((q : K) ^ 2 + 1) ^ 2 * ((q : K) ^ 4 + 1) *
          Ring.inverse (((q : K) ^ 2 - q + 1) ^ 2 * ((q : K) ^ 2 + q + 1) ^ 2) ∧
      0 < hBSqField (-3) q := by
  have hD : IsUnit (((q : K) ^ 2 - q + 1) ^ 2 * ((q : K) ^ 2 + q + 1) ^ 2) := by
    have h : (1 : K) - (q : K) ^ 6 =
        (1 - (q : K) ^ 2) * (((q : K) ^ 2 - q + 1) * ((q : K) ^ 2 + q + 1)) := by ring
    have := (isUnit_of_mul_isUnit_right (h ▸ h6)).pow 2
    rwa [mul_pow] at this
  have hc := hBSqField_neg_nat_mul 2 q (by simpa using h6)
    (((q : K) ^ 2 - q + 1) ^ 2 * ((q : K) ^ 2 + q + 1) ^ 2)
    (((q : K) ^ 2 + 1) ^ 2 * ((q : K) ^ 4 + 1)) (by ring) (by ring)
  have heq := eq_mul_inverse_of_mul_eq hD hc
  refine ⟨by simpa using heq, ?_⟩
  have h1 : (0 : K) < q := by linarith
  have hf1 : (0 : K) < (q : K) ^ 2 - q + 1 := by nlinarith [sq_nonneg ((q : K) - 1)]
  have hf2 : (0 : K) < (q : K) ^ 2 + q + 1 := by positivity
  have hd : (0 : K) < ((q : K) ^ 2 - q + 1) ^ 2 * ((q : K) ^ 2 + q + 1) ^ 2 := by positivity
  have hn : (0 : K) < ((q : K) ^ 2 + 1) ^ 2 * ((q : K) ^ 4 + 1) := by positivity
  rw [show (-3 : ℤ) = -((2 + 1 : ℕ) : ℤ) by norm_num, heq]
  exact mul_pos hn (inverse_pos_of_isUnit hd hD)

/-- Exact cyclotomic formula & strict positivity of `hBSqField (-4) q` for `1 < q` over any strict
ordered comm ring `K` (`1 - q⁸` a unit; automatic over a field). -/
theorem hBSqField_m4_pos {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q : Kˣ) (hq : 1 < (q : K)) (h8 : IsUnit (1 - (q : K) ^ 8)) :
    hBSqField (-4) q =
        ((q : K) ^ 2 - q + 1) * ((q : K) ^ 2 + q + 1) * ((q : K) ^ 4 - q ^ 3 + q ^ 2 - q + 1) *
          ((q : K) ^ 4 + q ^ 3 + q ^ 2 + q + 1) *
            Ring.inverse (((q : K) ^ 2 + 1) ^ 2 * ((q : K) ^ 4 + 1) ^ 2) ∧
      0 < hBSqField (-4) q := by
  have hD : IsUnit (((q : K) ^ 2 + 1) ^ 2 * ((q : K) ^ 4 + 1) ^ 2) := by
    have h : (1 : K) - (q : K) ^ 8 =
        (1 - (q : K) ^ 2) * (((q : K) ^ 2 + 1) * ((q : K) ^ 4 + 1)) := by ring
    have := (isUnit_of_mul_isUnit_right (h ▸ h8)).pow 2
    rwa [mul_pow] at this
  have hc := hBSqField_neg_nat_mul 3 q (by simpa using h8)
    (((q : K) ^ 2 + 1) ^ 2 * ((q : K) ^ 4 + 1) ^ 2)
    (((q : K) ^ 2 - q + 1) * ((q : K) ^ 2 + q + 1) * ((q : K) ^ 4 - q ^ 3 + q ^ 2 - q + 1) *
      ((q : K) ^ 4 + q ^ 3 + q ^ 2 + q + 1)) (by ring) (by ring)
  have heq := eq_mul_inverse_of_mul_eq hD hc
  refine ⟨by simpa using heq, ?_⟩
  have h1 : (0 : K) < q := by linarith
  have hf1 : (0 : K) < (q : K) ^ 2 - q + 1 := by nlinarith [sq_nonneg ((q : K) - 1)]
  have hf2 : (0 : K) < (q : K) ^ 2 + q + 1 := by positivity
  have hf3 : (0 : K) < (q : K) ^ 4 - q ^ 3 + q ^ 2 - q + 1 := by
    nlinarith [mul_pos (show (0 : K) < (q : K) ^ 3 by positivity)
      (show (0 : K) < (q : K) - 1 by linarith), sq_nonneg ((q : K) - 1)]
  have hf4 : (0 : K) < (q : K) ^ 4 + q ^ 3 + q ^ 2 + q + 1 := by positivity
  have hd : (0 : K) < ((q : K) ^ 2 + 1) ^ 2 * ((q : K) ^ 4 + 1) ^ 2 := by positivity
  rw [show (-4 : ℤ) = -((3 + 1 : ℕ) : ℤ) by norm_num, heq]
  exact mul_pos (mul_pos (mul_pos (mul_pos hf1 hf2) hf3) hf4) (inverse_pos_of_isUnit hd hD)

end QOU.Mass.HoefsmitAlgebraic
