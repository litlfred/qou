/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.MassTheory.MTower.KenyonLambdaDividedPower
import Mathlib.RingTheory.Localization.Away.Basic

/-!
# Content-Block Formalisation: `prop:kenyon-angle-divided-powers`

One statement for the preamble and the six items of the block. The library lemmas of
`QOU.MTower.KenyonLambdaDividedPower` and `MathlibExt.HasseSchmidtAndQDividedPowerRMatrix`
discharge most conjuncts; three small facts are proved here:

* `lamInt_eq_qIntBal`: the `λ`-integers of the eigenvalue algebra are the balanced integers
  `qIntBal (λ + μ)`, so the library's factorial bridge applies to them;
* `trace_eq_zero_iff`: `t = −q⁻²Φ₁₂(q)` vanishes exactly when `Φ₁₂(q)` does;
* `phi12_not_isUnit_ground`: in the ground ring `ℤ[q][(q(q − 1)(q² + 1))⁻¹]`
  `= ℤ[q^{±1}, (q − 1)⁻¹, (q² + 1)⁻¹]`, the element `Φ₁₂(q)` is not a unit (its image under the
  map to `ℤ/13` at `q = 2` is `0`).
-/

set_option autoImplicit false

namespace QOU.QuantumNetworks.KenyonAngle

open Polynomial QOU.MTower.KenyonLambdaDividedPower
open MathlibExt.HasseSchmidtAndQDividedPowerRMatrix
  (qInt qFact qIntBal qFactBal triShift QDividedPowerFamily qBinom
    lam_triShift_mul_qFactBal_eq_qFact dp_one_pow_eq_qFactBal_smul qBinom_at_one)

/-- The `λ`-integers, read in `L = R[λ]/(λ² − tλ + 1)`, are the balanced integers at
`t = λ + μ`. -/
theorem lamInt_eq_qIntBal {R : Type*} [CommRing R] (t : R) (n : ℕ) :
    algebraMap R (LamAlg t) (lamInt t n) = qIntBal (lam t + mu t) n := by
  have hs : lam t + mu t = algebraMap R (LamAlg t) t := by rw [mu]; ring
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    match n, ih with
    | 0, _ => simp [lamInt, lamIntPoly, qIntBal]
    | 1, _ => simp [lamInt, lamIntPoly, qIntBal]
    | n + 2, ih =>
      have h1 := ih (n + 1) (by omega)
      have h0 := ih n (by omega)
      have hrec : lamInt t (n + 2) = t * lamInt t (n + 1) - lamInt t n := by
        simp [lamInt, lamIntPoly]
      rw [hrec, map_sub, map_mul, h1, h0, ← hs]
      rfl

/-- `t = −q⁻²Φ₁₂(q)` is zero exactly when `Φ₁₂(q)` is. -/
theorem trace_eq_zero_iff {R : Type*} [CommRing R] {q qi : R} (h : q * qi = 1) :
    -(qi ^ 2 * phi12 q) = 0 ↔ phi12 q = 0 := by
  constructor
  · intro h0
    linear_combination (-q ^ 2) * h0 - (phi12 q * (q * qi + 1)) * h
  · intro h0
    rw [h0, mul_zero, neg_zero]

