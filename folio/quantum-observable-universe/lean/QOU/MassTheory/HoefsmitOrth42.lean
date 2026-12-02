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
# Algebraic Hoefsmit Seminormal Weights & Symmetric Quadratic Block (`[Field K]`, `0` `Real.sqrt`)

-- Ref: [hoefsmit1974] P. N. Hoefsmit, *Representations of Hecke algebras of finite groups with
--   BN-pairs of classical type*, Ph.D. thesis, Univ. British Columbia (1974), §2.2.

Pure `[Field K]` and strict-ordered-field formalisation (`0` `ℝ`/`ℂ` imports, `0` `Real.sqrt`,
`0 sorry`) of Hoefsmit's axial-distance weights:

* `hAField ρ q = (q - q⁻¹) / (1 - q^{-2ρ})`, `hA'Field ρ q = (q - q⁻¹) / (1 - q^{2ρ})`, and
  the rational squared off-diagonal weight `hBSqField ρ q = hAField ρ q * hA'Field ρ q + 1`.
* `hAField_add_hA'Field`: `hAField ρ q + hA'Field ρ q = q - q⁻¹` for `q ≠ 0` and `q^{2ρ} ≠ 1`.
* `hoefsmitBlock_quadratic_and_intertwine`: over **any `[CommRing R]`** and any root `b : R`
  satisfying `b² = a * a' + 1` with `a + a' = h`, the `2 × 2` symmetric Hoefsmit matrix
  `!![a, b; b, a']` satisfies the Hecke quadratic relation `H² = h • H + 1` and intertwines
  Young's rational seminormal block `!![a, 1; a a' + 1, a']` via `diag(b, 1)`.
* `hBSqField_m2_pos`, `hBSqField_m3_pos`, `hBSqField_m4_pos`: strict positivity `0 < hBSqField ρ q`
  at the `(4,2)` axial distances `ρ = -2, -3, -4` over any strict ordered field `K` (`1 < q`).

The `Real.sqrt` instantiation on `(4,2)` lives behind
`QOU/Transcendental/MassTheory/HoefsmitOrth42Real.lean`.
-/

set_option autoImplicit false

namespace QOU.Mass.HoefsmitAlgebraic

/-- Hoefsmit's diagonal entry `a = (q - q⁻¹) / (1 - q^{-2ρ})` over any field `K`. -/
def hAField {K : Type*} [Field K] (ρ : ℤ) (q : K) : K :=
  (q - q⁻¹) / (1 - q ^ (-2 * ρ))

/-- Hoefsmit's paired diagonal entry `a' = (q - q⁻¹) / (1 - q^{2ρ})` over any field `K`. -/
def hA'Field {K : Type*} [Field K] (ρ : ℤ) (q : K) : K :=
  (q - q⁻¹) / (1 - q ^ (2 * ρ))

/-- Hoefsmit's rational squared off-diagonal weight `b² = a a' + 1` over any field `K`. -/
def hBSqField {K : Type*} [Field K] (ρ : ℤ) (q : K) : K :=
  hAField ρ q * hA'Field ρ q + 1

