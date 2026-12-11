/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import BraidKnotOctonion.SecondMomentKernelVanishes
import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal
import HeckeTemperleyLieb.MixedCumulantTiltBounds
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Tactic.IntervalCases

/-!
# Arbitrary-Tilt Mixed Cumulants, Quadratic Taylor Remainder, and Certified `KernelPincerLegs` (`qou-4wl1`)

Transcendental / analytic half (placed inside `QOU/Transcendental/` per `qou-dk7p`) of the
`qou-4wl1` Leg `[A3]` remainder-domination package for the Young-diagram covariance-kernel pincer:

1. **§1 — Exact First & Second Derivatives of `tiltedMean k` at Arbitrary Tilt `θ ∈ ℝ`:**
   Extends `YoungDiagramKernelPincer.hasDerivAt_tiltedMean_zero` from `θ = 0` to every `θ ∈ ℝ`,
   proving `HasDerivAt (tiltedMean k) (tiltedCov k θ) θ` and
   `HasDerivAt (tiltedCov k) (tiltedCumulant3 k θ) θ`, together with the exact centred
   third-cumulant representation
   `tiltedCumulant3 k θ = E_{2+θ}[(ln f - E_{2+θ}[ln f])² (ω₃ - g_k(θ))]`.

2. **§2 — Quadratic Mean-Value Remainder Sandwich & Endpoint Cumulant Reduction for Leg `[A3]`:**
   Proves via `monotoneOn_of_deriv_nonneg` on `Set.Icc 0 1` that if
   `m ≤ tiltedCumulant3 k θ ≤ M` for all `θ ∈ [0, 1]`, then
   `(1 / 2) * m ≤ tiltedMean k 1 - covLnF k ≤ (1 / 2) * M`. Consequently:
   - uniform cumulant bound `|tiltedCumulant3 k θ| ≤ -2 * covLnF k` on `[0, 1]` implies
     `KernelPincerLegs k` (`kernelPincerLegs_of_cumulant3_abs_bound`);
   - positivity plus endpoint dominance `0 ≤ tiltedCumulant3 k θ ≤ tiltedCumulant3 k 0 < -2 * covLnF k`
     on `[0, 1]` (observed across `4 ≤ k ≤ 35`) yields the strict sandwich
     `0 ≤ tiltedMean k 1 - covLnF k` and `|tiltedMean k 1 - covLnF k| < -covLnF k`.

3. **§3 — Unconditional Structural Binary-Log Certificate (`3 ≤ k ≤ 14`, `0 sorry`):**
   Defines a structural-recursion binary floor logarithm `binLogFloor` and uses `Real.log_two_gt_d9`
   to construct a kernel-decidable integer proposition `PincerCertProp Q fuel k`, proving
   unconditionally for all `3 ≤ k ≤ 14`:
   - `covLnF_neg_of_le_fourteen : covLnF k < 0` (strict Leg `[A2]`),
   - `leg_A3_strict_of_le_fourteen : |tiltedMean k 1 - covLnF k| < -(covLnF k)` (strict Leg `[A3]`),
   - `kernelPincerLegs_of_le_fourteen : KernelPincerLegs k` (the first `KernelPincerLegs` theorems
     certified over the real logarithm in Lean).

-- Ref: [sniady2006asymptotics] P. Śniady, Adv. Math. 206 (2006), 321–366.
-- Ref: [ivanov-olshanski2003] V. Ivanov and G. Olshanski, NATO Sci. Ser. II 2001 (arXiv:math/0304010).
-/

set_option autoImplicit false

open scoped BigOperators

namespace QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds

open QOU.BraidsAndKnots
open QOU.BraidsAndKnots.YoungDiagramKernel
open QOU.BraidsAndKnots.YoungDiagramTransposeBridge
open QOU.BraidsAndKnots.YoungDiagramKernelPincer
open QOU.BraidsAndKnots.SecondMomentKernelVanishes
open HeckeTemperleyLieb.MixedCumulantTiltBounds

/-! ## §1. Arbitrary-Tilt Mixed-Cumulant Derivatives of `tiltedMean` -/

/-- Unnormalised `m`-th log-dimension moment `Z_m(θ) = ∑_{λ ⊢ k} f^{2+θ} (ln f)^m`. -/
noncomputable def tiltLogMoment (k : ℕ) (θ : ℝ) (m : ℕ) : ℝ :=
  ((partsOf k).map (fun l => tilt θ (sytDim l) * Real.log (sytDim l) ^ m)).sum

/-- Unnormalised `m`-th mixed `(ln f)^m · ω₃` moment `W_m(θ) = ∑_{λ ⊢ k} f^{2+θ} (ln f)^m ω₃(λ)`. -/
noncomputable def tiltLogOmegaMoment (k : ℕ) (θ : ℝ) (m : ℕ) : ℝ :=
  ((partsOf k).map (fun l =>
    tilt θ (sytDim l) * Real.log (sytDim l) ^ m * (omega3 k l : ℝ))).sum

/-- At `m = 0`, `tiltLogMoment k θ 0` is `tiltNorm k θ`. -/
theorem tiltLogMoment_zero_m (k : ℕ) (θ : ℝ) :
    tiltLogMoment k θ 0 = tiltNorm k θ := by
  unfold tiltLogMoment tiltNorm
  refine congrArg List.sum (List.map_congr_left fun l _ => ?_)
  simp

/-- At `m = 0`, `tiltLogOmegaMoment k θ 0` is `tiltOmega k θ`. -/
theorem tiltLogOmegaMoment_zero_m (k : ℕ) (θ : ℝ) :
    tiltLogOmegaMoment k θ 0 = tiltOmega k θ := by
  unfold tiltLogOmegaMoment tiltOmega
  refine congrArg List.sum (List.map_congr_left fun l _ => ?_)
  simp

/-- Term-by-term derivative `(d/dθ) Z_m(θ) = Z_{m+1}(θ)`. -/
theorem hasDerivAt_tiltLogMoment (k m : ℕ) (θ : ℝ) :
    HasDerivAt (fun t => tiltLogMoment k t m) (tiltLogMoment k θ (m + 1)) θ := by
  unfold tiltLogMoment
  refine hasDerivAt_list_sum (partsOf k) _ _ θ fun l _ => ?_
  have hd := (hasDerivAt_tilt (sytDim l) θ).mul_const (Real.log (sytDim l) ^ m)
  convert hd using 1
  simp only [pow_succ]
  ring

