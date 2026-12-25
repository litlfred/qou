import Mathlib.Analysis.SpecialFunctions.Log.Base
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import QOU.Core.C1GevreyLinearCoeffAlgebra

/-!
# The linear coefficient of the C1 q-Gevrey decay, derived

Bean `qou-z8me` (epic `qou-frzo`). The C1 recurrence of
`computations/qbeta/c3_w2_c1_qborel_singularity.py` is

    [m+2]_q · b_{m+2} = b_{m+1} + b_m,     [n]_q = (qⁿ − q⁻ⁿ)/(q − q⁻¹).

A three-point fit at `m ∈ {600, 700, 800}` gave `−log_q|b_m| ≈ A m² + B m + C`
with `A = 1/4` and `B = 8.00010424`, and the bean asked whether `B` is exactly `8`.

**It is not.** This file proves, for every `q > 1` and every positive solution, that

    −log_q b_m = m²/4 + B·m + o(m),     B = (1 − log_q(q − q⁻¹)) / 2,

so `B` is a function of `q`, not an integer. (At the probe's `q` the closed form
evaluates to `8.0001042395…`, matching the fit; that evaluation is a probe fact and
does not enter any statement here.) The bean's "crude asymptotic gives 7.5" was a
summation slip: the two-step increment is `m + 2 + λ`, `λ = −log_q(q − q⁻¹)`, and
`m²/4 + βm` has increment `m + 1 + 2β`, so `β = (1 + λ)/2`, not `λ/2`.

The statement is proved for a general offset `k` (recurrence `[m+k]_q b_{m+2} = …`),
giving `B_k = (k − 1 − log_q(q − q⁻¹))/2`; `k = 2` is C1. The offset form is what
lets the solutions with `b₀ = 0` or `b₁ = 0` (the corpus's branches `(1,0)`, `(0,1)`)
be handled by shifting two steps, since they are positive from `m = 2` on.

## Proof shape

1. `r_m = b_{m+1}/b_m` satisfies `r_{m+2} ≤ 1/[m+k+1]_q + q⁻¹·r_m`
   (`ratio_two_step_le`), because `[n]_q·q ≤ [n+1]_q`. A two-step contraction with a
   vanishing forcing term gives `r_m → 0` (`tendsto_zero_of_two_step_contraction`).
2. `b_m/b_{m+2} = [m+k]_q/(1 + r_m)` exactly, and
   `log [n]_q − n log q → −log(q − q⁻¹)`, so the two-step log-increment converges
   (`two_step_increment_tendsto`). This is also the parity-free q-Borel radius.
3. The residual `e_m = −log_q b_m − m²/4 − B m` has `e_{m+2} − e_m → 0`, hence
   `e_m/m → 0` (`div_tendsto_zero_of_two_step_diff`).

## Scope

Positive solutions only. Sign-changing real or complex initial data are not covered
here (the two-step chains decouple asymptotically, so the same `B` is expected, but
that is not proved). Nothing here concerns Stokes data: `B` fixes the q-Borel radius
`q^{B + 1/4}`, not the singularity structure.

No empirical input, no fitted constant: `q` is a free parameter `> 1` throughout.

Archimedean step: T3 `tendsto_zero_of_contraction`. The remaining 10 statement(s) of this file are one per module in the `C1GevreyLinearCoeff/` chain; import `QOU.Transcendental.MathlibExt.C1GevreyLinearCoeff.C1LinearCoeffOfNonnegInit` for all of them.
-/

namespace C1GevreyLinearCoeff

open Filter Topology Real
open QOU.Core.C1GevreyLinearCoeffAlgebra

/-! The ring-level balanced `q`-integer and C1 recurrence inequalities live in
`QOU.Core.C1GevreyLinearCoeffAlgebra` (over any strictly ordered commutative ring) and are
re-exported here under their original names. -/
export QOU.Core.C1GevreyLinearCoeffAlgebra
  (qIntBalRing IsC1SolutionRing sub_inv_pos qInt_pos qInt_mul_le_succ qInt_eq ratio_two_step_le
   pos_of_nonneg_init)

/-- The symmetric q-integer `[n]_q = (qⁿ − q⁻ⁿ)/(q − q⁻¹)`, the convention of the
C1 probe's `_q_int`. -/
noncomputable abbrev qIntBal (q : ℝ) (n : ℕ) : ℝ := qIntBalRing q q⁻¹ (q - q⁻¹)⁻¹ n

section Basic

variable {q : ℝ}

end Basic

section Sequences

/-- **One-step contraction with vanishing forcing.** If `0 ≤ y`, `y_{k+1} ≤ ε_k + ρ y_k`
with `0 ≤ ρ < 1` and `ε → 0`, then `y → 0`. -/
theorem tendsto_zero_of_contraction {y ε : ℕ → ℝ} {ρ : ℝ}
    (hy0 : ∀ k, 0 ≤ y k) (hε : Tendsto ε atTop (𝓝 0)) (hρ0 : 0 ≤ ρ) (hρ1 : ρ < 1)
    (h : ∀ k, y (k + 1) ≤ ε k + ρ * y k) : Tendsto y atTop (𝓝 0) := by
  rw [Metric.tendsto_atTop]
  intro δ hδ
  have hδ' : 0 < δ * (1 - ρ) / 2 := by
    have : 0 < 1 - ρ := by linarith
    positivity
  obtain ⟨N, hN⟩ := (Metric.tendsto_atTop.mp hε) _ hδ'
  have hclaim : ∀ j : ℕ, y (N + j) ≤ ρ ^ j * y N + δ / 2 := by
    intro j
    induction j with
    | zero => simp; linarith
    | succ j ih =>
      have hεj : ε (N + j) ≤ δ * (1 - ρ) / 2 := by
        have := hN (N + j) (by omega)
        rw [Real.dist_eq, sub_zero] at this
        exact (le_abs_self _).trans this.le
      have := h (N + j)
      rw [show N + (j + 1) = N + j + 1 by omega, pow_succ]
      nlinarith [mul_le_mul_of_nonneg_left ih hρ0]
  have hpow : Tendsto (fun j : ℕ => ρ ^ j * y N) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one hρ0 hρ1).mul_const (y N)
  obtain ⟨J, hJ⟩ := (Metric.tendsto_atTop.mp hpow) (δ / 2) (by linarith)
  refine ⟨N + J, fun k hk => ?_⟩
  obtain ⟨j, rfl⟩ : ∃ j, k = N + j := ⟨k - N, by omega⟩
  have h1 := hclaim j
  have h2 := hJ j (by omega)
  rw [Real.dist_eq, sub_zero] at h2 ⊢
  rw [abs_of_nonneg (hy0 _)]
  have := (le_abs_self (ρ ^ j * y N)).trans_lt h2
  linarith

end Sequences

section C1

variable {q : ℝ} {k : ℕ} {b : ℕ → ℝ}

/-- The C1-type recurrence with offset `k`: `[m+k]_q · b_{m+2} = b_{m+1} + b_m`.
C1 is `k = 2`. -/
abbrev IsC1Solution (q : ℝ) (k : ℕ) (b : ℕ → ℝ) : Prop :=
  IsC1SolutionRing (qIntBal q) k b

/-- **The derived linear coefficient** `B_k = (k − 1 − log_q(q − q⁻¹))/2`. -/
noncomputable def linCoeff (q : ℝ) (k : ℕ) : ℝ := ((k : ℝ) - 1 - logb q (q - q⁻¹)) / 2

end C1

end C1GevreyLinearCoeff