/-- Trace identity `a + a' = q - q⁻¹` over any field `K` (`q ≠ 0`, `1 - q^{2ρ} ≠ 0`). -/
theorem hAField_add_hA'Field {K : Type*} [Field K] (ρ : ℤ) {q : K}
    (hq0 : q ≠ 0) (hρ : 1 - q ^ (2 * ρ) ≠ 0) :
    hAField ρ q + hA'Field ρ q = q - q⁻¹ := by
  unfold hAField hA'Field
  rw [show -2 * ρ = -(2 * ρ) by ring, zpow_neg]
  set u : K := q ^ (2 * ρ)
  have hu0 : u ≠ 0 := zpow_ne_zero (2 * ρ) hq0
  have hu1 : 1 - u ≠ 0 := hρ
  have hm : 1 - u⁻¹ ≠ 0 := by
    intro h0
    exact hu1 (by
      have h1 : u⁻¹ = 1 := (sub_eq_zero.mp h0).symm
      rw [inv_eq_one.mp h1, sub_self])
  rw [div_add_div _ _ hm hu1, div_eq_iff (mul_ne_zero hm hu1)]
  field_simp [hq0, hu0]
  ring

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
ordered field `K`. -/
theorem hBSqField_m2_pos {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq : 1 < q) :
    hBSqField (-2) q = (q ^ 2 - q + 1) * (q ^ 2 + q + 1) / (q ^ 2 + 1) ^ 2 ∧
      0 < hBSqField (-2) q := by
  have hq0 : q ≠ 0 := by positivity
  have hq4 : (1 : K) < q ^ 4 := one_lt_pow₀ hq (by decide : 4 ≠ 0)
  have hm4 : 1 - q ^ 4 ≠ 0 := by linarith
  have hp4 : 1 - (q ^ 4)⁻¹ ≠ 0 := by have := inv_lt_one_of_one_lt₀ hq4; linarith
  have hf1 : 0 < q ^ 2 - q + 1 := by nlinarith [sq_nonneg (q - 1)]
  have hf2 : 0 < q ^ 2 + q + 1 := by positivity
  have hf3 : 0 < (q ^ 2 + 1) ^ 2 := by positivity
  have hd : q ^ 2 + 1 ≠ 0 := by positivity
  have ha : hAField (-2) q = -1 / (q * (q ^ 2 + 1)) := by
    unfold hAField
    rw [show (-2 : ℤ) * (-2) = (4 : ℕ) by norm_num, zpow_natCast,
      div_eq_div_iff hm4 (mul_ne_zero hq0 hd)]
    field_simp [hq0]
    ring
  have ha' : hA'Field (-2) q = q ^ 3 / (q ^ 2 + 1) := by
    unfold hA'Field
    rw [show (2 : ℤ) * (-2) = -(4 : ℕ) by norm_num, zpow_neg, zpow_natCast,
      div_eq_div_iff hp4 hd]
    field_simp [hq0]
    ring
  have heq : hBSqField (-2) q = (q ^ 2 - q + 1) * (q ^ 2 + q + 1) / (q ^ 2 + 1) ^ 2 := by
    unfold hBSqField
    have hden0 : (q * (q ^ 2 + 1)) * (q ^ 2 + 1) ≠ 0 := mul_ne_zero (mul_ne_zero hq0 hd) hd
    rw [ha, ha', div_mul_div_comm, add_comm, one_add_div hden0, div_eq_div_iff hden0 hf3.ne']
    ring
  exact ⟨heq, heq ▸ div_pos (mul_pos hf1 hf2) hf3⟩

/-- Exact cyclotomic formula & strict positivity of `hBSqField (-3) q` for `1 < q` over any strict
ordered field `K`. -/
theorem hBSqField_m3_pos {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq : 1 < q) :
    hBSqField (-3) q =
        (q ^ 2 + 1) ^ 2 * (q ^ 4 + 1) / ((q ^ 2 - q + 1) ^ 2 * (q ^ 2 + q + 1) ^ 2) ∧
      0 < hBSqField (-3) q := by
  have hq0 : q ≠ 0 := by positivity
  have hq6 : (1 : K) < q ^ 6 := one_lt_pow₀ hq (by decide : 6 ≠ 0)
  have hm6 : 1 - q ^ 6 ≠ 0 := by linarith
  have hp6 : 1 - (q ^ 6)⁻¹ ≠ 0 := by have := inv_lt_one_of_one_lt₀ hq6; linarith
  have hf1 : 0 < q ^ 2 - q + 1 := by nlinarith [sq_nonneg (q - 1)]
  have hf2 : 0 < q ^ 2 + q + 1 := by positivity
  have hnum : 0 < (q ^ 2 + 1) ^ 2 * (q ^ 4 + 1) := by positivity
  have hden : 0 < (q ^ 2 - q + 1) ^ 2 * (q ^ 2 + q + 1) ^ 2 := by positivity
  have hd3 : (q ^ 2 - q + 1) * (q ^ 2 + q + 1) ≠ 0 := mul_ne_zero hf1.ne' hf2.ne'
  have ha : hAField (-3) q = -1 / (q * ((q ^ 2 - q + 1) * (q ^ 2 + q + 1))) := by
    unfold hAField
    rw [show (-2 : ℤ) * (-3) = (6 : ℕ) by norm_num, zpow_natCast,
      div_eq_div_iff hm6 (mul_ne_zero hq0 hd3)]
    field_simp [hq0]
    ring
  have ha' : hA'Field (-3) q = q ^ 5 / ((q ^ 2 - q + 1) * (q ^ 2 + q + 1)) := by
    unfold hA'Field
    rw [show (2 : ℤ) * (-3) = -(6 : ℕ) by norm_num, zpow_neg, zpow_natCast,
      div_eq_div_iff hp6 hd3]
    field_simp [hq0]
    ring
  have heq : hBSqField (-3) q =
      (q ^ 2 + 1) ^ 2 * (q ^ 4 + 1) / ((q ^ 2 - q + 1) ^ 2 * (q ^ 2 + q + 1) ^ 2) := by
    unfold hBSqField
    have hden0 : (q * ((q ^ 2 - q + 1) * (q ^ 2 + q + 1))) *
        ((q ^ 2 - q + 1) * (q ^ 2 + q + 1)) ≠ 0 :=
      mul_ne_zero (mul_ne_zero hq0 hd3) hd3
    rw [ha, ha', div_mul_div_comm, add_comm, one_add_div hden0, div_eq_div_iff hden0 hden.ne']
    ring
  exact ⟨heq, heq ▸ div_pos hnum hden⟩

