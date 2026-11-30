import Mathlib.RingTheory.AdjoinRoot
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

end QOU.MTower.KenyonLambdaDividedPower
