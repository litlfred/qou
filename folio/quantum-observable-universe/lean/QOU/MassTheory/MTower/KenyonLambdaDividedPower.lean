import Mathlib.RingTheory.AdjoinRoot
import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.LinearCombination
import MathlibExt.HasseSchmidtAndQDividedPowerRMatrix

/-!
# The Kenyon angle in divided powers: the eigenvalue `λ` as a generator over a commutative ring

Front F8 (epic `qou-mfx2`), owner 2026-11-30: *"Kenyon's tan θ as an actual element ... can we
restate like w/ q-dividied powers?"* and *"categoical R is not real #'s ... just comm ring"*. Corpus
copy of the probe `computations/probes/mtower/f8_commring_spectra.lean` (PR #10527), the part the
paper cites.

For the braid letter `V = σ₁σ₂⁻¹` in the `(2,1)` block, `tr V = t = −(1 + h²) = −q⁻²Φ₁₂(q)`
(`trace_phi12`), `Φ₁₂(q) = q⁴ − q² + 1`. Its eigenvalue `λ` is the generator of the monic quadratic
algebra `R[λ]/(λ² − tλ + 1)` (no field). There:
* `λμ = 1` for `μ = t − λ`, and `h_λ = λ − μ` has `h_λ² = t² − 4` (`lam_mul_mu`, `hlam_sq`);
* the `λ`-integers come from integer polynomials in `t` (`lamIntPoly`, `lamInt_spec`), and the balanced
  ones are the corpus `q`-integers at `q = λ²` (`lamInt_balanced`), so `λ`-divided powers are a
  `QDividedPowerFamily` at `λ²`, with no division by `[n]_λ!`; at `t = 2` they are the ordinary
  integers (`lamInt_two`);
* Kenyon's weight is the Cayley transform, in cleared form `t(λ² − 1) = h_λ(λ² + 1)`
  (`cayley_cleared`); `i·tan θ = h_λ/t` costs exactly the inverse of `Φ₁₂(q)`.

No sorry, no `Coev`, no empirical value.
-/

set_option autoImplicit false

namespace QOU.MTower.KenyonLambdaDividedPower

open Polynomial

/-- `tr V = −(1 + h²) = −q⁻²Φ₁₂(q)` for `q q⁻¹ = 1`. -/
theorem trace_phi12 {R : Type*} [CommRing R] {q qi : R} (h : q * qi = 1) :
    -(1 + (q - qi) ^ 2) = -(qi ^ 2 * (q ^ 4 - q ^ 2 + 1)) := by
  linear_combination (q ^ 3 * qi + q ^ 2 - q * qi + 1) * h

/-! ## The eigenvalue algebra over a commutative ring -/

section Lambda

variable {R : Type*} [CommRing R] (t : R)

/-- `R[λ]/(λ² − tλ + 1)`: monic, so no field is needed. -/
abbrev LamAlg := AdjoinRoot (X ^ 2 - C t * X + 1 : R[X])

noncomputable def lam : LamAlg t := AdjoinRoot.root _
noncomputable def mu : LamAlg t := algebraMap R (LamAlg t) t - lam t

theorem lam_sq : lam t ^ 2 = algebraMap R (LamAlg t) t * lam t - 1 := by
  have h := AdjoinRoot.eval₂_root (X ^ 2 - C t * X + 1 : R[X])
  simp only [eval₂_add, eval₂_sub, eval₂_mul, eval₂_pow, eval₂_X, eval₂_C, eval₂_one] at h
  rw [lam, AdjoinRoot.algebraMap_eq]
  linear_combination h

theorem lam_mul_mu : lam t * mu t = 1 := by
  have h := lam_sq t
  simp only [mu]
  linear_combination -h

theorem hlam_sq : (lam t - mu t) ^ 2 = algebraMap R (LamAlg t) (t ^ 2 - 4) := by
  have h := lam_sq t
  simp only [mu, map_sub, map_pow, map_ofNat]
  linear_combination 4 * h

/-- `λ`-integers as integer polynomials in `t`. -/
noncomputable def lamIntPoly : ℕ → ℤ[X]
  | 0 => 0
  | 1 => 1
  | n + 2 => X * lamIntPoly (n + 1) - lamIntPoly n

noncomputable def lamInt (n : ℕ) : R := aeval t (lamIntPoly n)

theorem lamInt_spec (n : ℕ) :
    (lam t - mu t) * algebraMap R (LamAlg t) (lamInt t n) = lam t ^ n - mu t ^ n := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    match n, ih with
    | 0, _ => simp [lamInt, lamIntPoly]
    | 1, _ => simp [lamInt, lamIntPoly]
    | n + 2, ih =>
      have h1 := ih (n + 1) (by omega)
      have h0 := ih n (by omega)
      have hs : lam t + mu t = algebraMap R (LamAlg t) t := by rw [mu]; ring
      have hp : lam t * mu t = 1 := lam_mul_mu t
      simp only [lamInt, lamIntPoly, map_sub, map_mul, aeval_X] at h1 h0 ⊢
      rw [mul_sub, ← mul_assoc, mul_comm (lam t - mu t), mul_assoc, h1, h0, ← hs]
      linear_combination (lam t ^ n - mu t ^ n) * hp

/-- Cayley transform, cleared of the division by `t`: `t(λ² − 1) = h_λ(λ² + 1)`. Dividing by `t`
(a field, or the localisation at `q⁴ − q² + 1`) gives `i·tan θ = (λ² − 1)/(λ² + 1) = h_λ/t`. -/
theorem cayley_cleared :
    algebraMap R (LamAlg t) t * (lam t ^ 2 - 1) = (lam t - mu t) * (lam t ^ 2 + 1) := by
  have h := lam_sq t
  simp only [mu]
  linear_combination (-2 * lam t) * h

end Lambda

/-! ## `λ`-divided powers: the bridge to the corpus `q`-divided powers -/

section LambdaDP

open MathlibExt.HasseSchmidtAndQDividedPowerRMatrix (qInt qInt_succ)

variable {R : Type*} [CommRing R] (t : R)

/-- **Balanced `λ`-integers are corpus `q`-integers at `q = λ²`:** `λⁿ [n+1]_λ = qInt (λ²) (n+1)`. -/
theorem lamInt_balanced (n : ℕ) :
    lam t ^ n * algebraMap R (LamAlg t) (lamInt t (n + 1)) = qInt (lam t ^ 2) (n + 1) := by
  have hlt : lam t * algebraMap R (LamAlg t) t = lam t ^ 2 + 1 := by
    have h := lam_sq t; linear_combination -h
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    match n, ih with
    | 0, _ => simp [lamInt, lamIntPoly, qInt]
    | 1, _ =>
      have h2 : lamInt t 2 = t := by simp [lamInt, lamIntPoly]
      rw [show (1 : ℕ) + 1 = 2 from rfl, h2]
      simp only [qInt, Finset.sum_range_succ, Finset.sum_range_zero, pow_zero, pow_one, zero_add]
      linear_combination hlt
    | n + 2, ih =>
      have ih1 := ih (n + 1) (by omega)
      have ih0 := ih n (by omega)
      have hrec : lamInt t (n + 3) = t * lamInt t (n + 2) - lamInt t (n + 1) := by
        simp [lamInt, lamIntPoly]
      rw [show n + 2 + 1 = n + 3 by ring, hrec, map_sub, map_mul]
      rw [show n + 1 + 1 = n + 2 by ring] at ih1
      rw [qInt_succ, qInt_succ] at ⊢
      rw [qInt_succ] at ih1
      linear_combination (lam t * algebraMap R (LamAlg t) t) * ih1 - lam t ^ 2 * ih0
        + (qInt (lam t ^ 2) (n + 1) + (lam t ^ 2) ^ (n + 1)) * hlt

/-- At `t = 2` (`λ = 1`) the `λ`-integers are the ordinary integers. -/
theorem lamInt_two (n : ℕ) : lamInt (2 : R) n = n := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    match n, ih with
    | 0, _ => simp [lamInt, lamIntPoly]
    | 1, _ => simp [lamInt, lamIntPoly]
    | n + 2, ih =>
      have h1 := ih (n + 1) (by omega)
      have h0 := ih n (by omega)
      simp only [lamInt, lamIntPoly, map_sub, map_mul, aeval_X] at h1 h0 ⊢
      rw [h1, h0]; push_cast; ring

end LambdaDP

/-! ## L6: what inverting `Φ₁₂(q)` costs, and what it means

Owner, 2026-11-30: *"work Remaining cost: making tan θ an actual element costs exactly inverting
Φ₁₂(q) = q⁴ − q² + 1."*
* **Meaning** (`trace_eq_three_sub_sq`, `V_sq_neg_one_iff`): `t = 3 − [2]²`, and `Φ₁₂(q) = 0` iff
  `t = 0` iff `V² = −1`: the letter is a quarter turn, and the loop value satisfies `[2]² = 3`
  (Jones index `3 = 4cos²(π/6)`). So "`tan θ` is defined" means "`V` is not a quarter turn".
* **What it excludes** (`zmod13_phi12`, `phi12_char_three`, `phi12_char_two`): the primitive 12th roots
  of unity. In `ℤ/13`, `q = 2` keeps `q, q − 1, q² + 1` units but has `Φ₁₂(2) = 13 = 0`. In
  characteristic 3, `Φ₁₂(q) = (q² + 1)²`, so nothing new is lost. In characteristic 2,
  `Φ₁₂(q) = (q² + q + 1)²`, so the cube roots of unity are lost.
* **At every evaluation** in an ordered field, `Φ₁₂(q) = (q² − 1/2)² + 3/4 > 0` (`phi12_pos`), so
  `tan θ` is always defined there. Only roots of unity and characteristic `p` lose it.
-/

section Phi12

variable {R : Type*} [CommRing R]

/-- `Φ₁₂(q) = q⁴ − q² + 1`. -/
def phi12 (q : R) : R := q ^ 4 - q ^ 2 + 1

theorem trace_eq_three_sub_sq {q qi : R} (h : q * qi = 1) :
    -(1 + (q - qi) ^ 2) = 3 - (q + qi) ^ 2 := by
  linear_combination 4 * h

/-- The letter `V = σ₁σ₂⁻¹` in the `(2,1)` block. -/
def Vmat (q qi : R) : Matrix (Fin 2) (Fin 2) R := !![1 - q ^ 2, qi; -qi, -(qi * qi)]

theorem Vmat_cayley {q qi : R} (h : q * qi = 1) :
    Vmat q qi * Vmat q qi + 1 = (-(qi ^ 2 * phi12 q)) • Vmat q qi := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [Vmat, phi12, Matrix.mul_apply, Fin.sum_univ_two] <;>
    (first | ring1 | linear_combination (-(q * qi + 1) * (q ^ 4 - 2 * q ^ 2 + 2)) * h | linear_combination (-(-(q * qi + 1) * (q ^ 4 - 2 * q ^ 2 + 2))) * h | linear_combination (qi * (q - 1) * (q + 1) * (q * qi + 1)) * h | linear_combination (-(qi * (q - 1) * (q + 1) * (q * qi + 1))) * h | linear_combination (-(qi * (q - 1) * (q + 1) * (q * qi + 1))) * h | linear_combination (-(-(qi * (q - 1) * (q + 1) * (q * qi + 1)))) * h | linear_combination (-(q * qi + 1) * (q ^ 2 * qi ^ 2 - qi ^ 2 + 1)) * h | linear_combination (-(-(q * qi + 1) * (q ^ 2 * qi ^ 2 - qi ^ 2 + 1))) * h)

/-- **`Φ₁₂(q) = 0` iff `V² = −1`** (a quarter turn), for `q q⁻¹ = 1`. -/
theorem V_sq_neg_one_iff {q qi : R} (h : q * qi = 1) :
    Vmat q qi * Vmat q qi = -1 ↔ phi12 q = 0 := by
  have hC := Vmat_cayley h
  constructor
  · intro hv
    rw [hv, neg_add_cancel] at hC
    have h01 := congrFun (congrFun hC 0) 1
    simp [Vmat] at h01
    -- 0 = −qi² Φ₁₂ · qi, so Φ₁₂ = −q³ · (that) = 0
    linear_combination (q ^ 3) * h01 - (phi12 q * (q ^ 2 * qi ^ 2 + q * qi + 1)) * h
  · intro hp
    rw [hp, mul_zero, neg_zero, zero_smul] at hC
    exact eq_neg_of_add_eq_zero_left hC

/-! ### The letter in the rational model

`σ₁ ↦ [[q, 1], [0, −q⁻¹]]`, `σ₂ ↦ [[−q⁻¹, 0], [1, q]]`; then `V = σ₁σ₂⁻¹` is `Vmat`, with
`tr V = −q⁻² Φ₁₂(q)` and `det V = 1`. -/

/-- `σ₁` in the rational model of the `(2,1)` block. -/
def sig1 (q qi : R) : Matrix (Fin 2) (Fin 2) R := !![q, 1; 0, -qi]

/-- `σ₂` in the rational model of the `(2,1)` block. -/
def sig2 (q qi : R) : Matrix (Fin 2) (Fin 2) R := !![-qi, 0; 1, q]

/-- The inverse of `σ₂`. -/
def sig2inv (q qi : R) : Matrix (Fin 2) (Fin 2) R := !![-q, 0; 1, qi]

theorem sig2_mul_sig2inv {q qi : R} (h : q * qi = 1) : sig2 q qi * sig2inv q qi = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [sig2, sig2inv, Matrix.mul_apply, Fin.sum_univ_two] <;> linear_combination h

theorem sig2inv_mul_sig2 {q qi : R} (h : q * qi = 1) : sig2inv q qi * sig2 q qi = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [sig2, sig2inv, Matrix.mul_apply, Fin.sum_univ_two] <;> linear_combination h

/-- **`V = σ₁σ₂⁻¹`** in the rational model. -/
theorem sig1_mul_sig2inv (q qi : R) : sig1 q qi * sig2inv q qi = Vmat q qi := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [sig1, sig2inv, Vmat, Matrix.mul_apply, Fin.sum_univ_two] <;> ring

/-- **`tr V = −q⁻² Φ₁₂(q)`.** -/
theorem Vmat_trace {q qi : R} (h : q * qi = 1) : (Vmat q qi).trace = -(qi ^ 2 * phi12 q) := by
  simp [Vmat, Matrix.trace_fin_two, phi12]
  linear_combination (q ^ 3 * qi + q ^ 2 - q * qi + 1 - 2) * h

/-- **`det V = 1`.** -/
theorem Vmat_det {q qi : R} (h : q * qi = 1) : (Vmat q qi).det = 1 := by
  simp [Vmat, Matrix.det_fin_two]
  linear_combination (q * qi + 1) * h

end Phi12

/-- `(ℤ/13, q = 2)`: `q`, `q − 1`, `q² + 1` are units (inverses `7`, `1`, `8`) and `Φ₁₂(2) = 0`. -/
theorem zmod13_phi12 :
    (2 : ZMod 13) * 7 = 1 ∧ ((2 : ZMod 13) - 1) * 1 = 1 ∧ ((2 : ZMod 13) ^ 2 + 1) * 8 = 1 ∧
      phi12 (2 : ZMod 13) = 0 := by
  unfold phi12; decide

/-- Characteristic 3: `Φ₁₂(q) = (q² + 1)²`, so `Φ₁₂(q)` is a unit whenever `q² + 1` is. -/
theorem phi12_char_three {R : Type*} [CommRing R] (h3 : (3 : R) = 0) (q : R) :
    phi12 q = (q ^ 2 + 1) ^ 2 := by
  unfold phi12; linear_combination (-(q ^ 2)) * h3

/-- Characteristic 2: `Φ₁₂(q) = (q² + q + 1)²`; the cube roots of unity are lost. -/
theorem phi12_char_two {R : Type*} [CommRing R] (h2 : (2 : R) = 0) (q : R) :
    phi12 q = (q ^ 2 + q + 1) ^ 2 := by
  unfold phi12; linear_combination (-(q ^ 3) - 2 * q ^ 2 - q) * h2

/-- At every ordered-ring evaluation, `Φ₁₂(q) > 0` (`4 Φ₁₂ = (2q² − 1)² + 3`). -/
theorem phi12_pos {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] (q : K) :
    0 < phi12 q := by
  have : 4 * phi12 q = (2 * q ^ 2 - 1) ^ 2 + 3 := by unfold phi12; ring
  nlinarith [sq_nonneg (2 * q ^ 2 - 1)]

end QOU.MTower.KenyonLambdaDividedPower