/-- Exact cyclotomic formula & strict positivity of `hBSqField (-4) q` for `1 < q` over any strict
ordered field `K`. -/
theorem hBSqField_m4_pos {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq : 1 < q) :
    hBSqField (-4) q =
        (q ^ 2 - q + 1) * (q ^ 2 + q + 1) * (q ^ 4 - q ^ 3 + q ^ 2 - q + 1) *
          (q ^ 4 + q ^ 3 + q ^ 2 + q + 1) / ((q ^ 2 + 1) ^ 2 * (q ^ 4 + 1) ^ 2) ∧
      0 < hBSqField (-4) q := by
  have hq0 : q ≠ 0 := by positivity
  have hq8 : (1 : K) < q ^ 8 := one_lt_pow₀ hq (by decide : 8 ≠ 0)
  have hm8 : 1 - q ^ 8 ≠ 0 := by linarith
  have hp8 : 1 - (q ^ 8)⁻¹ ≠ 0 := by have := inv_lt_one_of_one_lt₀ hq8; linarith
  have hf1 : 0 < q ^ 2 - q + 1 := by nlinarith [sq_nonneg (q - 1)]
  have hf2 : 0 < q ^ 2 + q + 1 := by positivity
  have hf3 : 0 < q ^ 4 - q ^ 3 + q ^ 2 - q + 1 := by
    nlinarith [mul_pos (show (0 : K) < q ^ 3 by positivity) (show (0 : K) < q - 1 by linarith),
      sq_nonneg (q - 1)]
  have hf4 : 0 < q ^ 4 + q ^ 3 + q ^ 2 + q + 1 := by positivity
  have hden : 0 < (q ^ 2 + 1) ^ 2 * (q ^ 4 + 1) ^ 2 := by positivity
  have hd4 : (q ^ 2 + 1) * (q ^ 4 + 1) ≠ 0 := by positivity
  have ha : hAField (-4) q = -1 / (q * ((q ^ 2 + 1) * (q ^ 4 + 1))) := by
    unfold hAField
    rw [show (-2 : ℤ) * (-4) = (8 : ℕ) by norm_num, zpow_natCast,
      div_eq_div_iff hm8 (mul_ne_zero hq0 hd4)]
    field_simp [hq0]
    ring
  have ha' : hA'Field (-4) q = q ^ 7 / ((q ^ 2 + 1) * (q ^ 4 + 1)) := by
    unfold hA'Field
    rw [show (2 : ℤ) * (-4) = -(8 : ℕ) by norm_num, zpow_neg, zpow_natCast,
      div_eq_div_iff hp8 hd4]
    field_simp [hq0]
    ring
  have heq : hBSqField (-4) q =
      (q ^ 2 - q + 1) * (q ^ 2 + q + 1) * (q ^ 4 - q ^ 3 + q ^ 2 - q + 1) *
        (q ^ 4 + q ^ 3 + q ^ 2 + q + 1) / ((q ^ 2 + 1) ^ 2 * (q ^ 4 + 1) ^ 2) := by
    unfold hBSqField
    have hden0 : (q * ((q ^ 2 + 1) * (q ^ 4 + 1))) * ((q ^ 2 + 1) * (q ^ 4 + 1)) ≠ 0 :=
      mul_ne_zero (mul_ne_zero hq0 hd4) hd4
    rw [ha, ha', div_mul_div_comm, add_comm, one_add_div hden0, div_eq_div_iff hden0 hden.ne']
    ring
  exact ⟨heq, heq ▸ div_pos (mul_pos (mul_pos (mul_pos hf1 hf2) hf3) hf4) hden⟩

end QOU.Mass.HoefsmitAlgebraic
