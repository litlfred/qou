import QOU.Core.DenominatorFreeCommRingFormulations
import Mathlib.RingTheory.AdjoinRoot
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import MathlibExt.HasseSchmidtAndQDividedPowerRMatrix

/-!
# F8 tower spectra at the right level: identities over `QouUniversalInput R`

Owner, 2026-11-30: *"why ℚ(q) --> cat R? laruent in q?"*. The corpus ground ring is an `R`-point of
`Spec ℤ[q, q⁻¹, (q − 1)⁻¹, (q² + 1)⁻¹]` (`QOU.Core.DenominatorFreeCommRingFormulations.QouUniversalInput`),
a `[CommRing R]` with no `[Field]` and no `field_simp`; ordered fields enter only at cut evaluation.
This file restates every **identity** of `f8_lawvere_spectra.lean` at that level. The **order** facts
(the unit window, the wrap signs, the located `tan θ` cut over an Archimedean `K`) stay in
`f8_lawvere_spectra.lean` as the evaluation layer `R → K`, `q ↦` a cut.

* Wraps (`wrap_plus`, `wrap_minus`): over any `CommRing R`, any `R`-algebra; `z_D = q³(q²+1)⁻¹`
  (`zD`) needs only the unit `q² + 1`.
* The `(2,1)` Hecke matrices have entries in `ℤ[q^{±1}]` (`hecke₁`, `hecke₂`, `braid`, `S2_mul_inv`).
* `V = σ₁σ₂⁻¹`: `det V = 1`, `tr V = −(1 + h²)` with `h = q − q⁻¹`, Cayley–Hamilton, and
  `tr² − 4 = (h² − 1)(h² + 3)`, `4 − tr² = (1 − h²)(3 + h²)`.
* The eigenvalue algebra `AdjoinRoot (X² − tX + 1)` over `R` (monic, so no field):
  `λμ = 1`, `h_λ² = t² − 4`, `λ`-integers from integer polynomials in `t` (`ℤ[h²]` at `t = −(1+h²)`),
  and the Cayley transform in cleared form `t(λ² − 1) = h_λ(λ² + 1)` (`cayley_cleared`).

**What genuinely needed a field (or more inverses):**
* `tan²θ = (4 − t²)/t²` and `i·tan θ = h_λ/t` divide by `t = −q⁻²Φ₁₂(q)`, where
  `Φ₁₂(q) = q⁴ − q² + 1` is the 12th cyclotomic polynomial. It is not a unit of
  `ℤ[q, q⁻¹, (q−1)⁻¹, (q²+1)⁻¹]`, so **`tan θ` costs exactly `Φ₁₂(q)⁻¹`**: a further localisation
  (an owner choice, not taken here) or a field. The cleared forms above need nothing.

**`λ`-divided powers, denominator-free.** The balanced `λ`-integers are the corpus polynomial
`q`-integers at `q = λ²` (`lamInt_balanced`: `λⁿ [n+1]_λ = qInt (λ²) (n+1)`), so `λ`-divided powers
are a `MathlibExt.HasseSchmidtAndQDividedPowerRMatrix.QDividedPowerFamily` over the `λ`-algebra at
parameter `λ²` (no division by `[n]_λ!`). At `t = 2` (`λ = 1`) the `λ`-integers are the ordinary
integers (`lamInt_two`), and `qBinom 1 = choose` (`qBinom_at_one`): the `λ = 1` fibre is the
classical divided-power (Hurwitz) ring `MathlibExt.DividedPowerHurwitzRing.HurwitzSeries`.
* `V(1)³ = 1` is evaluation at `q = 1`, which is **not** an `R`-point (there `q − 1` is a unit);
  it is a statement about the specialisation `ℤ[q^{±1}] → ℤ`, kept in `f8_lawvere_spectra.lean`.
* All order statements (signs, `h² ≤ 1`, the golden window, located cuts) need an ordered field.

No empirical value enters this file.
-/

namespace QOU.MTower.F8.CommRingSpectra

open Matrix Polynomial QOU.Core.DenominatorFreeCommRingFormulations

/-! ## Wraps over a commutative ring -/

section Wraps

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

theorem wrap_plus (E : A →ₗ[R] A) (s1 s2 : A) (h z : R)
    (hs1 : s1 * s1 = h • s1 + 1) (hs2 : s2 * s2 = h • s2 + 1)
    (hbr : s2 * s1 * s2 = s1 * s2 * s1)
    (hE1 : E 1 = 1) (hEs : E s2 = z • 1)
    (hbi : ∀ x, E (s1 * x * s1) = s1 * E x * s1) :
    E (s2 * 1 * s2) = (1 + h * z) • (1 : A) ∧
      E (s2 * (s1 - z • 1) * s2) = (h * z) • (s1 - z • 1) := by
  constructor
  · rw [mul_one, hs2, map_add, map_smul, hEs, hE1, smul_smul, add_smul, one_smul, add_comm]
  · have e1 : s2 * (s1 - z • 1) * s2 = s1 * s2 * s1 - z • (s2 * s2) := by
      rw [mul_sub, sub_mul, ← hbr, mul_smul_comm, smul_mul_assoc, mul_one]
    have e2 : E (s1 * s2 * s1) = z • (s1 * s1) := by
      rw [hbi, hEs, mul_smul_comm, smul_mul_assoc, mul_one]
    rw [e1, map_sub, e2, map_smul, hs2, map_add, map_smul, hEs, hE1, hs1]
    simp only [smul_add, smul_sub, smul_smul]
    rw [show z * (h * z) = h * z * z by ring, show z * h = h * z by ring]
    abel