/-- Term-by-term derivative `(d/dθ) W_m(θ) = W_{m+1}(θ)`. -/
theorem hasDerivAt_tiltLogOmegaMoment (k m : ℕ) (θ : ℝ) :
    HasDerivAt (fun t => tiltLogOmegaMoment k t m) (tiltLogOmegaMoment k θ (m + 1)) θ := by
  unfold tiltLogOmegaMoment
  refine hasDerivAt_list_sum (partsOf k) _ _ θ fun l _ => ?_
  have hd := ((hasDerivAt_tilt (sytDim l) θ).mul_const
    (Real.log (sytDim l) ^ m)).mul_const (omega3 k l : ℝ)
  convert hd using 1
  simp only [pow_succ]
  ring

/-- Arbitrary-tilt covariance `Cov_{2+θ}(ln f, ω₃) = g_k'(θ)`. -/
noncomputable def tiltedCov (k : ℕ) (θ : ℝ) : ℝ :=
  clearedCumulant2
    (tiltLogMoment k θ 0) (tiltLogMoment k θ 1)
    (tiltLogOmegaMoment k θ 0) (tiltLogOmegaMoment k θ 1) / tiltLogMoment k θ 0 ^ 2

/-- Arbitrary-tilt third mixed cumulant `κ₃^{(2+θ)}(ln f, ln f, ω₃) = g_k''(θ)`. -/
noncomputable def tiltedCumulant3 (k : ℕ) (θ : ℝ) : ℝ :=
  clearedCumulant3
    (tiltLogMoment k θ 0) (tiltLogMoment k θ 1) (tiltLogMoment k θ 2)
    (tiltLogOmegaMoment k θ 0) (tiltLogOmegaMoment k θ 1) (tiltLogOmegaMoment k θ 2)
      / tiltLogMoment k θ 0 ^ 3

/-- `tiltLogMoment k θ 0` is strictly positive for `k ≥ 1`. -/
theorem tiltLogMoment_zero_pos (k : ℕ) (hk : 1 ≤ k) (θ : ℝ) :
    0 < tiltLogMoment k θ 0 := by
  rw [tiltLogMoment_zero_m]
  exact tiltNorm_pos k θ hk (YoungDiagramKernelDimPos.sytDim_pos_of_mem_partsOf k)

/-- At `θ = 0`, `tiltedCov k 0` coincides identically with `YoungDiagramKernelPincer.covLnF k`. -/
theorem tiltedCov_zero_eq_covLnF (k : ℕ) (hk : 1 ≤ k) :
    tiltedCov k 0 = covLnF k := by
  have hZ : tiltNorm k 0 ≠ 0 :=
    ne_of_gt (tiltNorm_pos k 0 hk (YoungDiagramKernelDimPos.sytDim_pos_of_mem_partsOf k))
  unfold tiltedCov clearedCumulant2 covLnF lnDimOmegaMoment lnDimMoment tiltedMean
  rw [tiltLogMoment_zero_m, tiltLogOmegaMoment_zero_m]
  have hm1 : tiltLogMoment k 0 1 =
      ((partsOf k).map (fun l => tilt 0 (sytDim l) * Real.log (sytDim l))).sum := by
    unfold tiltLogMoment
    refine congrArg List.sum (List.map_congr_left fun l _ => by simp)
  have hw1 : tiltLogOmegaMoment k 0 1 =
      ((partsOf k).map (fun l =>
        tilt 0 (sytDim l) * Real.log (sytDim l) * (omega3 k l : ℝ))).sum := by
    unfold tiltLogOmegaMoment
    refine congrArg List.sum (List.map_congr_left fun l _ => by simp)
  rw [hm1, hw1]
  field_simp [hZ]

/-- **First Derivative of `tiltedMean` at Arbitrary `θ ∈ ℝ`:** `g_k'(θ) = tiltedCov k θ`. -/
theorem hasDerivAt_tiltedMean (k : ℕ) (hk : 1 ≤ k) (θ : ℝ) :
    HasDerivAt (tiltedMean k) (tiltedCov k θ) θ := by
  have hZ0 : tiltLogMoment k θ 0 ≠ 0 := ne_of_gt (tiltLogMoment_zero_pos k hk θ)
  have heq : tiltedMean k = fun t => tiltLogOmegaMoment k t 0 / tiltLogMoment k t 0 := by
    funext t
    rw [tiltLogOmegaMoment_zero_m, tiltLogMoment_zero_m]
    rfl
  rw [heq]
  have hq := (hasDerivAt_tiltLogOmegaMoment k 0 θ).div (hasDerivAt_tiltLogMoment k 0 θ) hZ0
  convert hq using 1
  unfold tiltedCov clearedCumulant2
  ring

/-- **Second Derivative of `tiltedMean` at Arbitrary `θ ∈ ℝ`:** `g_k''(θ) = tiltedCumulant3 k θ`. -/
theorem hasDerivAt_tiltedCov (k : ℕ) (hk : 1 ≤ k) (θ : ℝ) :
    HasDerivAt (tiltedCov k) (tiltedCumulant3 k θ) θ := by
  have hZ0 : tiltLogMoment k θ 0 ≠ 0 := ne_of_gt (tiltLogMoment_zero_pos k hk θ)
  have hZsq : tiltLogMoment k θ 0 ^ 2 ≠ 0 := pow_ne_zero 2 hZ0
  have hdZ0 := hasDerivAt_tiltLogMoment k 0 θ
  have hdZ1 := hasDerivAt_tiltLogMoment k 1 θ
  have hdW0 := hasDerivAt_tiltLogOmegaMoment k 0 θ
  have hdW1 := hasDerivAt_tiltLogOmegaMoment k 1 θ
  have hnum :
      HasDerivAt
        (fun t => clearedCumulant2
          (tiltLogMoment k t 0) (tiltLogMoment k t 1)
          (tiltLogOmegaMoment k t 0) (tiltLogOmegaMoment k t 1))
        ((tiltLogMoment k θ 1 * tiltLogOmegaMoment k θ 1
            + tiltLogMoment k θ 0 * tiltLogOmegaMoment k θ 2)
          - (tiltLogOmegaMoment k θ 1 * tiltLogMoment k θ 1
            + tiltLogOmegaMoment k θ 0 * tiltLogMoment k θ 2)) θ := by
    unfold clearedCumulant2
    exact (hdZ0.mul hdW1).sub (hdW0.mul hdZ1)
  have hden :
      HasDerivAt (fun t => tiltLogMoment k t 0 ^ 2)
        (2 * tiltLogMoment k θ 0 * tiltLogMoment k θ 1) θ := by
    have hp := hdZ0.pow 2
    convert hp using 1
    ring
  have hq := hnum.div hden hZsq
  unfold tiltedCov
  convert hq using 1
  unfold tiltedCumulant3 clearedCumulant3 clearedCumulant2
  field_simp [hZ0]
  ring

