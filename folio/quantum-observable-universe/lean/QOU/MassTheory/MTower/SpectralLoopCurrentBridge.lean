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

Pure algebraic and ordered-field formalisation (`0 sorry`, `0` `ℝ`/`ℂ` imports, `0 [Coev]`,
generic `[CommRing R]`, `[Field K]`, and `[Field K] [LinearOrder K] [IsStrictOrderedRing K]`
throughout) deriving the persistent internal loop-current amplitude `I²` and its spectral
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

/-- Full truncated spectral current-squared sum `∑_{k=0}^N w_k (λ_k - λ_0)² (z - λ_k)⁻¹`. -/
def fullSpectralSum {K : Type*} [Field K] (w lam : ℕ → K) (z : K) (N : ℕ) : K :=
  ∑ k ∈ Finset.range (N + 1), w k * (lam k - lam 0) ^ 2 * (z - lam k)⁻¹

/-- Vacuum-subtracted activated (`1 ≤ k ≤ N`) spectral resolvent
`𝒮_x(z) := ∑_{k=1}^N w_k (λ_k - λ_0)² (z - λ_k)⁻¹`. -/
def activatedSpectralResolvent {K : Type*} [Field K] (w lam : ℕ → K) (z : K) (N : ℕ) : K :=
  ∑ k ∈ Finset.Icc 1 N, w k * (lam k - lam 0) ^ 2 * (z - lam k)⁻¹

/-- Truncated quadratic Casimir generating series `S₂(x, N) := ∑_{k=1}^N k² x^{k-1}`. -/
def casimirGeneratingTrunc {R : Type*} [CommRing R] (x : R) (N : ℕ) : R :=
  ∑ k ∈ Finset.Icc 1 N, (k : R) ^ 2 * x ^ (k - 1)

/-- **Vacuum Decoupling & Activated Spectral `q`-Average (`activated_spectral_q_average`).**
1. The ground mode `k = 0` contributes identically `0` (`fullSpectralSum = activatedSpectralResolvent`).
2. On a linear eigenvalue ladder `λ_k = λ_0 + k Δ` evaluated against a uniform reference resolvent
   denominator `Γ_0 ≠ 0` with geometric weights `w_k = x^{k-1}`, the activated sum equals
   `(Δ² / Γ_0) · casimirGeneratingTrunc x N`. -/
theorem activated_spectral_q_average {K : Type*} [Field K]
    (w lam : ℕ → K) (z x lam0 Δ Γ0 : K) (N : ℕ) :
    fullSpectralSum w lam z N = activatedSpectralResolvent w lam z N ∧
    (∑ k ∈ Finset.Icc 1 N,
        x ^ (k - 1) * ((lam0 + (k : K) * Δ) - lam0) ^ 2 * Γ0⁻¹) =
      (Δ ^ 2 / Γ0) * casimirGeneratingTrunc x N := by
  refine ⟨?_, ?_⟩
  · unfold fullSpectralSum activatedSpectralResolvent
    rw [Finset.range_eq_Ico, Finset.sum_eq_sum_Ico_succ_bot (Nat.succ_pos N)]
    have hIco : Finset.Ico 1 (N + 1) = Finset.Icc 1 N := rfl
    rw [hIco]
    simp
  · unfold casimirGeneratingTrunc
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [div_eq_mul_inv]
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

/-- Closed-form rational spectral-pole multiplier `ℳ₁(x) := (1 + x) / (1 - x)³`. -/
def spectralMultiplierM1 {K : Type*} [Field K] (x : K) : K :=
  (1 + x) / (1 - x) ^ 3

/-- Algebraic Planck step `ħ_q := 1 - q⁻¹`. -/
def hbarQ {K : Type*} [Field K] (q : K) : K :=
  1 - q⁻¹