/-- **`Φ₁₂(q)` is not a unit of the ground ring.** With
`G = ℤ[q][(q(q − 1)(q² + 1))⁻¹]`, the elements `q`, `q − 1`, `q² + 1` are units of `G` and
`Φ₁₂(q)` is not. -/
theorem phi12_not_isUnit_ground :
    IsUnit (algebraMap ℤ[X] (Localization.Away (X * (X - 1) * (X ^ 2 + 1) : ℤ[X])) X) ∧
    IsUnit (algebraMap ℤ[X] (Localization.Away (X * (X - 1) * (X ^ 2 + 1) : ℤ[X])) (X - 1)) ∧
    IsUnit (algebraMap ℤ[X] (Localization.Away (X * (X - 1) * (X ^ 2 + 1) : ℤ[X])) (X ^ 2 + 1)) ∧
    ¬ IsUnit (phi12
      (algebraMap ℤ[X] (Localization.Away (X * (X - 1) * (X ^ 2 + 1) : ℤ[X])) X)) := by
  set s : ℤ[X] := X * (X - 1) * (X ^ 2 + 1) with hs
  refine ⟨IsLocalization.Away.isUnit_of_dvd s ⟨(X - 1) * (X ^ 2 + 1), by rw [hs]; ring⟩,
    IsLocalization.Away.isUnit_of_dvd s ⟨X * (X ^ 2 + 1), by rw [hs]; ring⟩,
    IsLocalization.Away.isUnit_of_dvd s ⟨X * (X - 1), by rw [hs]; ring⟩, ?_⟩
  let g : ℤ[X] →+* ZMod 13 := eval₂RingHom (Int.castRingHom (ZMod 13)) 2
  have hg : IsUnit (g s) := by
    have : g s = 10 := by simp [g, hs]
    rw [this]
    exact IsUnit.of_mul_eq_one (a := (10 : ZMod 13)) 4 (by decide)
  intro hu
  have hmap := hu.map (IsLocalization.Away.lift s hg)
  have hX : IsLocalization.Away.lift s hg
      (algebraMap ℤ[X] (Localization.Away s) X) = (2 : ZMod 13) := by
    rw [IsLocalization.Away.lift_eq]; simp [g]
  have hphi : IsLocalization.Away.lift s hg
      (phi12 (algebraMap ℤ[X] (Localization.Away s) X)) = phi12 (2 : ZMod 13) := by
    simp only [phi12, map_add, map_sub, map_pow, map_one, hX]
  rw [hphi, zmod13_phi12.2.2.2] at hmap
  haveI : Fact (1 < 13) := ⟨by norm_num⟩
  exact not_isUnit_zero hmap