theorem wrap_minus (E : A →ₗ[R] A) (s1 s1' s2 s2' : A) (z : R)
    (hi1 : s1' * s1 = 1) (hi2 : s2 * s2' = 1)
    (hbr : s2 * s1 * s2 = s1 * s2 * s1)
    (hE1 : E 1 = 1) (hEs : E s2 = z • 1)
    (hbi : ∀ x, E (s1' * x * s1) = s1' * E x * s1) :
    E (s2 * 1 * s2') = (1 : A) ∧ E (s2 * (s1 - z • 1) * s2') = 0 := by
  have hconj : s2 * s1 * s2' = s1' * s2 * s1 := by
    calc s2 * s1 * s2' = s1' * (s1 * (s2 * s1 * s2')) := by
          rw [← mul_assoc s1', hi1, one_mul]
      _ = s1' * (s1 * s2 * s1 * s2') := by simp only [mul_assoc]
      _ = s1' * (s2 * s1 * s2 * s2') := by rw [hbr]
      _ = s1' * s2 * s1 := by rw [mul_assoc (s2 * s1) s2 s2', hi2, mul_one, ← mul_assoc]
  constructor
  · rw [mul_one, hi2, hE1]
  · rw [mul_sub, sub_mul, hconj, mul_smul_comm, smul_mul_assoc, mul_one, hi2, map_sub, hbi,
      hEs, map_smul, hE1, mul_smul_comm, smul_mul_assoc, mul_one, hi1, sub_self]

end Wraps

/-! ## The `(2,1)` block over `QouUniversalInput R` -/

section Block

variable {R : Type*} [CommRing R] (I : QouUniversalInput R)

/-- `q` and `q⁻¹` as elements of `R`. -/
abbrev qq : R := (I.q : R)
abbrev qi : R := ((I.q⁻¹ : Rˣ) : R)

theorem qq_mul_qi : qq I * qi I = 1 := Units.mul_inv I.q

/-- Hecke parameter `h = q − q⁻¹`. -/
def hh : R := qq I - qi I

/-- Convention D Markov weight `z_D = q³ (q² + 1)⁻¹`: only the unit `q² + 1` is inverted. -/
def zD : R := qq I ^ 3 * ((I.qSqAddOne⁻¹ : Rˣ) : R)

def S1 : Matrix (Fin 2) (Fin 2) R := !![qq I, 1; 0, -qi I]
def S2 : Matrix (Fin 2) (Fin 2) R := !![-qi I, 0; 1, qq I]
/-- `σ₂⁻¹ = σ₂ − h` with entries in `ℤ[q^{±1}]`. -/
def S2inv : Matrix (Fin 2) (Fin 2) R := !![-qq I, 0; 1, qi I]
/-- The γγ letter `V = σ₁σ₂⁻¹`. -/
def V : Matrix (Fin 2) (Fin 2) R := S1 I * S2inv I

theorem S2inv_eq : S2inv I = S2 I - hh I • (1 : Matrix (Fin 2) (Fin 2) R) := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [S2inv, S2, hh] <;> ring

theorem V_eq : V I = !![1 - qq I ^ 2, qi I; -qi I, -(qi I * qi I)] := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [V, S1, S2inv, Matrix.mul_apply, Fin.sum_univ_two] <;> ring

theorem hecke₁ : S1 I * S1 I = hh I • S1 I + 1 := by
  have h := qq_mul_qi I
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [S1, hh, Matrix.mul_apply, Fin.sum_univ_two] <;>
    (first | ring1 | linear_combination h | linear_combination -h)

theorem hecke₂ : S2 I * S2 I = hh I • S2 I + 1 := by
  have h := qq_mul_qi I
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [S2, hh, Matrix.mul_apply, Fin.sum_univ_two] <;>
    (first | ring1 | linear_combination h | linear_combination -h)

theorem braid : S1 I * S2 I * S1 I = S2 I * S1 I * S2 I := by
  have h := qq_mul_qi I
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [S1, S2, Matrix.mul_apply, Fin.sum_univ_two] <;>
    (first | ring1 | linear_combination h | linear_combination -h |
      linear_combination (-(qq I + qi I)) * h | linear_combination (qq I + qi I) * h)

theorem S2_mul_inv : S2 I * S2inv I = 1 := by
  have h := qq_mul_qi I
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [S2, S2inv, Matrix.mul_apply, Fin.sum_univ_two] <;>
    (first | ring1 | linear_combination h | linear_combination -h)

theorem V_det : (V I).det = 1 := by
  have h := qq_mul_qi I
  rw [V_eq, Matrix.det_fin_two_of]
  linear_combination (qq I * qi I + 1) * h

theorem V_trace : (V I).trace = -(1 + hh I ^ 2) := by
  have h := qq_mul_qi I
  rw [V_eq, Matrix.trace_fin_two_of, hh]
  linear_combination (-2 : R) * h

theorem V_cayley : V I * V I - (V I).trace • V I + 1 = 0 := by
  have h := qq_mul_qi I
  rw [V_eq, Matrix.trace_fin_two_of]
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two] <;>
    (first | ring1 | linear_combination (-(qq I * qi I) - 1) * h |
      linear_combination (qq I * qi I + 1) * h)

theorem disc_h : (V I).trace ^ 2 - 4 = (hh I ^ 2 - 1) * (hh I ^ 2 + 3) := by
  rw [V_trace]; ring

/-- The cleared form of `tan²θ = (4 − t²)/t²`: `4 − t² = (1 − h²)(3 + h²)`. -/
theorem four_sub_disc : 4 - (V I).trace ^ 2 = (1 - hh I ^ 2) * (3 + hh I ^ 2) := by
  rw [V_trace]; ring

end Block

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

end QOU.MTower.F8.CommRingSpectra