/-- Monotonicity of `ℳ₁(x) = (1 + x) / (1 - x)³` on `[0, 1)` over any strict ordered field. -/
theorem spectralMultiplierM1_mono {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {x1 x2 : K} (hx1 : 0 ≤ x1) (h12 : x1 ≤ x2) (hx2 : x2 < 1) :
    spectralMultiplierM1 x1 ≤ spectralMultiplierM1 x2 := by
  unfold spectralMultiplierM1
  have hd2 : 0 < 1 - x2 := by linarith
  have hd12 : 1 - x2 ≤ 1 - x1 := by linarith
  have hp2 : 0 < (1 - x2) ^ 3 := pow_pos hd2 3
  have hp1 : 0 < (1 - x1) ^ 3 := pow_pos (by linarith) 3
  have hpow : (1 - x2) ^ 3 ≤ (1 - x1) ^ 3 := pow_le_pow_left₀ hd2.le hd12 3
  have hnum1 : 0 ≤ 1 + x1 := by linarith
  have hnum2 : 0 ≤ 1 + x2 := by linarith
  calc (1 + x1) / (1 - x1) ^ 3
      ≤ (1 + x2) / (1 - x1) ^ 3 := div_le_div_of_nonneg_right (by linarith) hp1.le
    _ ≤ (1 + x2) / (1 - x2) ^ 3 := div_le_div_of_nonneg_left hnum2 hp2 hpow

/-- **Spectral-Pole `ħ_q⁻³` Enhancement & Candidate Scale Evaluations
(`spectral_pole_enhances_k1_by_inv_hbar_cubed`).**
1. Over any field `K` (`x ≠ 1`), `(1 - x)³ ℳ₁(x) = 1 + x`, with exact finite-`N` remainder
   `ℳ₁(x) - S₂(x, N) = x^N ((N + 1)² - (2N² + 2N - 1) x + N² x²) / (1 - x)³`.
2. At `x = q⁻¹` (`q ≠ 0, ±1`), `ℳ₁(q⁻¹) = (1 + q⁻¹) / ħ_q³`, `q · ℳ₁(q⁻¹) = (1 + q) / ħ_q³`,
   and the ratio to the quadratic candidate `ℳ₁(q⁻²)` is identically
   `ℳ₁(q⁻¹) / ℳ₁(q⁻²) = (1 + q⁻¹)⁴ / (1 + q⁻²)` (`= 8` at `q → 1`).
3. Over any strict ordered field `K`, for every `q` in the rational substrate bracket
   `110997 / 100000 ≤ q ≤ 110998 / 100000`,
   `1954 < ℳ₁(q⁻¹) < 1955`, `2169 < q · ℳ₁(q⁻¹) < 2170`, and `271 < ℳ₁(q⁻²) < 272`. -/
theorem spectral_pole_enhances_k1_by_inv_hbar_cubed.{u} :
    (∀ {K : Type u} [Field K] {x : K}, x ≠ 1 → (N : ℕ) →
      (1 - x) ^ 3 * spectralMultiplierM1 x = 1 + x ∧
      spectralMultiplierM1 x - casimirGeneratingTrunc x N =
        x ^ N * (((N : K) + 1) ^ 2 - (2 * (N : K) ^ 2 + 2 * (N : K) - 1) * x +
          (N : K) ^ 2 * x ^ 2) / (1 - x) ^ 3) ∧
    (∀ {K : Type u} [Field K] {q : K},
      q ≠ 0 → q ≠ 1 → q ≠ -1 → 1 + q ^ 2 ≠ 0 →
      spectralMultiplierM1 q⁻¹ = (1 + q⁻¹) / (hbarQ q) ^ 3 ∧
      q * spectralMultiplierM1 q⁻¹ = (1 + q) / (hbarQ q) ^ 3 ∧
      spectralMultiplierM1 q⁻¹ / spectralMultiplierM1 ((q ^ 2)⁻¹) =
        (1 + q⁻¹) ^ 4 / (1 + (q ^ 2)⁻¹)) ∧
    (∀ {K : Type u} [Field K] [LinearOrder K] [IsStrictOrderedRing K] {q : K},
      (110997 / 100000 : K) ≤ q → q ≤ (110998 / 100000 : K) →
      (1954 : K) < spectralMultiplierM1 q⁻¹ ∧
      spectralMultiplierM1 q⁻¹ < (1955 : K) ∧
      (2169 : K) < q * spectralMultiplierM1 q⁻¹ ∧
      q * spectralMultiplierM1 q⁻¹ < (2170 : K) ∧
      (271 : K) < spectralMultiplierM1 ((q ^ 2)⁻¹) ∧
      spectralMultiplierM1 ((q ^ 2)⁻¹) < (272 : K)) := by
  refine ⟨?_, ?_, ?_⟩
  · intro K _ x hx N
    have h1x : 1 - x ≠ 0 := sub_ne_zero.mpr hx.symm
    have hp3 : (1 - x) ^ 3 ≠ 0 := pow_ne_zero 3 h1x
    refine ⟨?_, ?_⟩
    · unfold spectralMultiplierM1
      field_simp [hp3]
    · have hcub := cubic_casimir_generating_series x N
      unfold spectralMultiplierM1
      rw [div_sub' hp3, hcub]
      congr 1
      ring
  · intro K _ q hq0 hq1 hqm1 hq2i
    have hhb : hbarQ q ≠ 0 := by
      unfold hbarQ; intro h
      have : q⁻¹ = 1 := (sub_eq_zero.mp h).symm
      exact hq1 (inv_eq_one.mp this)
    have hq2_ne1 : 1 - (q ^ 2)⁻¹ ≠ 0 := by
      intro h
      have hsq : q ^ 2 = 1 := by
        have : (q ^ 2)⁻¹ = 1 := (sub_eq_zero.mp h).symm
        exact inv_eq_one.mp this
      rcases sq_eq_one_iff.mp hsq with rfl | rfl
      · exact hq1 rfl
      · exact hqm1 rfl
    have h1pq2 : 1 + (q ^ 2)⁻¹ ≠ 0 := by
      intro h; apply hq2i
      have hmul := congrArg (· * q ^ 2) h
      simp only [add_mul, one_mul, zero_mul, inv_mul_cancel₀ (pow_ne_zero 2 hq0)] at hmul
      linear_combination hmul
    refine ⟨rfl, ?_, ?_⟩
    · unfold spectralMultiplierM1 hbarQ
      field_simp [hq0, hhb]
      ring
    · unfold spectralMultiplierM1
      have hinv2 : (q ^ 2)⁻¹ = (q⁻¹) ^ 2 := (inv_pow q 2).symm
      rw [hinv2]
      set x : K := q⁻¹
      have hx1 : 1 - x ≠ 0 := hhb
      have hx2m1 : 1 - x ^ 2 ≠ 0 := by rwa [← hinv2]
      have hx2p1 : 1 + x ^ 2 ≠ 0 := by rwa [← hinv2]
      have hd2 : (1 + x ^ 2) / (1 - x ^ 2) ^ 3 ≠ 0 :=
        div_ne_zero hx2p1 (pow_ne_zero 3 hx2m1)
      rw [div_eq_iff hd2, ← mul_div_mul_comm,
          div_eq_div_iff (pow_ne_zero 3 hx1) (mul_ne_zero hx2p1 (pow_ne_zero 3 hx2m1))]
      ring
  · intro K _ _ _ q hlo hhi
    set qL : K := 110997 / 100000
    set qU : K := 110998 / 100000
    have hqL1 : (1 : K) < qL := by norm_num [qL]
    have hq0 : 0 < q := lt_of_lt_of_le (by positivity) hlo
    have hqU0 : 0 < qU := by norm_num [qU]
    have hinv_lo : qU⁻¹ ≤ q⁻¹ := inv_anti₀ hq0 hhi
    have hinv_hi : q⁻¹ ≤ qL⁻¹ := inv_anti₀ (by linarith) hlo
    have hqLi_lt1 : qL⁻¹ < 1 := inv_lt_one_of_one_lt₀ hqL1
    have hq2_lo : (qU ^ 2)⁻¹ ≤ (q ^ 2)⁻¹ :=
      inv_anti₀ (pow_pos hq0 2) (pow_le_pow_left₀ hq0.le hhi 2)
    have hq2_hi : (q ^ 2)⁻¹ ≤ (qL ^ 2)⁻¹ :=
      inv_anti₀ (by positivity) (pow_le_pow_left₀ (by linarith) hlo 2)
    have hqL2i_lt1 : (qL ^ 2)⁻¹ < 1 :=
      inv_lt_one_of_one_lt₀ (one_lt_pow₀ hqL1 (Nat.succ_ne_zero 1))
    have hM1_lo : spectralMultiplierM1 qU⁻¹ ≤ spectralMultiplierM1 q⁻¹ :=
      spectralMultiplierM1_mono (by positivity) hinv_lo (lt_of_le_of_lt hinv_hi hqLi_lt1)
    have hM1_hi : spectralMultiplierM1 q⁻¹ ≤ spectralMultiplierM1 qL⁻¹ :=
      spectralMultiplierM1_mono (by positivity) hinv_hi hqLi_lt1
    have hMU_gt : (1954 : K) < spectralMultiplierM1 qU⁻¹ := by
      norm_num [spectralMultiplierM1, qU]
    have hMU_nn : 0 ≤ spectralMultiplierM1 qU⁻¹ := by linarith
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · exact lt_of_lt_of_le hMU_gt hM1_lo
    · exact lt_of_le_of_lt hM1_hi (by norm_num [spectralMultiplierM1, qL])
    · exact lt_of_lt_of_le
        (by norm_num [spectralMultiplierM1, qL, qU] :
          (2169 : K) < qL * spectralMultiplierM1 qU⁻¹)
        (mul_le_mul hlo hM1_lo hMU_nn hq0.le)
    · exact lt_of_le_of_lt
        (mul_le_mul hhi hM1_hi (le_trans hMU_nn hM1_lo) hqU0.le)
        (by norm_num [spectralMultiplierM1, qL, qU] :
          qU * spectralMultiplierM1 qL⁻¹ < (2170 : K))
    · exact lt_of_lt_of_le (by norm_num [spectralMultiplierM1, qU])
        (spectralMultiplierM1_mono (by positivity) hq2_lo (lt_of_le_of_lt hq2_hi hqL2i_lt1))
    · exact lt_of_le_of_lt
        (spectralMultiplierM1_mono (by positivity) hq2_hi hqL2i_lt1)
        (by norm_num [spectralMultiplierM1, qL])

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
2. Over any field `K`, for `I₀ ≠ 0`, `ℳ_spec ≠ 0`, and `R_sep2 ≠ R_join2`, the dimensionless
   multi-nucleon ratio `B(K_A) / B(K_2)` is strictly independent of both `I₀` and `ℳ_spec`:
   `spectralScaledBinding I₀ ℳ_spec R_sepA R_joinA / spectralScaledBinding I₀ ℳ_spec R_sep2 R_join2 =
    (R_sepA - R_joinA) / (R_sep2 - R_join2)`.
3. Over any strict ordered field `K`, for `I₀ ≠ 0`, `1 < q`, and `R_joined < R_sep`, both
   candidate spectral scales `x = q⁻¹` and `x = q⁻²` produce strictly positive binding energy
   with strict hierarchy `0 < ΔB(q⁻²) < ΔB(q⁻¹) < q · ΔB(q⁻¹)`. -/
theorem spectral_current_rerouting_binding.{u} :
    (∀ {R : Type u} [CommRing R] (I I0 M_spec R_sep R_joined : R),
      I ^ 2 = I0 ^ 2 * M_spec →
      rayleighCurrentBinding I R_sep R_joined =
        M_spec * rayleighCurrentBinding I0 R_sep R_joined) ∧
    (∀ {K : Type u} [Field K] {I0 M_spec R_sepA R_joinA R_sep2 R_join2 : K},
      I0 ≠ 0 → M_spec ≠ 0 → R_sep2 - R_join2 ≠ 0 →
      spectralScaledBinding I0 M_spec R_sepA R_joinA /
          spectralScaledBinding I0 M_spec R_sep2 R_join2 =
        (R_sepA - R_joinA) / (R_sep2 - R_join2)) ∧
    (∀ {K : Type u} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       {I0 q R_sep R_joined : K},
      I0 ≠ 0 → 1 < q → R_joined < R_sep →
      0 < spectralScaledBinding I0 (spectralMultiplierM1 ((q ^ 2)⁻¹)) R_sep R_joined ∧
      spectralScaledBinding I0 (spectralMultiplierM1 ((q ^ 2)⁻¹)) R_sep R_joined <
        spectralScaledBinding I0 (spectralMultiplierM1 q⁻¹) R_sep R_joined ∧
      spectralScaledBinding I0 (spectralMultiplierM1 q⁻¹) R_sep R_joined <
        q * spectralScaledBinding I0 (spectralMultiplierM1 q⁻¹) R_sep R_joined) := by
  refine ⟨?_, ?_, ?_⟩
  · intro R _ I I0 M_spec R_sep R_joined hI
    unfold rayleighCurrentBinding
    rw [hI]
    ring
  · intro K _ I0 M_spec R_sepA R_joinA R_sep2 R_join2 hI0 hM hR2
    unfold spectralScaledBinding
    have hI2 : I0 ^ 2 ≠ 0 := pow_ne_zero 2 hI0
    field_simp [hI2, hM, hR2]
  · intro K _ _ _ I0 q R_sep R_joined hI0 hq1 hR
    have hq0 : 0 < q := by linarith
    have hI2 : 0 < I0 ^ 2 := sq_pos_of_ne_zero hI0
    have hdR : 0 < R_sep - R_joined := sub_pos.mpr hR
    have hpos_prod : 0 < I0 ^ 2 * (R_sep - R_joined) := mul_pos hI2 hdR
    have hq2i_pos : 0 < (q ^ 2)⁻¹ := inv_pos.mpr (pow_pos hq0 2)
    have hqi_lt1 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq1
    have hq2i_lt_qi : (q ^ 2)⁻¹ < q⁻¹ := by
      have hqq2 : q < q ^ 2 := by nlinarith
      exact inv_strictAnti₀ hq0 hqq2
    have hM2_pos : 0 < spectralMultiplierM1 ((q ^ 2)⁻¹) := by
      unfold spectralMultiplierM1
      have hd : 0 < 1 - (q ^ 2)⁻¹ := sub_pos.mpr (lt_trans hq2i_lt_qi hqi_lt1)
      exact div_pos (by linarith) (pow_pos hd 3)
    have hM_lt : spectralMultiplierM1 ((q ^ 2)⁻¹) < spectralMultiplierM1 q⁻¹ := by
      unfold spectralMultiplierM1
      have hd1 : 0 < 1 - q⁻¹ := sub_pos.mpr hqi_lt1
      have hd2 : 0 < 1 - (q ^ 2)⁻¹ := sub_pos.mpr (lt_trans hq2i_lt_qi hqi_lt1)
      have hpow : (1 - q⁻¹) ^ 3 < (1 - (q ^ 2)⁻¹) ^ 3 :=
        pow_lt_pow_left₀ (by linarith) hd1.le (Nat.succ_ne_zero 2)
      calc (1 + (q ^ 2)⁻¹) / (1 - (q ^ 2)⁻¹) ^ 3
          < (1 + q⁻¹) / (1 - (q ^ 2)⁻¹) ^ 3 :=
            div_lt_div_of_pos_right (by linarith) (pow_pos hd2 3)
        _ < (1 + q⁻¹) / (1 - q⁻¹) ^ 3 :=
            div_lt_div_of_pos_left (by linarith) (pow_pos hd1 3) hpow
    have hB2_pos : 0 < spectralScaledBinding I0 (spectralMultiplierM1 ((q ^ 2)⁻¹)) R_sep R_joined := by
      unfold spectralScaledBinding
      exact mul_pos (mul_pos hI2 hM2_pos) hdR
    have hB1_pos : 0 < spectralScaledBinding I0 (spectralMultiplierM1 q⁻¹) R_sep R_joined := by
      unfold spectralScaledBinding
      exact mul_pos (mul_pos hI2 (lt_trans hM2_pos hM_lt)) hdR
    refine ⟨hB2_pos, ?_, ?_⟩
    · unfold spectralScaledBinding
      have h1 : I0 ^ 2 * spectralMultiplierM1 ((q ^ 2)⁻¹) * (R_sep - R_joined) =
          spectralMultiplierM1 ((q ^ 2)⁻¹) * (I0 ^ 2 * (R_sep - R_joined)) := by ring
      have h2 : I0 ^ 2 * spectralMultiplierM1 q⁻¹ * (R_sep - R_joined) =
          spectralMultiplierM1 q⁻¹ * (I0 ^ 2 * (R_sep - R_joined)) := by ring
      rw [h1, h2]
      exact mul_lt_mul_of_pos_right hM_lt hpos_prod
    · nlinarith

end CurrentReroutingBridge

end QOU.MassTheory.MTower.SpectralLoopCurrent