/-- **The Kenyon angle of a braid letter in divided powers
(`prop:kenyon-angle-divided-powers`).** -/
theorem kenyon_angle_divided_powers_full :
    -- Preamble: `V = σ₁σ₂⁻¹`, `tr V = −(1 + h²) = −q⁻²Φ₁₂(q)`, `det V = 1`.
    (∀ {R : Type*} [CommRing R] {q qi : R}, q * qi = 1 →
      sig2 q qi * sig2inv q qi = 1 ∧ sig2inv q qi * sig2 q qi = 1 ∧
      sig1 q qi * sig2inv q qi = Vmat q qi ∧
      (Vmat q qi).trace = -(qi ^ 2 * phi12 q) ∧
      -(1 + (q - qi) ^ 2) = -(qi ^ 2 * phi12 q) ∧ (Vmat q qi).det = 1) ∧
    (∀ {R : Type*} [CommRing R] (t : R),
      -- Item 1.
      lam t * mu t = 1 ∧ (lam t - mu t) ^ 2 = algebraMap R (LamAlg t) (t ^ 2 - 4) ∧
      -- Item 2.
      (∀ n, (lam t - mu t) * algebraMap R (LamAlg t) (lamInt t n) = lam t ^ n - mu t ^ n) ∧
      -- Item 3: balanced `λ`-integers are `q`-integers at `λ²`; `λ`-factorials are
      -- `q`-factorials at `λ²` up to the unit `λ^(n choose 2)`; in every `q`-divided-power family
      -- at `λ²` (product law by Gaussian binomials), `(X⁽¹⁾)ⁿ = λ^(n choose 2) [n]_λ! X⁽ⁿ⁾`.
      (∀ n, lam t ^ n * algebraMap R (LamAlg t) (lamInt t (n + 1)) = qInt (lam t ^ 2) (n + 1)) ∧
      (∀ n, algebraMap R (LamAlg t) (lamInt t n) = qIntBal (lam t + mu t) n) ∧
      (∀ n, lam t ^ triShift n * qFactBal (lam t + mu t) n = qFact (lam t ^ 2) n) ∧
      (∀ {A : Type*} [Ring A] [Algebra (LamAlg t) A]
         (X : QDividedPowerFamily (LamAlg t) A (lam t ^ 2)) (i j n : ℕ),
        X.dp i * X.dp j = qBinom (lam t ^ 2) (i + j) i • X.dp (i + j) ∧
        X.dp 1 ^ n = (lam t ^ triShift n * qFactBal (lam t + mu t) n) • X.dp n) ∧
      -- Item 4: the cleared Cayley relation.
      algebraMap R (LamAlg t) t * (lam t ^ 2 - 1) = (lam t - mu t) * (lam t ^ 2 + 1)) ∧
    -- Item 3 at `t = 2`: `[n]_λ = n`, and at `q = 1` the Gaussian binomials are binomials.
    (∀ {R : Type*} [CommRing R] (n : ℕ), lamInt (2 : R) n = n) ∧
    (∀ {R : Type*} [CommRing R] (n k : ℕ), qBinom (1 : R) n k = (Nat.choose n k : R)) ∧
    -- Item 4: `Φ₁₂(q)` is not a unit of the ground ring.
    (IsUnit (algebraMap ℤ[X] (Localization.Away (X * (X - 1) * (X ^ 2 + 1) : ℤ[X])) X) ∧
      IsUnit (algebraMap ℤ[X] (Localization.Away (X * (X - 1) * (X ^ 2 + 1) : ℤ[X])) (X - 1)) ∧
      IsUnit (algebraMap ℤ[X] (Localization.Away (X * (X - 1) * (X ^ 2 + 1) : ℤ[X]))
        (X ^ 2 + 1)) ∧
      ¬ IsUnit (phi12
        (algebraMap ℤ[X] (Localization.Away (X * (X - 1) * (X ^ 2 + 1) : ℤ[X])) X))) ∧
    -- Item 5: `t = 3 − [2]²`, `V² + 1 = tV`, and `Φ₁₂(q) = 0 ⟺ t = 0 ⟺ V² = −1`.
    (∀ {R : Type*} [CommRing R] {q qi : R}, q * qi = 1 →
      -(1 + (q - qi) ^ 2) = 3 - (q + qi) ^ 2 ∧
      Vmat q qi * Vmat q qi + 1 = (-(qi ^ 2 * phi12 q)) • Vmat q qi ∧
      (-(qi ^ 2 * phi12 q) = 0 ↔ phi12 q = 0) ∧
      (Vmat q qi * Vmat q qi = -1 ↔ phi12 q = 0)) ∧
    ((2 : ZMod 13) * 7 = 1 ∧ ((2 : ZMod 13) - 1) * 1 = 1 ∧ ((2 : ZMod 13) ^ 2 + 1) * 8 = 1 ∧
      phi12 (2 : ZMod 13) = 0) ∧
    (∀ {R : Type*} [CommRing R], (3 : R) = 0 → ∀ q : R, phi12 q = (q ^ 2 + 1) ^ 2) ∧
    (∀ {R : Type*} [CommRing R], (2 : R) = 0 → ∀ q : R, phi12 q = (q ^ 2 + q + 1) ^ 2) ∧
    -- Item 6.
    (∀ {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] (q : K), 0 < phi12 q) := by
  refine ⟨fun h => ⟨sig2_mul_sig2inv h, sig2inv_mul_sig2 h, sig1_mul_sig2inv _ _, Vmat_trace h,
      trace_phi12 h, Vmat_det h⟩,
    fun t => ⟨lam_mul_mu t, hlam_sq t, lamInt_spec t, lamInt_balanced t, lamInt_eq_qIntBal t,
      lam_triShift_mul_qFactBal_eq_qFact (lam_mul_mu t),
      fun X i j n => ⟨X.dp_mul i j, dp_one_pow_eq_qFactBal_smul (lam_mul_mu t) X n⟩,
      cayley_cleared t⟩,
    fun n => lamInt_two n,
    fun n k => qBinom_at_one n k,
    phi12_not_isUnit_ground,
    fun h => ⟨trace_eq_three_sub_sq h, Vmat_cayley h, trace_eq_zero_iff h, V_sq_neg_one_iff h⟩,
    zmod13_phi12,
    fun h3 q => phi12_char_three h3 q,
    fun h2 q => phi12_char_two h2 q,
    fun q => phi12_pos q⟩

end QOU.QuantumNetworks.KenyonAngle