/-- **Exact Centred Mixed-Cumulant Representation of `tiltedCumulant3`:**
`tiltedCumulant3 k θ = E_{2+θ}[(ln f - E_{2+θ}[ln f])² (ω₃ - g_k(θ))]`. -/
theorem tiltedCumulant3_eq_centered (k : ℕ) (hk : 1 ≤ k) (θ : ℝ) :
    tiltedCumulant3 k θ =
      (∑ l ∈ (partsOf k).toFinset,
        tilt θ (sytDim l)
          * (Real.log (sytDim l) - tiltLogMoment k θ 1 / tiltLogMoment k θ 0) ^ 2
          * ((omega3 k l : ℝ) - tiltedMean k θ)) / tiltLogMoment k θ 0 := by
  have hnd : (partsOf k).Nodup := partsFuel_nodup k k k
  have hZ0 : tiltLogMoment k θ 0 ≠ 0 := ne_of_gt (tiltLogMoment_zero_pos k hk θ)
  let s := (partsOf k).toFinset
  let w : List ℕ → ℝ := fun l => tilt θ (sytDim l)
  let L : List ℕ → ℝ := fun l => Real.log (sytDim l)
  let Ω : List ℕ → ℝ := fun l => (omega3 k l : ℝ)
  have hmZ : ∀ m : ℕ, momentZ s w L m = tiltLogMoment k θ m := by
    intro m
    unfold momentZ tiltLogMoment
    exact List.sum_toFinset (fun l => w l * L l ^ m) hnd
  have hmW : ∀ m : ℕ, momentW s w L Ω m = tiltLogOmegaMoment k θ m := by
    intro m
    unfold momentW tiltLogOmegaMoment
    exact List.sum_toFinset (fun l => w l * L l ^ m * Ω l) hnd
  have hZ_fin : momentZ s w L 0 ≠ 0 := by rwa [hmZ 0]
  have hfield := field_centered_cumulant3_eq s w L Ω hZ_fin
  dsimp only at hfield
  rw [hmZ 0, hmZ 1, hmZ 2, hmW 0, hmW 1, hmW 2] at hfield
  have hg : tiltLogOmegaMoment k θ 0 / tiltLogMoment k θ 0 = tiltedMean k θ := by
    rw [tiltLogOmegaMoment_zero_m, tiltLogMoment_zero_m]
    rfl
  rw [hg] at hfield
  unfold tiltedCumulant3
  exact hfield.symm

/-! ## §2. Quadratic Mean-Value Remainder Bounds & Endpoint Cumulant Reduction -/

