/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.Order.Ring.Pow
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.Abel
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Spectral-Transform & `q`-Averaged Activated-Eigenvalue Bridge for Persistent Loop Current `I²`

Pure algebraic and ordered-ring formalisation (`0 sorry`, `0` `ℝ`/`ℂ` imports, `0 [Coev]`,
generic `[CommRing R]` and `[CommRing K] [LinearOrder K] [IsStrictOrderedRing K]` throughout;
division is `Ring.inverse`, and every unit hypothesis is the old nonvanishing one over a field) deriving the persistent internal loop-current amplitude `I²` and its spectral
enhancement factor from holonomy-twisted operator resolvents:

## §1. Discrete Byers–Yang Holonomy-Derivative & Resolvent-Current Identities
* `twistedLoopOp`, `loopCurrentOp`, `loopStiffnessOp`: for a closed strand loop operator
  `D(u) = u • D_+ + u⁻¹ • D_- + D_0` twisted by invertible loop holonomy `u` (`u * u_inv = 1`,
  modelling the categorical Dirac decomposition `𝒟_∇ = q⁻¹ ∇ + ħ_q ι_ξ ∇`), defines the
  antisymmetric persistent loop current `J_loop := D_+ - D_-` and symmetric Kohn / Drude
  diamagnetic stiffness `K_stiff := D_+ + D_-`.
* `flux_twisted_resolvent_deriv_eq_current`: proves
  1. the formal Laurent flux derivative `∂_u D(u)|_{u=1} = D_+ - D_- = J_loop` and second
     logarithmic flux moment `∂_u(u ∂_u D(u))|_{u=1} = D_+ + D_- = K_stiff`,
  2. the exact finite-holonomy antisymmetric/symmetric difference identities
     `D(u) - D(u⁻¹) = (u - u⁻¹) • J_loop` and
     `D(u) - 2 D(1) + D(u⁻¹) = (u + u⁻¹ - 2) • K_stiff`, and
  3. the exact noncommutative resolvent identity
     `G_u - G_{u⁻¹} = (u - u⁻¹) • (G_u * J_loop * G_{u⁻¹})` for any two-sided resolvents
     `G_u = (z • 1 - D(u))⁻¹` and `G_{u⁻¹} = (z • 1 - D(u⁻¹))⁻¹`, specialising at `u = 1` to
     `G_1 * J_loop * G_1` with cyclic matrix trace `tr(G_1 J_loop G_1) = tr(G_1² J_loop)`.

## §2. Activated (`k ≥ 1`) Vacuum-Subtracted Spectral `q`-Average
* `fullSpectralSum`, `activatedSpectralResolvent`, `activated_spectral_q_average`: proves that
  the ground/vacuum mode `k = 0` contributes identically zero to `(λ_k - λ_0)²`, so summing over
  `0 ≤ k ≤ N` equals the activated (`1 ≤ k ≤ N`) sum `𝒮_x(z)`; on a linear mode-gap ladder
  `λ_k = λ_0 + k Δ` with geometric `q`-weights `w_k = x^{k-1}` and uniform reference pole offset
  `Γ_0`, `𝒮_x` factors as `(Δ² / Γ_0) · ∑_{k=1}^N k² x^{k-1}`.

## §3. Exact Cubic Spectral-Pole Identity & Candidate Forward Evaluations
* `cubic_casimir_generating_series`: over **any `[CommRing R]`**, proves for all `N : ℕ` and
  `x : R`:
  `(1 - x)³ ∑_{k=1}^N k² x^{k-1} = (1 + x) - x^N ((N + 1)² - (2N² + 2N - 1) x + N² x²)`.
* `spectralMultiplierM1` & `spectral_pole_enhances_k1_by_inv_hbar_cubed`: defines
  `ℳ₁(x) := (1 + x) / (1 - x)³`, proves `(1 - x)³ ℳ₁(x) = 1 + x` (`x ≠ 1`), establishes the
  exact closed forms at `x = q⁻¹` (`ħ_q := 1 - q⁻¹`):
  - `ℳ₁(q⁻¹) = (1 + q⁻¹) / ħ_q³`,
  - `q · ℳ₁(q⁻¹) = (1 + q) / ħ_q³`,
  - `ℳ₁(q⁻²) = (1 + q⁻²) / (1 - q⁻²)³` with exact ratio
    `ℳ₁(q⁻¹) / ℳ₁(q⁻²) = (1 + q⁻¹)⁴ / (1 + q⁻²)` (`→ 8` at `q = 1`),
  and proves over any ordered field `K` that on the rational substrate bracket
  `110997 / 100000 ≤ q ≤ 110998 / 100000`,
  `1954 < ℳ₁(q⁻¹) < 1955`, `2169 < q · ℳ₁(q⁻¹) < 2170`, and `271 < ℳ₁(q⁻²) < 272`.

## §4. Rayleigh Current-Rerouting Scale Bridge (`spectral_current_rerouting_binding`)
* Proves that substituting `I² = I₀² · ℳ_spec` into Rayleigh current-rerouting energy release
  `ΔB = I² (R_sep - R_joined)` scales the absolute binding unit by `ℳ_spec` while leaving every
  dimensionless multi-nucleon resistance-drop ratio `(R_{sep,A} - R_{joined,A}) / (R_{sep,2} - R_{joined,2})`
  strictly invariant.

-- Ref: [weyl1923] H. Weyl, Rev. Mat. Hisp.-Amer. 5 (1923) 153–164.
-- Ref: [lyons-peres2016] R. Lyons, Y. Peres, Probability on Trees and Networks (2016), Ch. 2.
-- Ref: [dorfler-bullo2013] F. Dörfler, F. Bullo, IEEE Trans. Circuits Syst. I 60 (2013) 150–163.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.SpectralLoopCurrent

open Finset Matrix

/-! ## §1. Discrete Byers–Yang Flux-Derivative & Resolvent-Current Identities -/

section ByersYang

/-- Closed-loop operator `D(u) = u • D_+ + u_inv • D_- + D_0` twisted by forward/backward
holonomy scalars `u, u_inv : R`. -/
def twistedLoopOp {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (D_plus D_minus D_zero : A) (u u_inv : R) : A :=
  u • D_plus + u_inv • D_minus + D_zero

/-- Persistent internal loop-current operator `J_loop := D_+ - D_- = ∂_u D(u)|_{u=1}`. -/
def loopCurrentOp {A : Type*} [Ring A] (D_plus D_minus : A) : A :=
  D_plus - D_minus

/-- Diamagnetic / Kohn–Drude stiffness operator `K_stiff := D_+ + D_- = ∂_u(u ∂_u D(u))|_{u=1}`. -/
def loopStiffnessOp {A : Type*} [Ring A] (D_plus D_minus : A) : A :=
  D_plus + D_minus

/-- Formal first Laurent derivative `∂_u D(u) = D_+ - u_inv² • D_-`. -/
def twistedLoopDeriv1 {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (D_plus D_minus : A) (u_inv : R) : A :=
  D_plus - (u_inv ^ 2) • D_minus

/-- Formal second logarithmic flux derivative `∂_u(u ∂_u D(u)) = D_+ + u_inv² • D_-`. -/
def twistedLoopLogDeriv2 {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (D_plus D_minus : A) (u_inv : R) : A :=
  D_plus + (u_inv ^ 2) • D_minus

/-- **Discrete Byers–Yang Flux-Derivative & Noncommutative Resolvent Identity
(`flux_twisted_resolvent_deriv_eq_current`).**
Over any commutative ring `R` and associative `R`-algebra `A`:
1. Evaluating the formal flux derivatives at trivial holonomy `u = u_inv = 1` recovers the exact
   loop current `∂_u D(u)|_{u=1} = D_+ - D_-` and stiffness `∂_u(u ∂_u D(u))|_{u=1} = D_+ + D_-`.
2. At any finite holonomy `(u, u_inv)` (`u * u_inv = 1`), the antisymmetric and symmetric flux
   differences satisfy `D(u) - D(u_inv) = (u - u_inv) • J_loop` and
   `D(u) - 2 • D(1) + D(u_inv) = (u + u_inv - 2) • K_stiff` with `(u + u_inv - 2) * u = (u - 1)²`.
3. If `Gu` is a left inverse of `z • 1 - D(u)` and `Gu_inv` is a right inverse of
   `z • 1 - D(u_inv)`, then the resolvent flux difference is exact:
   `Gu - Gu_inv = (u - u_inv) • (Gu * J_loop * Gu_inv)`. -/
theorem flux_twisted_resolvent_deriv_eq_current {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (D_plus D_minus D_zero : A) (u u_inv z : R) (hu : u * u_inv = 1)
    (Gu Gu_inv : A)
    (hGu : Gu * (z • (1 : A) - twistedLoopOp D_plus D_minus D_zero u u_inv) = 1)
    (hGu_inv : (z • (1 : A) - twistedLoopOp D_plus D_minus D_zero u_inv u) * Gu_inv = 1) :
    twistedLoopDeriv1 D_plus D_minus (1 : R) = loopCurrentOp D_plus D_minus ∧
    twistedLoopLogDeriv2 D_plus D_minus (1 : R) = loopStiffnessOp D_plus D_minus ∧
    twistedLoopOp D_plus D_minus D_zero u u_inv -
        twistedLoopOp D_plus D_minus D_zero u_inv u =
      (u - u_inv) • loopCurrentOp D_plus D_minus ∧
    twistedLoopOp D_plus D_minus D_zero u u_inv -
        (2 : R) • twistedLoopOp D_plus D_minus D_zero (1 : R) (1 : R) +
        twistedLoopOp D_plus D_minus D_zero u_inv u =
      (u + u_inv - 2) • loopStiffnessOp D_plus D_minus ∧
    (u + u_inv - 2) * u = (u - 1) ^ 2 ∧
    Gu - Gu_inv = (u - u_inv) • (Gu * loopCurrentOp D_plus D_minus * Gu_inv) := by
  have hdiff :
      twistedLoopOp D_plus D_minus D_zero u u_inv -
        twistedLoopOp D_plus D_minus D_zero u_inv u =
      (u - u_inv) • loopCurrentOp D_plus D_minus := by
    unfold twistedLoopOp loopCurrentOp
    rw [smul_sub, sub_smul, sub_smul]
    abel
  refine ⟨?_, ?_, hdiff, ?_, ?_, ?_⟩
  · simp [twistedLoopDeriv1, loopCurrentOp]
  · simp [twistedLoopLogDeriv2, loopStiffnessOp]
  · unfold twistedLoopOp loopStiffnessOp
    rw [one_smul, one_smul, two_smul, smul_add, sub_smul, sub_smul, add_smul, add_smul,
        two_smul, two_smul]
    abel
  · linear_combination hu
  · let Au := z • (1 : A) - twistedLoopOp D_plus D_minus D_zero u u_inv
    let Aui := z • (1 : A) - twistedLoopOp D_plus D_minus D_zero u_inv u
    have hGu' : Gu * Au = 1 := hGu
    have hGu_inv' : Aui * Gu_inv = 1 := hGu_inv
    have hstep : Gu - Gu_inv = Gu * (Aui - Au) * Gu_inv := by
      calc Gu - Gu_inv
          = Gu * (Aui * Gu_inv) - (Gu * Au) * Gu_inv := by
              rw [hGu_inv', hGu', mul_one, one_mul]
        _ = Gu * (Aui - Au) * Gu_inv := by
              rw [mul_sub Gu Aui Au, sub_mul (Gu * Aui) (Gu * Au) Gu_inv, mul_assoc Gu Aui Gu_inv]
    have dinner : Aui - Au =
        twistedLoopOp D_plus D_minus D_zero u u_inv -
          twistedLoopOp D_plus D_minus D_zero u_inv u := by
      dsimp [Au, Aui]
      abel
    rw [hstep, dinner, hdiff, Algebra.mul_smul_comm, Algebra.smul_mul_assoc]

/-- Cyclic trace reduction of the `u = 1` resolvent flux derivative on `n × n` matrices:
`tr(G₁ * J_loop * G₁) = tr(G₁² * J_loop)`. -/
theorem trace_resolvent_current_sq {R n : Type*} [CommRing R] [Fintype n] [DecidableEq n]
    (G1 J_loop : Matrix n n R) :
    Matrix.trace (G1 * J_loop * G1) = Matrix.trace ((G1 * G1) * J_loop) := by
  rw [Matrix.mul_assoc G1 G1 J_loop, Matrix.trace_mul_comm G1 (G1 * J_loop), Matrix.mul_assoc]

end ByersYang

/-! ## §2. Spectral Resolvent & `q`-Average Over Activated (`k ≥ 1`) Eigenvalues -/

section ActivatedResolvent

/-- Full truncated spectral current-squared sum `∑_{k=0}^N w_k (λ_k - λ_0)² (z - λ_k)⁻¹`
(`Ring.inverse`). -/
noncomputable def fullSpectralSum {K : Type*} [CommRing K] (w lam : ℕ → K) (z : K) (N : ℕ) : K :=
  ∑ k ∈ Finset.range (N + 1), w k * (lam k - lam 0) ^ 2 * Ring.inverse (z - lam k)

/-- Vacuum-subtracted activated (`1 ≤ k ≤ N`) spectral resolvent
`𝒮_x(z) := ∑_{k=1}^N w_k (λ_k - λ_0)² (z - λ_k)⁻¹` (`Ring.inverse`). -/
noncomputable def activatedSpectralResolvent {K : Type*} [CommRing K] (w lam : ℕ → K) (z : K)
    (N : ℕ) : K :=
  ∑ k ∈ Finset.Icc 1 N, w k * (lam k - lam 0) ^ 2 * Ring.inverse (z - lam k)

/-- Truncated quadratic Casimir generating series `S₂(x, N) := ∑_{k=1}^N k² x^{k-1}`. -/
def casimirGeneratingTrunc {R : Type*} [CommRing R] (x : R) (N : ℕ) : R :=
  ∑ k ∈ Finset.Icc 1 N, (k : R) ^ 2 * x ^ (k - 1)

/-- **Vacuum Decoupling & Activated Spectral `q`-Average (`activated_spectral_q_average`).**
1. The ground mode `k = 0` contributes identically `0` (`fullSpectralSum = activatedSpectralResolvent`).
2. On a linear eigenvalue ladder `λ_k = λ_0 + k Δ` evaluated against a uniform reference resolvent
   denominator `Γ_0 ≠ 0` with geometric weights `w_k = x^{k-1}`, the activated sum equals
   `(Δ² / Γ_0) · casimirGeneratingTrunc x N`. -/
theorem activated_spectral_q_average {K : Type*} [CommRing K]
    (w lam : ℕ → K) (z x lam0 Δ Γ0 : K) (N : ℕ) :
    fullSpectralSum w lam z N = activatedSpectralResolvent w lam z N ∧
    (∑ k ∈ Finset.Icc 1 N,
        x ^ (k - 1) * ((lam0 + (k : K) * Δ) - lam0) ^ 2 * Ring.inverse Γ0) =
      (Δ ^ 2 * Ring.inverse Γ0) * casimirGeneratingTrunc x N := by
  refine ⟨?_, ?_⟩
  · unfold fullSpectralSum activatedSpectralResolvent
    rw [Finset.range_eq_Ico, Finset.sum_eq_sum_Ico_succ_bot (Nat.succ_pos N)]
    have hIco : Finset.Ico 1 (N + 1) = Finset.Icc 1 N := rfl
    rw [hIco]
    simp
  · unfold casimirGeneratingTrunc
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun k _ => ?_
    ring

end ActivatedResolvent

/-! ## §3. Exact Cubic Spectral-Pole Identity & Candidate Forward Evaluations -/

section CubicSpectralPole

/-- **Exact Cubic Casimir Generating-Series Identity (`cubic_casimir_generating_series`).**
Over any commutative ring `R`, for every `N : ℕ` and `x : R`,
`(1 - x)³ ∑_{k=1}^N k² x^{k-1} = (1 + x) - x^N ((N + 1)² - (2N² + 2N - 1) x + N² x²)`. -/
theorem cubic_casimir_generating_series {R : Type*} [CommRing R] (x : R) (N : ℕ) :
    (1 - x) ^ 3 * casimirGeneratingTrunc x N =
      (1 + x) -
        x ^ N * (((N : R) + 1) ^ 2 - (2 * (N : R) ^ 2 + 2 * (N : R) - 1) * x +
          (N : R) ^ 2 * x ^ 2) := by
  induction N with
  | zero =>
    simp [casimirGeneratingTrunc]
  | succ n ih =>
    unfold casimirGeneratingTrunc at ih ⊢
    rw [Finset.sum_Icc_succ_top (Nat.le_add_left 1 n), mul_add, ih]
    simp only [Nat.add_sub_cancel, pow_succ, Nat.cast_add, Nat.cast_one]
    ring

/-- Closed-form rational spectral-pole multiplier `ℳ₁(x) := (1 + x) / (1 - x)³`
(`Ring.inverse`). -/
noncomputable def spectralMultiplierM1 {K : Type*} [CommRing K] (x : K) : K :=
  (1 + x) * Ring.inverse ((1 - x) ^ 3)

/-- Algebraic Planck step `ħ_q := 1 - q⁻¹` (`Ring.inverse`). -/
noncomputable def hbarQ {K : Type*} [CommRing K] (q : K) : K :=
  1 - Ring.inverse q

/-- `0 < y` from `0 < x` and `x * y = 1`. -/
private theorem pos_of_mul_eq_one {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {x y : K} (hx : 0 < x) (h : x * y = 1) : 0 < y := by
  by_contra hy
  push_neg at hy
  nlinarith

/-- `x⁻¹ = y` from `x * y = 1`. -/
private theorem inverse_eq_of_mul_eq_one' {K : Type*} [CommRing K] {x y : K} (h : x * y = 1) :
    Ring.inverse x = y := by
  have hx : IsUnit x := isUnit_of_mul_eq_one _ _ h
  calc Ring.inverse x = Ring.inverse x * (x * y) := by rw [h, mul_one]
    _ = y := by rw [← mul_assoc, Ring.inverse_mul_cancel _ hx, one_mul]

/-- The cleared comparison `ℳ₁(x₂) - ℳ₁(x₁) = J₁ J₂ ((1+x₂)(1-x₁)³ - (1+x₁)(1-x₂)³)`. -/
private theorem spectralMultiplierM1_sub {K : Type*} [CommRing K] {x1 x2 : K}
    (h1 : IsUnit (1 - x1)) (h2 : IsUnit (1 - x2)) :
    spectralMultiplierM1 x2 - spectralMultiplierM1 x1 =
      Ring.inverse ((1 - x1) ^ 3) * Ring.inverse ((1 - x2) ^ 3) *
        ((1 + x2) * (1 - x1) ^ 3 - (1 + x1) * (1 - x2) ^ 3) := by
  have e1 := Ring.mul_inverse_cancel _ (h1.pow 3)
  have e2 := Ring.mul_inverse_cancel _ (h2.pow 3)
  unfold spectralMultiplierM1
  linear_combination (-(1 + x2) * Ring.inverse ((1 - x2) ^ 3)) * e1 +
    (1 + x1) * Ring.inverse ((1 - x1) ^ 3) * e2

/-- `0 < ℳ₁(x)` for `0 ≤ x < 1` (`1 - x` a unit). -/
theorem spectralMultiplierM1_pos {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {x : K} (hx : 0 ≤ x) (hx1 : x < 1) (h : IsUnit (1 - x)) : 0 < spectralMultiplierM1 x := by
  unfold spectralMultiplierM1
  have hd : (0 : K) < (1 - x) ^ 3 := pow_pos (by linarith) 3
  exact mul_pos (by linarith) (pos_of_mul_eq_one hd (Ring.mul_inverse_cancel _ (h.pow 3)))

/-- Monotonicity of `ℳ₁(x) = (1 + x) / (1 - x)³` on `[0, 1)` over any strict ordered comm ring
(`1 - x₁`, `1 - x₂` units). -/
theorem spectralMultiplierM1_mono {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] {x1 x2 : K} (hx1 : 0 ≤ x1) (h12 : x1 ≤ x2) (hx2 : x2 < 1)
    (hu1 : IsUnit (1 - x1)) (hu2 : IsUnit (1 - x2)) :
    spectralMultiplierM1 x1 ≤ spectralMultiplierM1 x2 := by
  have hd := spectralMultiplierM1_sub hu1 hu2
  have hp1 : (0 : K) < (1 - x1) ^ 3 := pow_pos (by linarith) 3
  have hp2 : (0 : K) < (1 - x2) ^ 3 := pow_pos (by linarith) 3
  have hJ1 := pos_of_mul_eq_one hp1 (Ring.mul_inverse_cancel _ (hu1.pow 3))
  have hJ2 := pos_of_mul_eq_one hp2 (Ring.mul_inverse_cancel _ (hu2.pow 3))
  have hpow : (1 - x2) ^ 3 ≤ (1 - x1) ^ 3 := pow_le_pow_left₀ (by linarith) (by linarith) 3
  have hb : 0 ≤ (1 + x2) * (1 - x1) ^ 3 - (1 + x1) * (1 - x2) ^ 3 := by
    nlinarith [mul_le_mul_of_nonneg_left hpow (show (0 : K) ≤ 1 + x1 by linarith)]
  nlinarith [mul_nonneg (mul_pos hJ1 hJ2).le hb]

/-- Strict monotonicity of `ℳ₁` on `[0, 1)` (`1 - x₁`, `1 - x₂` units). -/
theorem spectralMultiplierM1_strictMono {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] {x1 x2 : K} (hx1 : 0 ≤ x1) (h12 : x1 < x2) (hx2 : x2 < 1)
    (hu1 : IsUnit (1 - x1)) (hu2 : IsUnit (1 - x2)) :
    spectralMultiplierM1 x1 < spectralMultiplierM1 x2 := by
  have hd := spectralMultiplierM1_sub hu1 hu2
  have hp1 : (0 : K) < (1 - x1) ^ 3 := pow_pos (by linarith) 3
  have hp2 : (0 : K) < (1 - x2) ^ 3 := pow_pos (by linarith) 3
  have hJ1 := pos_of_mul_eq_one hp1 (Ring.mul_inverse_cancel _ (hu1.pow 3))
  have hJ2 := pos_of_mul_eq_one hp2 (Ring.mul_inverse_cancel _ (hu2.pow 3))
  have hpow : (1 - x2) ^ 3 < (1 - x1) ^ 3 :=
    pow_lt_pow_left₀ (by linarith) (by linarith) (by norm_num)
  have hb : 0 < (1 + x2) * (1 - x1) ^ 3 - (1 + x1) * (1 - x2) ^ 3 := by
    nlinarith [mul_le_mul_of_nonneg_left hpow.le (show (0 : K) ≤ 1 + x1 by linarith)]
  nlinarith [mul_pos (mul_pos hJ1 hJ2) hb]

/-- `(100000 q)² ∈ [110997², 110998²]` on the substrate bracket. -/
private theorem sq_bracket {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hlo : 110997 ≤ 100000 * q) (hhi : 100000 * q ≤ 110998) :
    12320334009 ≤ 10000000000 * q ^ 2 ∧ 10000000000 * q ^ 2 ≤ 12320556004 := by
  constructor <;> nlinarith

/-- The six cleared bracket inequalities behind the forward evaluations. -/
private theorem bracket_polys {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hlo : 110997 ≤ 100000 * q) (hhi : 100000 * q ≤ 110998) :
    1954 * (q - 1) ^ 3 < (q + 1) * q ^ 2 ∧ (q + 1) * q ^ 2 < 1955 * (q - 1) ^ 3 ∧
      2169 * (q - 1) ^ 3 < (q + 1) * q ^ 3 ∧ (q + 1) * q ^ 3 < 2170 * (q - 1) ^ 3 ∧
      271 * (q ^ 2 - 1) ^ 3 < (q ^ 2 + 1) * (q ^ 2) ^ 2 ∧
      (q ^ 2 + 1) * (q ^ 2) ^ 2 < 272 * (q ^ 2 - 1) ^ 3 := by
  obtain ⟨h1, h2⟩ := sq_bracket hlo hhi
  have a := mul_nonneg (sub_nonneg.2 hlo) (sub_nonneg.2 hhi)
  have b := mul_nonneg (sub_nonneg.2 hlo) (sub_nonneg.2 hlo)
  refine ⟨by nlinarith [sq_nonneg (q - 1)], by nlinarith [sq_nonneg (q - 1)],
    by nlinarith [sq_nonneg (q - 1)], by nlinarith [sq_nonneg (q - 1)], ?_, ?_⟩
  all_goals
    generalize q ^ 2 = s at *
    nlinarith [mul_nonneg (sub_nonneg.2 h1) (sub_nonneg.2 h2), sq_nonneg (s - 1),
      mul_nonneg (sub_nonneg.2 h1) (sub_nonneg.2 h1)]

/-- **Spectral-Pole `ħ_q⁻³` Enhancement & Candidate Scale Evaluations
(`spectral_pole_enhances_k1_by_inv_hbar_cubed`).**
1. Over any comm ring `K` (`1 - x` a unit), `(1 - x)³ ℳ₁(x) = 1 + x`, with exact finite-`N`
   remainder `ℳ₁(x) - S₂(x, N) = x^N ((N + 1)² - (2N² + 2N - 1) x + N² x²) / (1 - x)³`.
2. At `x = q⁻¹` (`q`, `1 - q`, `1 + q`, `1 + q²` units), `ℳ₁(q⁻¹) = (1 + q⁻¹) / ħ_q³`,
   `q · ℳ₁(q⁻¹) = (1 + q) / ħ_q³`, and the ratio to the quadratic candidate `ℳ₁(q⁻²)` is
   identically `ℳ₁(q⁻¹) / ℳ₁(q⁻²) = (1 + q⁻¹)⁴ / (1 + q⁻²)` (`= 8` at `q → 1`).
3. Over any strict ordered comm ring `K`, for every `q` in the rational substrate bracket
   `110997 ≤ 100000 q ≤ 110998` (`q`, `q - 1`, `q + 1` units),
   `1954 < ℳ₁(q⁻¹) < 1955`, `2169 < q · ℳ₁(q⁻¹) < 2170`, and `271 < ℳ₁(q⁻²) < 272`.
Over a field every unit hypothesis is the corresponding nonvanishing condition. -/
theorem spectral_pole_enhances_k1_by_inv_hbar_cubed.{u} :
    (∀ {K : Type u} [CommRing K] {x : K}, IsUnit (1 - x) → (N : ℕ) →
      (1 - x) ^ 3 * spectralMultiplierM1 x = 1 + x ∧
      spectralMultiplierM1 x - casimirGeneratingTrunc x N =
        x ^ N * (((N : K) + 1) ^ 2 - (2 * (N : K) ^ 2 + 2 * (N : K) - 1) * x +
          (N : K) ^ 2 * x ^ 2) * Ring.inverse ((1 - x) ^ 3)) ∧
    (∀ {K : Type u} [CommRing K] {q : K},
      IsUnit q → IsUnit (1 - q) → IsUnit (1 + q) → IsUnit (1 + q ^ 2) →
      spectralMultiplierM1 (Ring.inverse q) =
          (1 + Ring.inverse q) * Ring.inverse ((hbarQ q) ^ 3) ∧
      q * spectralMultiplierM1 (Ring.inverse q) = (1 + q) * Ring.inverse ((hbarQ q) ^ 3) ∧
      spectralMultiplierM1 (Ring.inverse q) *
          Ring.inverse (spectralMultiplierM1 (Ring.inverse (q ^ 2))) =
        (1 + Ring.inverse q) ^ 4 * Ring.inverse (1 + Ring.inverse (q ^ 2))) ∧
    (∀ {K : Type u} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {q : K},
      (110997 : K) ≤ 100000 * q → 100000 * q ≤ (110998 : K) →
      IsUnit q → IsUnit (q - 1) → IsUnit (q + 1) →
      (1954 : K) < spectralMultiplierM1 (Ring.inverse q) ∧
      spectralMultiplierM1 (Ring.inverse q) < (1955 : K) ∧
      (2169 : K) < q * spectralMultiplierM1 (Ring.inverse q) ∧
      q * spectralMultiplierM1 (Ring.inverse q) < (2170 : K) ∧
      (271 : K) < spectralMultiplierM1 (Ring.inverse (q ^ 2)) ∧
      spectralMultiplierM1 (Ring.inverse (q ^ 2)) < (272 : K)) := by
  refine ⟨?_, ?_, ?_⟩
  · intro K _ x hx N
    have eJ := Ring.mul_inverse_cancel _ (hx.pow 3)
    have hcub := cubic_casimir_generating_series x N
    refine ⟨?_, ?_⟩
    · unfold spectralMultiplierM1
      linear_combination (1 + x) * eJ
    · unfold spectralMultiplierM1
      linear_combination (-Ring.inverse ((1 - x) ^ 3)) * hcub + casimirGeneratingTrunc x N * eJ
  · intro K _ q hq h1 hm h2
    have hu : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
    have huU : IsUnit (Ring.inverse q) := isUnit_of_mul_eq_one _ q (by rw [mul_comm]; exact hu)
    set u := Ring.inverse q with hu_def
    have hA : IsUnit (1 - u) := by
      have e : 1 - u = -u * (1 - q) := by linear_combination (-1 : K) * hu
      rw [e]; exact huU.neg.mul h1
    have hB : IsUnit (1 + u) := by
      have e : 1 + u = u * (1 + q) := by linear_combination -hu
      rw [e]; exact huU.mul hm
    have hC : IsUnit (1 + u ^ 2) := by
      have e : 1 + u ^ 2 = u ^ 2 * (1 + q ^ 2) := by linear_combination -(1 + q * u) * hu
      rw [e]; exact (huU.pow 2).mul h2
    refine ⟨rfl, ?_, ?_⟩
    · unfold spectralMultiplierM1 hbarQ
      rw [← hu_def]
      linear_combination Ring.inverse ((1 - u) ^ 3) * hu
    · rw [← Ring.inverse_pow, ← hu_def]
      have hD : IsUnit ((1 - u ^ 2) ^ 3) := by
        have e : 1 - u ^ 2 = (1 - u) * (1 + u) := by ring
        rw [e]; exact (hA.mul hB).pow 3
      have eC := Ring.mul_inverse_cancel _ hC
      have eD := Ring.mul_inverse_cancel _ hD
      have eA := Ring.mul_inverse_cancel _ (hA.pow 3)
      have hinvM : Ring.inverse (spectralMultiplierM1 (u ^ 2)) =
          (1 - u ^ 2) ^ 3 * Ring.inverse (1 + u ^ 2) := by
        unfold spectralMultiplierM1
        exact inverse_eq_of_mul_eq_one' (by
          linear_combination ((1 - u ^ 2) ^ 3 * Ring.inverse ((1 - u ^ 2) ^ 3)) * eC + eD)
      rw [hinvM]
      unfold spectralMultiplierM1
      linear_combination (1 + u) ^ 4 * Ring.inverse (1 + u ^ 2) * eA
  · intro K _ _ _ q hlo hhi hq h1 hm
    obtain ⟨pA, pB, pC, pD, pE, pF⟩ := bracket_polys hlo hhi
    have hq1 : (1 : K) < q := by linarith
    have hq0 : (0 : K) < q := by linarith
    have hu : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
    have hu0 : 0 < Ring.inverse q := pos_of_mul_eq_one hq0 hu
    have hu1 : Ring.inverse q < 1 := by nlinarith
    set u := Ring.inverse q with hu_def
    have huU : IsUnit u := isUnit_of_mul_eq_one _ q (by rw [mul_comm]; exact hu)
    have hA : IsUnit (1 - u) := by
      have e : 1 - u = u * (q - 1) := by linear_combination -hu
      rw [e]; exact huU.mul h1
    have hA2 : IsUnit (1 - u ^ 2) := by
      have e : 1 - u ^ 2 = u ^ 2 * ((q - 1) * (q + 1)) := by linear_combination -(1 + q * u) * hu
      rw [e]; exact (huU.pow 2).mul (h1.mul hm)
    have eA := Ring.mul_inverse_cancel _ (hA.pow 3)
    have eA2 := Ring.mul_inverse_cancel _ (hA2.pow 3)
    have hJ := pos_of_mul_eq_one (pow_pos (by linarith : (0 : K) < 1 - u) 3) eA
    have hJ2 := pos_of_mul_eq_one
      (pow_pos (by nlinarith : (0 : K) < 1 - u ^ 2) 3) eA2
    rw [← Ring.inverse_pow, ← hu_def]
    unfold spectralMultiplierM1
    generalize Ring.inverse ((1 - u) ^ 3) = J at *
    generalize Ring.inverse ((1 - u ^ 2) ^ 3) = J2 at *
    have kA : (1 + u) * J - 1954 = J * u ^ 3 * ((q + 1) * q ^ 2 - 1954 * (q - 1) ^ 3) := by
      linear_combination 1954 * eA + J * (1953*q^2*u^2 - 5863*q*u^2 + 1953*q*u + 5862*u^2 -
        5863*u + 1953) * hu
    have kB : 1955 - (1 + u) * J = J * u ^ 3 * (1955 * (q - 1) ^ 3 - (q + 1) * q ^ 2) := by
      linear_combination (-1 : K) * (1955 * eA + J * (1954*q^2*u^2 - 5866*q*u^2 + 1954*q*u + 5865*u^2 -
        5866*u + 1954) * hu)
    have kC : q * ((1 + u) * J) - 2169 = J * u ^ 3 * ((q + 1) * q ^ 3 - 2169 * (q - 1) ^ 3) := by
      linear_combination 2169 * eA + J * (-q^3*u^2 + 2168*q^2*u^2 - q^2*u - 6507*q*u^2 +
        2168*q*u - q + 6507*u^2 - 6507*u + 2169) * hu
    have kD : 2170 - q * ((1 + u) * J) = J * u ^ 3 * (2170 * (q - 1) ^ 3 - (q + 1) * q ^ 3) := by
      linear_combination (-1 : K) * (2170 * eA + J * (-q^3*u^2 + 2169*q^2*u^2 - q^2*u - 6510*q*u^2 +
        2169*q*u - q + 6510*u^2 - 6510*u + 2170) * hu)
    have kE : (1 + u ^ 2) * J2 - 271 =
        J2 * u ^ 6 * ((q ^ 2 + 1) * (q ^ 2) ^ 2 - 271 * (q ^ 2 - 1) ^ 3) := by
      linear_combination 271 * eA2 + J2 * ((q*u + 1)*(270*q^4*u^4 - 814*q^2*u^4 + 270*q^2*u^2 +
        813*u^4 - 814*u^2 + 270)) * hu
    have kF : 272 - (1 + u ^ 2) * J2 =
        J2 * u ^ 6 * (272 * (q ^ 2 - 1) ^ 3 - (q ^ 2 + 1) * (q ^ 2) ^ 2) := by
      linear_combination (-1 : K) * (272 * eA2 + J2 * ((q*u + 1)*(271*q^4*u^4 - 817*q^2*u^4 + 271*q^2*u^2 +
        816*u^4 - 817*u^2 + 271)) * hu)
    have w3 : 0 < J * u ^ 3 := mul_pos hJ (pow_pos hu0 3)
    have w6 : 0 < J2 * u ^ 6 := mul_pos hJ2 (pow_pos hu0 6)
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · linarith [mul_pos w3 (sub_pos.2 pA), kA]
    · linarith [mul_pos w3 (sub_pos.2 pB), kB]
    · linarith [mul_pos w3 (sub_pos.2 pC), kC]
    · linarith [mul_pos w3 (sub_pos.2 pD), kD]
    · linarith [mul_pos w6 (sub_pos.2 pE), kE]
    · linarith [mul_pos w6 (sub_pos.2 pF), kF]
end CubicSpectralPole

/-! ## §4. Coupling to Rayleigh Current-Rerouting & Multi-Nucleon Binding Ratios -/

section CurrentReroutingBridge

/-- Rayleigh current-rerouting energy release `ΔB = I² (R_sep - R_joined)`. -/
def rayleighCurrentBinding {R : Type*} [CommRing R] (I R_sep R_joined : R) : R :=
  I ^ 2 * (R_sep - R_joined)

/-- Spectrally enhanced Rayleigh binding `ΔB_spec = I₀² · ℳ_spec · (R_sep - R_joined)`. -/
def spectralScaledBinding {R : Type*} [CommRing R] (I0 M_spec R_sep R_joined : R) : R :=
  I0 ^ 2 * M_spec * (R_sep - R_joined)

/-- **Spectral Loop-Current Scaling Preserves All Multi-Nucleon Graph Ratios
(`spectral_current_rerouting_binding`).**
1. Substituting `I² = I₀² · ℳ_spec` scales the Rayleigh binding energy by `ℳ_spec`:
   `I² (R_sep - R_joined) = ℳ_spec · rayleighCurrentBinding I₀ R_sep R_joined`.
2. Over any comm ring `K`, for `I₀`, `ℳ_spec` and `R_sep2 - R_join2` units, the dimensionless
   multi-nucleon ratio `B(K_A) / B(K_2)` is strictly independent of both `I₀` and `ℳ_spec`:
   `spectralScaledBinding I₀ ℳ_spec R_sepA R_joinA / spectralScaledBinding I₀ ℳ_spec R_sep2 R_join2 =
    (R_sepA - R_joinA) / (R_sep2 - R_join2)` (`Ring.inverse`).
3. Over any strict ordered comm ring `K`, for `I₀ ≠ 0`, `1 < q` (`q`, `q - 1`, `q + 1` units), and
   `R_joined < R_sep`, both candidate spectral scales `x = q⁻¹` and `x = q⁻²` produce strictly
   positive binding energy with strict hierarchy `0 < ΔB(q⁻²) < ΔB(q⁻¹) < q · ΔB(q⁻¹)`.
Over a field every unit hypothesis is the corresponding nonvanishing condition. -/
theorem spectral_current_rerouting_binding.{u} :
    (∀ {R : Type u} [CommRing R] (I I0 M_spec R_sep R_joined : R),
      I ^ 2 = I0 ^ 2 * M_spec →
      rayleighCurrentBinding I R_sep R_joined =
        M_spec * rayleighCurrentBinding I0 R_sep R_joined) ∧
    (∀ {K : Type u} [CommRing K] {I0 M_spec R_sepA R_joinA R_sep2 R_join2 : K},
      IsUnit I0 → IsUnit M_spec → IsUnit (R_sep2 - R_join2) →
      spectralScaledBinding I0 M_spec R_sepA R_joinA *
          Ring.inverse (spectralScaledBinding I0 M_spec R_sep2 R_join2) =
        (R_sepA - R_joinA) * Ring.inverse (R_sep2 - R_join2)) ∧
    (∀ {K : Type u} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
       {I0 q R_sep R_joined : K},
      I0 ≠ 0 → 1 < q → IsUnit q → IsUnit (q - 1) → IsUnit (q + 1) → R_joined < R_sep →
      0 < spectralScaledBinding I0 (spectralMultiplierM1 (Ring.inverse (q ^ 2))) R_sep R_joined ∧
      spectralScaledBinding I0 (spectralMultiplierM1 (Ring.inverse (q ^ 2))) R_sep R_joined <
        spectralScaledBinding I0 (spectralMultiplierM1 (Ring.inverse q)) R_sep R_joined ∧
      spectralScaledBinding I0 (spectralMultiplierM1 (Ring.inverse q)) R_sep R_joined <
        q * spectralScaledBinding I0 (spectralMultiplierM1 (Ring.inverse q)) R_sep R_joined) := by
  refine ⟨?_, ?_, ?_⟩
  · intro R _ I I0 M_spec R_sep R_joined hI
    unfold rayleighCurrentBinding
    rw [hI]
    ring
  · intro K _ I0 M_spec R_sepA R_joinA R_sep2 R_join2 hI0 hM hR2
    unfold spectralScaledBinding
    have hc : IsUnit (I0 ^ 2 * M_spec) := (hI0.pow 2).mul hM
    rw [Ring.mul_inverse_rev]
    have e1 := Ring.mul_inverse_cancel _ hc
    linear_combination (R_sepA - R_joinA) * Ring.inverse (R_sep2 - R_join2) * e1
  · intro K _ _ _ I0 q R_sep R_joined hI0 hq1 hq h1 hm hR
    have hq0 : 0 < q := by linarith
    have hI2 : 0 < I0 ^ 2 := by positivity
    have hdR : 0 < R_sep - R_joined := sub_pos.mpr hR
    have hpos_prod : 0 < I0 ^ 2 * (R_sep - R_joined) := mul_pos hI2 hdR
    have hu : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
    have hu0 : 0 < Ring.inverse q := pos_of_mul_eq_one hq0 hu
    have hu1 : Ring.inverse q < 1 := by nlinarith
    rw [← Ring.inverse_pow]
    set u := Ring.inverse q with hu_def
    have huU : IsUnit u := isUnit_of_mul_eq_one _ q (by rw [mul_comm]; exact hu)
    have hA : IsUnit (1 - u) := by
      have e : 1 - u = u * (q - 1) := by linear_combination -hu
      rw [e]; exact huU.mul h1
    have hA2 : IsUnit (1 - u ^ 2) := by
      have e : 1 - u ^ 2 = u ^ 2 * ((q - 1) * (q + 1)) := by linear_combination -(1 + q * u) * hu
      rw [e]; exact (huU.pow 2).mul (h1.mul hm)
    have hu2lt : u ^ 2 < u := by nlinarith
    have hM2_pos : 0 < spectralMultiplierM1 (u ^ 2) :=
      spectralMultiplierM1_pos (by positivity) (by nlinarith) hA2
    have hM_lt : spectralMultiplierM1 (u ^ 2) < spectralMultiplierM1 u :=
      spectralMultiplierM1_strictMono (by positivity) hu2lt hu1 hA2 hA
    have hB2_pos : 0 < spectralScaledBinding I0 (spectralMultiplierM1 (u ^ 2)) R_sep R_joined := by
      unfold spectralScaledBinding
      exact mul_pos (mul_pos hI2 hM2_pos) hdR
    have hB1_pos : 0 < spectralScaledBinding I0 (spectralMultiplierM1 u) R_sep R_joined := by
      unfold spectralScaledBinding
      exact mul_pos (mul_pos hI2 (lt_trans hM2_pos hM_lt)) hdR
    refine ⟨hB2_pos, ?_, ?_⟩
    · unfold spectralScaledBinding
      have h1' : I0 ^ 2 * spectralMultiplierM1 (u ^ 2) * (R_sep - R_joined) =
          spectralMultiplierM1 (u ^ 2) * (I0 ^ 2 * (R_sep - R_joined)) := by ring
      have h2' : I0 ^ 2 * spectralMultiplierM1 u * (R_sep - R_joined) =
          spectralMultiplierM1 u * (I0 ^ 2 * (R_sep - R_joined)) := by ring
      rw [h1', h2']
      exact mul_lt_mul_of_pos_right hM_lt hpos_prod
    · nlinarith

end CurrentReroutingBridge

end QOU.MassTheory.MTower.SpectralLoopCurrent