/-- General twice-differentiable lower Taylor remainder bound on `[0, 1]`:
if `g 0 = 0` and `m ≤ g'' θ` for all `θ ∈ [0, 1]`, then `(1 / 2) * m ≤ g 1 - g' 0`. -/
theorem half_mul_le_remainder_of_second_deriv_ge
    (g g' g'' : ℝ → ℝ) (m : ℝ)
    (hg0 : g 0 = 0)
    (hd1 : ∀ θ : ℝ, HasDerivAt g (g' θ) θ)
    (hd2 : ∀ θ : ℝ, HasDerivAt g' (g'' θ) θ)
    (hlo : ∀ θ ∈ Set.Icc (0 : ℝ) 1, m ≤ g'' θ) :
    (1 / 2 : ℝ) * m ≤ g 1 - g' 0 := by
  let Ψ' : ℝ → ℝ := fun θ => g' θ - g' 0 - m * θ
  have hdΨ' : ∀ θ : ℝ, HasDerivAt Ψ' (g'' θ - m) θ := by
    intro θ
    have hm : HasDerivAt (fun t : ℝ => m * t) m θ := by
      simpa using (hasDerivAt_id θ).const_mul m
    exact ((hd2 θ).sub_const (g' 0)).sub hm
  have hdiffΨ' : Differentiable ℝ Ψ' := fun θ => (hdΨ' θ).differentiableAt
  have hmonoΨ' : MonotoneOn Ψ' (Set.Icc 0 1) := by
    refine monotoneOn_of_deriv_nonneg (convex_Icc 0 1) hdiffΨ'.continuous.continuousOn
      hdiffΨ'.differentiableOn ?_
    intro θ hθ
    rw [(hdΨ' θ).deriv]
    have hmem : θ ∈ Set.Icc (0 : ℝ) 1 := interior_subset hθ
    linarith [hlo θ hmem]
  let Ψ : ℝ → ℝ := fun θ => g θ - θ * g' 0 - (1 / 2 : ℝ) * m * θ ^ 2
  have hdΨ : ∀ θ : ℝ, HasDerivAt Ψ (Ψ' θ) θ := by
    intro θ
    have hlin : HasDerivAt (fun t : ℝ => t * g' 0) (g' 0) θ := by
      simpa using (hasDerivAt_id θ).mul_const (g' 0)
    have hquad : HasDerivAt (fun t : ℝ => (1 / 2 : ℝ) * m * t ^ 2) (m * θ) θ := by
      have hp := ((hasDerivAt_id θ).pow 2).const_mul ((1 / 2 : ℝ) * m)
      convert hp using 1
      simp only [id]
      ring
    exact ((hd1 θ).sub hlin).sub hquad
  have hdiffΨ : Differentiable ℝ Ψ := fun θ => (hdΨ θ).differentiableAt
  have hmonoΨ : MonotoneOn Ψ (Set.Icc 0 1) := by
    refine monotoneOn_of_deriv_nonneg (convex_Icc 0 1) hdiffΨ.continuous.continuousOn
      hdiffΨ.differentiableOn ?_
    intro θ hθ
    rw [(hdΨ θ).deriv]
    have hmem : θ ∈ Set.Icc (0 : ℝ) 1 := interior_subset hθ
    have h0mem : (0 : ℝ) ∈ Set.Icc (0 : ℝ) 1 := ⟨le_rfl, zero_le_one⟩
    have hle := hmonoΨ' h0mem hmem hmem.1
    have hΨ'0 : Ψ' 0 = 0 := by simp [Ψ']
    linarith
  have h01 : Ψ 0 ≤ Ψ 1 := hmonoΨ ⟨le_rfl, zero_le_one⟩ ⟨zero_le_one, le_rfl⟩ zero_le_one
  have hΨ0 : Ψ 0 = 0 := by simp [Ψ, hg0]
  have hΨ1 : Ψ 1 = g 1 - g' 0 - (1 / 2 : ℝ) * m := by
    dsimp only [Ψ]
    ring
  linarith

/-- Symmetric upper Taylor remainder bound on `[0, 1]`:
if `g 0 = 0` and `g'' θ ≤ M` for all `θ ∈ [0, 1]`, then `g 1 - g' 0 ≤ (1 / 2) * M`. -/
theorem remainder_le_half_mul_of_second_deriv_le
    (g g' g'' : ℝ → ℝ) (M : ℝ)
    (hg0 : g 0 = 0)
    (hd1 : ∀ θ : ℝ, HasDerivAt g (g' θ) θ)
    (hd2 : ∀ θ : ℝ, HasDerivAt g' (g'' θ) θ)
    (hhi : ∀ θ ∈ Set.Icc (0 : ℝ) 1, g'' θ ≤ M) :
    g 1 - g' 0 ≤ (1 / 2 : ℝ) * M := by
  have hneg := half_mul_le_remainder_of_second_deriv_ge
    (fun θ => -g θ) (fun θ => -g' θ) (fun θ => -g'' θ) (-M)
    (by simp [hg0])
    (fun θ => (hd1 θ).neg)
    (fun θ => (hd2 θ).neg)
    (fun θ hθ => neg_le_neg (hhi θ hθ))
  linarith

/-- **Two-Sided Third-Cumulant Remainder Sandwich for `tiltedMean k` (`k ≥ 1`).**
If `m ≤ tiltedCumulant3 k θ ≤ M` across `θ ∈ [0, 1]`, then
`(1 / 2) * m ≤ tiltedMean k 1 - covLnF k ≤ (1 / 2) * M`. -/
theorem tiltedMean_remainder_in_Icc (k : ℕ) (hk : 1 ≤ k) {m M : ℝ}
    (hlo : ∀ θ ∈ Set.Icc (0 : ℝ) 1, m ≤ tiltedCumulant3 k θ)
    (hhi : ∀ θ ∈ Set.Icc (0 : ℝ) 1, tiltedCumulant3 k θ ≤ M) :
    (1 / 2 : ℝ) * m ≤ tiltedMean k 1 - covLnF k ∧
      tiltedMean k 1 - covLnF k ≤ (1 / 2 : ℝ) * M := by
  have hc0 : tiltedCov k 0 = covLnF k := tiltedCov_zero_eq_covLnF k hk
  rw [← hc0]
  exact ⟨
    half_mul_le_remainder_of_second_deriv_ge
      (tiltedMean k) (tiltedCov k) (tiltedCumulant3 k) m
      (tiltedMean_theta_zero k) (hasDerivAt_tiltedMean k hk) (hasDerivAt_tiltedCov k hk) hlo,
    remainder_le_half_mul_of_second_deriv_le
      (tiltedMean k) (tiltedCov k) (tiltedCumulant3 k) M
      (tiltedMean_theta_zero k) (hasDerivAt_tiltedMean k hk) (hasDerivAt_tiltedCov k hk) hhi⟩

/-- **Mixed-Cumulant Reduction of `KernelPincerLegs k` (`qou-4wl1` Core Analytic Reduction).**
If `covLnF k ≤ 0` and `|tiltedCumulant3 k θ| ≤ -2 * covLnF k` for all `θ ∈ [0, 1]`, then
`KernelPincerLegs k` holds (and hence `kernelValue k ≤ 0`). -/
theorem kernelPincerLegs_of_cumulant3_abs_bound (k : ℕ) (hk : 1 ≤ k)
    (hA2 : covLnF k ≤ 0)
    (hcum : ∀ θ ∈ Set.Icc (0 : ℝ) 1, |tiltedCumulant3 k θ| ≤ -2 * covLnF k) :
    KernelPincerLegs k := by
  have hsand := tiltedMean_remainder_in_Icc k hk
    (m := 2 * covLnF k) (M := -2 * covLnF k)
    (fun θ hθ => by have h := (abs_le.mp (hcum θ hθ)).1; linarith)
    (fun θ hθ => (abs_le.mp (hcum θ hθ)).2)
  refine {
    mean_zero := tiltedMean_theta_zero k
    leg_A2 := hA2
    leg_A3 := abs_le.mpr ⟨by linarith [hsand.1], by linarith [hsand.2]⟩
  }

/-- **Strict Endpoint-Cumulant Sandwich (`4 ≤ k ≤ 35` Regime):**
Whenever `0 ≤ tiltedCumulant3 k θ ≤ tiltedCumulant3 k 0` on `θ ∈ [0, 1]` and
`tiltedCumulant3 k 0 < -2 * covLnF k`, the Taylor remainder is nonnegative and strictly dominated:
`0 ≤ tiltedMean k 1 - covLnF k` and `|tiltedMean k 1 - covLnF k| < -covLnF k`. -/
theorem strict_leg_A3_of_endpoint_cumulant3_sandwich (k : ℕ) (hk : 1 ≤ k)
    (hpos : ∀ θ ∈ Set.Icc (0 : ℝ) 1, 0 ≤ tiltedCumulant3 k θ)
    (hmax : ∀ θ ∈ Set.Icc (0 : ℝ) 1, tiltedCumulant3 k θ ≤ tiltedCumulant3 k 0)
    (hdom : tiltedCumulant3 k 0 < -2 * covLnF k) :
    0 ≤ tiltedMean k 1 - covLnF k ∧ |tiltedMean k 1 - covLnF k| < -covLnF k := by
  have hsand := tiltedMean_remainder_in_Icc k hk hpos hmax
  have hlo : 0 ≤ tiltedMean k 1 - covLnF k := by linarith [hsand.1]
  have hhi : tiltedMean k 1 - covLnF k < -covLnF k := by linarith [hsand.2, hdom]
  exact ⟨hlo, abs_lt.mpr ⟨by linarith [hlo, hhi], hhi⟩⟩

/-! ## §3. Unconditional Structural Binary-Log Certificate (`3 ≤ k ≤ 14`, `0 sorry`) -/

/-- Structural-recursion floor of `log₂ x` with fuel `fuel` (pure kernel `iota`-reducible). -/
def binLogFloor : ℕ → ℕ → ℕ
  | 0, _ => 0
  | _ + 1, 0 => 0
  | _ + 1, 1 => 0
  | fuel + 1, x => binLogFloor fuel (x / 2) + 1

/-- Lower power bound: `2 ^ binLogFloor fuel x ≤ x` for every `fuel` and `1 ≤ x`. -/
theorem pow_binLogFloor_le : ∀ (fuel x : ℕ), 1 ≤ x → 2 ^ binLogFloor fuel x ≤ x
  | 0, x, hx => by simp [binLogFloor, hx]
  | fuel + 1, 0, hx => by omega
  | fuel + 1, 1, _ => by simp [binLogFloor]
  | fuel + 1, x + 2, _ => by
      have hdiv : 1 ≤ (x + 2) / 2 := by omega
      have ih := pow_binLogFloor_le fuel ((x + 2) / 2) hdiv
      have hstep : binLogFloor (fuel + 1) (x + 2) = binLogFloor fuel ((x + 2) / 2) + 1 := rfl
      rw [hstep, Nat.pow_succ]
      omega

/-- Upper power bound: `x < 2 ^ (binLogFloor fuel x + 1)` whenever `x < 2 ^ (fuel + 1)`. -/
theorem lt_pow_binLogFloor_succ :
    ∀ (fuel x : ℕ), x < 2 ^ (fuel + 1) → x < 2 ^ (binLogFloor fuel x + 1)
  | 0, x, hx => by simpa [binLogFloor] using hx
  | fuel + 1, 0, _ => by simp [binLogFloor]
  | fuel + 1, 1, _ => by simp [binLogFloor]
  | fuel + 1, x + 2, hx => by
      have hpow : 2 ^ (fuel + 1 + 1) = 2 ^ (fuel + 1) * 2 := Nat.pow_succ 2 (fuel + 1)
      have hdiv_lt : (x + 2) / 2 < 2 ^ (fuel + 1) := by omega
      have ih := lt_pow_binLogFloor_succ fuel ((x + 2) / 2) hdiv_lt
      have hstep : binLogFloor (fuel + 1) (x + 2) = binLogFloor fuel ((x + 2) / 2) + 1 := rfl
      rw [hstep, Nat.pow_succ]
      omega

/-- Elementary factorial upper bound `n! < 2 ^ (n * n + 1)`. -/
theorem factorial_lt_two_pow_sq : ∀ n : ℕ, n.factorial < 2 ^ (n * n + 1)
  | 0 => by decide
  | n + 1 => by
      have ih := factorial_lt_two_pow_sq n
      have hn : n + 1 ≤ 2 ^ (n + 1) := le_of_lt (Nat.lt_two_pow_self)
      have hmul : (n + 1) * n.factorial < 2 ^ (n + 1) * 2 ^ (n * n + 1) :=
        Nat.mul_lt_mul_of_le_of_lt hn ih (Nat.pos_of_ne_zero (by positivity))
      have hexp : (n + 1) + (n * n + 1) ≤ (n + 1) * (n + 1) + 1 := by nlinarith
      have hpow : 2 ^ ((n + 1) + (n * n + 1)) ≤ 2 ^ ((n + 1) * (n + 1) + 1) :=
        Nat.pow_le_pow_right (by decide : 1 ≤ 2) hexp
      rw [← Nat.pow_add] at hmul
      rw [Nat.factorial_succ]
      exact lt_of_lt_of_le hmul hpow

/-- For any `l ∈ partsOf k`, `(sytDim l)^Q < 2 ^ (Q * (k * k + 1) + 1)`. -/
theorem sytDim_pow_lt_two_pow (Q k : ℕ) (l : List ℕ) (hl : l ∈ partsOf k) :
    sytDim l ^ Q < 2 ^ (Q * (k * k + 1) + 1) := by
  obtain ⟨hsum, _, _⟩ := partsOf_facts k l hl
  have hdim_le : sytDim l ≤ k.factorial := by
    unfold sytDim
    rw [hsum]
    exact Nat.div_le_self k.factorial (hookProd l)
  have hlt : sytDim l < 2 ^ (k * k + 1) := lt_of_le_of_lt hdim_le (factorial_lt_two_pow_sq k)
  by_cases hQ0 : Q = 0
  · subst hQ0
    simp
  · have hpow_lt : sytDim l ^ Q < (2 ^ (k * k + 1)) ^ Q :=
      Nat.pow_lt_pow_left hlt hQ0
    rw [← Nat.pow_mul, Nat.mul_comm] at hpow_lt
    exact lt_of_lt_of_le hpow_lt
      (Nat.pow_le_pow_right (by decide : 1 ≤ 2) (Nat.le_succ _))

/-- Branch-signed structural binary-logarithm numerator coefficient at fuel `fuel`. -/
def log2UpperCoeff (Q fuel f : ℕ) (w3 : ℤ) : ℕ :=
  if f ≤ 1 then 0
  else if 0 ≤ w3 then binLogFloor fuel (f ^ Q) + 1
  else binLogFloor fuel (f ^ Q)

/-- Computable integer upper-bound numerator for `Q · k! · covLnF k / ln 2` at fuel `Q * (k * k + 1)`. -/
def covLnUpperNum (Q k : ℕ) : ℤ :=
  let fuel := Q * (k * k + 1)
  ((partsOf k).map (fun l =>
    (sytDim l : ℤ) ^ 2 * omega3 k l
      * (log2UpperCoeff Q fuel (sytDim l) (omega3 k l) : ℤ))).sum

/-- Two-sided binary-power bounds on `Real.log f` for `2 ≤ f`, `1 ≤ Q`, and `f^Q < 2^(fuel + 1)`. -/
theorem log_bounds_of_binLogFloor {Q fuel f : ℕ} (hQ : 1 ≤ Q) (hf : 2 ≤ f)
    (hfuel : f ^ Q < 2 ^ (fuel + 1)) :
    (binLogFloor fuel (f ^ Q) : ℝ) / (Q : ℝ) * Real.log 2 ≤ Real.log f ∧
      Real.log f ≤ ((binLogFloor fuel (f ^ Q) + 1 : ℕ) : ℝ) / (Q : ℝ) * Real.log 2 := by
  have hQ_pos : (0 : ℝ) < (Q : ℝ) := by exact_mod_cast (by omega : 0 < Q)
  have hfQ_ge1 : 1 ≤ f ^ Q := Nat.one_le_pow Q f (by omega)
  have hpow_lo : 2 ^ binLogFloor fuel (f ^ Q) ≤ f ^ Q := pow_binLogFloor_le fuel (f ^ Q) hfQ_ge1
  have hpow_hi : f ^ Q < 2 ^ (binLogFloor fuel (f ^ Q) + 1) := lt_pow_binLogFloor_succ fuel (f ^ Q) hfuel
  have h2pow_pos : (0 : ℝ) < ((2 ^ binLogFloor fuel (f ^ Q) : ℕ) : ℝ) := by
    exact_mod_cast (Nat.pow_pos (by decide : 0 < 2) : 0 < 2 ^ binLogFloor fuel (f ^ Q))
  have hfQ_rpos : (0 : ℝ) < ((f ^ Q : ℕ) : ℝ) := by exact_mod_cast (by omega : 0 < f ^ Q)
  have hlog_lo :
      Real.log ((2 ^ binLogFloor fuel (f ^ Q) : ℕ) : ℝ) ≤ Real.log ((f ^ Q : ℕ) : ℝ) :=
    Real.log_le_log h2pow_pos (by exact_mod_cast hpow_lo)
  have hlog_hi :
      Real.log ((f ^ Q : ℕ) : ℝ) ≤ Real.log ((2 ^ (binLogFloor fuel (f ^ Q) + 1) : ℕ) : ℝ) :=
    Real.log_le_log hfQ_rpos (by exact_mod_cast (le_of_lt hpow_hi))
  simp only [Nat.cast_pow, Nat.cast_ofNat, Real.log_pow] at hlog_lo hlog_hi
  constructor
  · rw [div_mul_eq_mul_div, div_le_iff₀ hQ_pos]
    linarith
  · rw [div_mul_eq_mul_div, le_div_iff₀ hQ_pos]
    linarith

/-- Per-partition upper bound on `tilt 0 f * ln f * ω₃` via `log2UpperCoeff`. -/
theorem term_log_omega3_le_upperCoeff {Q fuel f : ℕ} (hQ : 1 ≤ Q) (hf : 1 ≤ f)
    (hfuel : f ^ Q < 2 ^ (fuel + 1)) (w3 : ℤ) :
    tilt 0 f * Real.log f * (w3 : ℝ)
      ≤ (f : ℝ) ^ 2 * (w3 : ℝ) * ((log2UpperCoeff Q fuel f w3 : ℝ) / (Q : ℝ) * Real.log 2) := by
  rw [tilt_zero]
  by_cases hf1 : f ≤ 1
  · have hfeq : f = 1 := by omega
    subst hfeq
    simp [log2UpperCoeff]
  · have hf2 : 2 ≤ f := by omega
    obtain ⟨hlo, hhi⟩ := log_bounds_of_binLogFloor hQ hf2 hfuel
    have hbr := branchSigned_term_le
      (w := (f : ℝ) ^ 2) (L := Real.log f)
      (ℓ := (binLogFloor fuel (f ^ Q) : ℝ) / (Q : ℝ) * Real.log 2)
      (u := ((binLogFloor fuel (f ^ Q) + 1 : ℕ) : ℝ) / (Q : ℝ) * Real.log 2)
      (Ω := (w3 : ℝ)) (sq_nonneg _) hlo hhi
    have hcond :
        (if (0 : ℝ) ≤ (w3 : ℝ)
          then ((binLogFloor fuel (f ^ Q) + 1 : ℕ) : ℝ) / (Q : ℝ) * Real.log 2
          else (binLogFloor fuel (f ^ Q) : ℝ) / (Q : ℝ) * Real.log 2)
        = (log2UpperCoeff Q fuel f w3 : ℝ) / (Q : ℝ) * Real.log 2 := by
      unfold log2UpperCoeff
      rw [if_neg hf1]
      have hiff : ((0 : ℝ) ≤ (w3 : ℝ)) ↔ (0 ≤ w3) := Int.cast_nonneg
      by_cases hw : 0 ≤ w3
      · rw [if_pos (hiff.mpr hw), if_pos hw]
      · rw [if_neg (mt hiff.mp hw), if_neg hw]
    rw [hcond] at hbr
    linarith

/-- Sum-level upper bound: `covLnF k ≤ covLnUpperNum Q k / (Q · k!) * ln 2`. -/
theorem covLnF_le_covLnUpperNum (Q k : ℕ) (hQ : 1 ≤ Q) :
    covLnF k ≤ (covLnUpperNum Q k : ℝ) / ((Q : ℝ) * (k.factorial : ℝ)) * Real.log 2 := by
  have hQ_pos : (0 : ℝ) < (Q : ℝ) := by exact_mod_cast (by omega : 0 < Q)
  have hfac_pos : (0 : ℝ) < (k.factorial : ℝ) := by exact_mod_cast Nat.factorial_pos k
  have hf_pos := YoungDiagramKernelDimPos.sytDim_pos_of_mem_partsOf k
  let fuel := Q * (k * k + 1)
  have hsum_le :
      ((partsOf k).map (fun l =>
        tilt 0 (sytDim l) * Real.log (sytDim l) * (omega3 k l : ℝ))).sum
      ≤ (covLnUpperNum Q k : ℝ) / (Q : ℝ) * Real.log 2 := by
    have hlist :
        ∀ (L : List (List ℕ)),
          (∀ l ∈ L, 1 ≤ sytDim l ∧ sytDim l ^ Q < 2 ^ (fuel + 1)) →
          (L.map (fun l =>
            tilt 0 (sytDim l) * Real.log (sytDim l) * (omega3 k l : ℝ))).sum
          ≤ ((L.map (fun l =>
              (sytDim l : ℤ) ^ 2 * omega3 k l
                * (log2UpperCoeff Q fuel (sytDim l) (omega3 k l) : ℤ))).sum : ℝ)
              / (Q : ℝ) * Real.log 2 := by
      intro L
      induction L with
      | nil =>
          intro _
          simp
      | cons a t ih =>
          intro hL
          simp only [List.map_cons, List.sum_cons, Int.cast_add, Int.cast_mul, Int.cast_pow,
            Int.cast_natCast]
          obtain ⟨ha1, hafuel⟩ := hL a List.mem_cons_self
          have ha := term_log_omega3_le_upperCoeff hQ ha1 hafuel (omega3 k a)
          have ht := ih fun l hl => hL l (List.mem_cons_of_mem a hl)
          have hsplit :
              ((sytDim a : ℝ) ^ 2 * (omega3 k a : ℝ)
                  * (log2UpperCoeff Q fuel (sytDim a) (omega3 k a) : ℝ)
                + ((List.map (fun l =>
                    (sytDim l : ℤ) ^ 2 * omega3 k l
                      * (log2UpperCoeff Q fuel (sytDim l) (omega3 k l) : ℤ)) t).sum : ℝ))
                / (Q : ℝ) * Real.log 2
              = (sytDim a : ℝ) ^ 2 * (omega3 k a : ℝ)
                  * ((log2UpperCoeff Q fuel (sytDim a) (omega3 k a) : ℝ) / (Q : ℝ) * Real.log 2)
                + ((List.map (fun l =>
                    (sytDim l : ℤ) ^ 2 * omega3 k l
                      * (log2UpperCoeff Q fuel (sytDim l) (omega3 k l) : ℤ)) t).sum : ℝ)
                  / (Q : ℝ) * Real.log 2 := by
            field_simp [ne_of_gt hQ_pos]
          rw [hsplit]
          linarith
    exact hlist (partsOf k) fun l hl => ⟨hf_pos l hl, sytDim_pow_lt_two_pow Q k l hl⟩
  unfold covLnF lnDimOmegaMoment
  rw [tiltedMean_theta_zero k, mul_zero, sub_zero,
    tiltNorm_theta_zero_eq_factorial k]
  have hdiv := div_le_div_of_nonneg_right hsum_le (le_of_lt hfac_pos)
  convert hdiv using 1
  field_simp [ne_of_gt hQ_pos, ne_of_gt hfac_pos]

/-- At `θ = 1`, `tiltNorm k 1 = (cubeSum k : ℝ)` (`f² · exp(ln f) = f³`). -/
theorem tiltNorm_one_eq_cubeSum (k : ℕ) :
    tiltNorm k 1 = (cubeSum k : ℝ) := by
  have hf := YoungDiagramKernelDimPos.sytDim_pos_of_mem_partsOf k
  have hcast : ((cubeSum k : ℤ) : ℝ) =
      ((partsOf k).map (fun l => ((sytDim l : ℝ)) ^ 3)).sum := by
    unfold cubeSum
    rw [Int.cast_list_sum, List.map_map]
    refine congrArg List.sum (List.map_congr_left fun l _ => ?_)
    simp only [Function.comp_apply]
    push_cast
    ring
  rw [hcast]
  unfold tiltNorm
  refine congrArg List.sum (List.map_congr_left fun l hl => ?_)
  have hfl : (0 : ℝ) < (sytDim l : ℝ) := by exact_mod_cast hf l hl
  unfold tilt
  rw [one_mul, Real.exp_log hfl]
  ring

/-- Kernel-decidable pure-`ℤ` proposition certifying both strict pincer legs at resolution `Q`. -/
def PincerCertProp (Q k : ℕ) : Prop :=
  kernelValue k < 0 ∧ covLnUpperNum Q k < 0 ∧
    2 * covLnUpperNum Q k * 6931471803 * cubeSum k <
      kernelValue k * (Q : ℤ) * (k.factorial : ℤ) * 10000000000

/-- Decidability instance for `PincerCertProp Q k` (pure `ℤ` inequality conjunction). -/
instance instDecidablePincerCertProp (Q k : ℕ) : Decidable (PincerCertProp Q k) := by
  unfold PincerCertProp
  infer_instance

/-- Soundness of `PincerCertProp`: if `PincerCertProp Q k` holds (`Q ≥ 1`, `k ≥ 1`), then
`covLnF k < 0` AND `|tiltedMean k 1 - covLnF k| < -(covLnF k)`. -/
theorem strict_pincer_legs_of_cert {Q k : ℕ} (hQ : 1 ≤ Q) (hk : 1 ≤ k)
    (hcert : PincerCertProp Q k) :
    covLnF k < 0 ∧ |tiltedMean k 1 - covLnF k| < -(covLnF k) := by
  obtain ⟨hkv_int, hup_int, hineq_int⟩ := hcert
  have hf := YoungDiagramKernelDimPos.sytDim_pos_of_mem_partsOf k
  have hZ1_pos : 0 < tiltNorm k 1 := tiltNorm_pos k 1 hk hf
  have hcs_pos : (0 : ℝ) < (cubeSum k : ℝ) := by rwa [← tiltNorm_one_eq_cubeSum]
  have hQ_pos : (0 : ℝ) < (Q : ℝ) := by exact_mod_cast (by omega : 0 < Q)
  have hfac_pos : (0 : ℝ) < (k.factorial : ℝ) := by exact_mod_cast Nat.factorial_pos k
  have hkv_r : (kernelValue k : ℝ) < 0 := by exact_mod_cast hkv_int
  have hup_r : (covLnUpperNum Q k : ℝ) < 0 := by exact_mod_cast hup_int
  have hineq_r :
      2 * (covLnUpperNum Q k : ℝ) * 6931471803 * (cubeSum k : ℝ) <
        (kernelValue k : ℝ) * (Q : ℝ) * (k.factorial : ℝ) * 10000000000 := by
    exact_mod_cast hineq_int
  have hln2_gt : (6931471803 : ℝ) / 10000000000 < Real.log 2 := by
    linarith [Real.log_two_gt_d9]
  have hcov_le := covLnF_le_covLnUpperNum Q k hQ
  have hden_pos : (0 : ℝ) < (Q : ℝ) * (k.factorial : ℝ) := mul_pos hQ_pos hfac_pos
  have hfrac_neg : (covLnUpperNum Q k : ℝ) / ((Q : ℝ) * (k.factorial : ℝ)) < 0 :=
    div_neg_of_neg_of_pos hup_r hden_pos
  have hcov_lt_rat :
      covLnF k <
        (covLnUpperNum Q k : ℝ) / ((Q : ℝ) * (k.factorial : ℝ))
          * ((6931471803 : ℝ) / 10000000000) := by
    have hmul := mul_lt_mul_of_neg_left hln2_gt hfrac_neg
    linarith
  have hcov_neg : covLnF k < 0 := by
    have hrat_neg :
        (covLnUpperNum Q k : ℝ) / ((Q : ℝ) * (k.factorial : ℝ))
          * ((6931471803 : ℝ) / 10000000000) < 0 :=
      mul_neg_of_neg_of_pos hfrac_neg (by norm_num)
    linarith
  have hg1_eq : tiltedMean k 1 = (kernelValue k : ℝ) / (cubeSum k : ℝ) := by
    unfold tiltedMean
    rw [tiltOmega_one_eq_kernelValue k hf, tiltNorm_one_eq_cubeSum]
  have hg1_neg : tiltedMean k 1 < 0 := by
    rw [hg1_eq]
    exact div_neg_of_neg_of_pos hkv_r hcs_pos
  have h2cov_lt_g1 : 2 * covLnF k < tiltedMean k 1 := by
    rw [hg1_eq]
    have hrat_lt :
        2 * ((covLnUpperNum Q k : ℝ) / ((Q : ℝ) * (k.factorial : ℝ))
          * ((6931471803 : ℝ) / 10000000000))
        < (kernelValue k : ℝ) / (cubeSum k : ℝ) := by
      have hbig_pos : (0 : ℝ) < (Q : ℝ) * (k.factorial : ℝ) * 10000000000 :=
        mul_pos hden_pos (by norm_num)
      rw [show 2 * ((covLnUpperNum Q k : ℝ) / ((Q : ℝ) * (k.factorial : ℝ))
            * ((6931471803 : ℝ) / 10000000000))
          = (2 * (covLnUpperNum Q k : ℝ) * 6931471803)
              / ((Q : ℝ) * (k.factorial : ℝ) * 10000000000) by
        field_simp [ne_of_gt hQ_pos, ne_of_gt hfac_pos]]
      rw [div_lt_div_iff₀ hbig_pos hcs_pos]
      linarith
    linarith
  exact ⟨hcov_neg, (abs_sub_lt_neg_iff (tiltedMean k 1) (covLnF k)).mpr ⟨h2cov_lt_g1, hg1_neg⟩⟩

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 16000000 in
/-- **Kernel-evaluated `Q = 8` binary-logarithm certificate across `3 ≤ k ≤ 14`.** -/
theorem pincerCertProp_eight_of_le_fourteen (k : ℕ) (hk3 : 3 ≤ k) (hk14 : k ≤ 14) :
    PincerCertProp 8 k := by
  interval_cases k <;> decide

/-- **Unconditional Strict Leg `[A2]` (`covLnF k < 0`) for `3 ≤ k ≤ 14`.** -/
theorem covLnF_neg_of_le_fourteen (k : ℕ) (hk3 : 3 ≤ k) (hk14 : k ≤ 14) :
    covLnF k < 0 :=
  (strict_pincer_legs_of_cert (Q := 8) (by decide) (by omega)
    (pincerCertProp_eight_of_le_fourteen k hk3 hk14)).1

/-- **Unconditional Strict Leg `[A3]` (`|tiltedMean k 1 - covLnF k| < -covLnF k`) for `3 ≤ k ≤ 14` (`qou-4wl1`).** -/
theorem leg_A3_strict_of_le_fourteen (k : ℕ) (hk3 : 3 ≤ k) (hk14 : k ≤ 14) :
    |tiltedMean k 1 - covLnF k| < -(covLnF k) :=
  (strict_pincer_legs_of_cert (Q := 8) (by decide) (by omega)
    (pincerCertProp_eight_of_le_fourteen k hk3 hk14)).2

/-- **Unconditional `KernelPincerLegs k` Certification for `3 ≤ k ≤ 14` (`0 sorry`, `0` custom axioms).** -/
theorem kernelPincerLegs_of_le_fourteen (k : ℕ) (hk3 : 3 ≤ k) (hk14 : k ≤ 14) :
    KernelPincerLegs k where
  mean_zero := tiltedMean_theta_zero k
  leg_A2 := le_of_lt (covLnF_neg_of_le_fourteen k hk3 hk14)
  leg_A3 := le_of_lt (leg_A3_strict_of_le_fourteen k hk3 hk14)

end QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds
