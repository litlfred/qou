/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.LobTaylorFour
import QOU.Transcendental.BraidKnotOctonion.KashaevRatioExpansion
import QOU.Transcendental.BraidKnotOctonion.KashaevRatioExpansion.AbsLogKashaevProdRatioGaussian

/-!
# The Kashaev term ratio to quartic order

Stage 2 of the 4₁ `1/N` cut. `abs_log_kashaevProd_ratio_taylor` keeps the Gaussian and
bounds everything else crudely: its cubic error `M π²|u|³/(3N²)` is what limits
`KashaevConstantCut`. Here the cubic and quartic terms of `−(2N/π)Λ` and the linear and
quadratic terms of `log(2 sin θ)` are part of the model, and the remainders are

* `(2N/π)·M₅|Δ|⁵/120` (Λ to fourth order, `abs_Lob_taylor_four`),
* `M₃|Δ|³/6` (`log(2 sin)` to second order, `MathlibExt.abs_taylor_two_le`),
* `(π/6N)·M|Δ|` (the `cot` term, `abs_cot_sub_le`),

with `Δ = (k' − k)π/N`. On a window `|k' − k| ≲ √(N log N)` every one is `O(N^{-3/2})` up to logs.

Archimedean step: T2 abs_log_kashaevProd_ratio_quartic
-/

namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- The quartic model as a function of the base angle `θ`, the step `Δ` and `N`. -/
noncomputable def ratioQuarticPoly (θ Δ : ℝ) (N : ℕ) : ℝ :=
  -(2 * (N : ℝ) / π) * (-Real.log (2 * Real.sin θ) * Δ
      - (Real.cos θ / Real.sin θ) * (Δ ^ 2 / 2)
      + (1 / Real.sin θ ^ 2) * (Δ ^ 3 / 6)
      + (-2 * Real.cos θ / Real.sin θ ^ 3) * (Δ ^ 4 / 24))
    + ((Real.cos θ / Real.sin θ) * Δ + (-(1 / Real.sin θ ^ 2)) * (Δ ^ 2 / 2))

/-- The quartic model of `log g_{k'} − log g_k`, with `θ = kπ/N`, `Δ = (k' − k)π/N`. -/
noncomputable def ratioQuarticModel (N k k' : ℕ) : ℝ :=
  ratioQuarticPoly ((k : ℝ) * π / N) ((k' : ℝ) * π / N - (k : ℝ) * π / N) N

/-- **The ratio to quartic order.** -/
theorem abs_log_kashaevProd_ratio_quartic {N k k' : ℕ} (hk : 1 ≤ k) (hkN : k < N)
    (hk' : 1 ≤ k') (hk'N : k' < N) (hN : 4 ≤ N) {M₅ M₃ M : ℝ}
    (hmem : ∀ x ∈ Set.uIcc ((k : ℝ) * π / N) ((k' : ℝ) * π / N), 0 < x ∧ x < π)
    (hM₅ : ∀ x ∈ Set.uIcc ((k : ℝ) * π / N) ((k' : ℝ) * π / N),
      |2 * (Real.sin x ^ 2 + 3 * Real.cos x ^ 2) / Real.sin x ^ 4| ≤ M₅)
    (hM₃ : ∀ x ∈ Set.uIcc ((k : ℝ) * π / N) ((k' : ℝ) * π / N),
      |2 * Real.cos x / Real.sin x ^ 3| ≤ M₃)
    (hM : ∀ x ∈ Set.uIcc ((k : ℝ) * π / N) ((k' : ℝ) * π / N), 1 / Real.sin x ^ 2 ≤ M) :
    |(Real.log (kashaevProd N k') - Real.log (kashaevProd N k)) - ratioQuarticModel N k k'|
      ≤ logKashaevErr N k + logKashaevErr N k'
        + (2 * (N : ℝ) / π) * (M₅ * |(k' : ℝ) * π / N - (k : ℝ) * π / N| ^ 5 / 120)
        + M₃ * |(k' : ℝ) * π / N - (k : ℝ) * π / N| ^ 3 / 6
        + (π / (6 * (N : ℝ))) * (M * |(k' : ℝ) * π / N - (k : ℝ) * π / N|) := by
  have hpi := Real.pi_pos
  have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  set θ := (k : ℝ) * π / N with hθ
  set θ' := (k' : ℝ) * π / N with hθ'
  have h1 := abs_log_kashaevProd_ratio_le hk hkN hk' hk'N hN
  have hmem' : ∀ x ∈ Set.uIcc θ θ', 0 < x ∧ x < π := hmem
  have hL := abs_Lob_taylor_four (θ := θ') (θ₀ := θ) hmem hM₅
  have hsne : ∀ x ∈ Set.uIcc θ θ', Real.sin x ≠ 0 := fun x hx =>
    ne_of_gt (Real.sin_pos_of_pos_of_lt_pi (hmem x hx).1 (hmem x hx).2)
  have hcube : ∀ x ∈ Set.uIcc θ θ', HasDerivAt (fun s => -(1 / Real.sin s ^ 2))
      (2 * Real.cos x / Real.sin x ^ 3) x := by
    intro x hx
    have := (hasDerivAt_inv_sin_sq (hsne x hx)).neg
    convert this using 1; ring
  have hc3 : ContinuousOn (fun s => 2 * Real.cos s / Real.sin s ^ 3) (Set.uIcc θ θ') := by
    intro x hx
    have hnum : Continuous fun s => 2 * Real.cos s := by fun_prop
    have hden : Continuous fun s => Real.sin s ^ 3 := by fun_prop
    exact (hnum.continuousAt.div hden.continuousAt
      (pow_ne_zero 3 (hsne x hx))).continuousWithinAt
  have hS := MathlibExt.abs_taylor_two_le
    (f := fun s => Real.log (2 * Real.sin s)) (f₁ := fun s => Real.cos s / Real.sin s)
    (f₂ := fun s => -(1 / Real.sin s ^ 2)) (f₃ := fun s => 2 * Real.cos s / Real.sin s ^ 3)
    (a := θ) (b := θ')
    (fun x hx => MathlibExt.hasDerivAt_log_two_sin (hsne x hx))
    (fun x hx => by
      have := MathlibExt.hasDerivAt_cos_div_sin (hsne x hx)
      convert this using 1)
    hcube hc3 hM₃
  have hC := abs_cot_sub_le (a := θ) (b := θ') hmem hM
  -- the decomposition
  have hlog2N : ∀ x ∈ Set.uIcc θ θ', Real.log (2 * (N : ℝ) * Real.sin x)
      = Real.log N + Real.log (2 * Real.sin x) := by
    intro x hx
    have hs := Real.sin_pos_of_pos_of_lt_pi (hmem x hx).1 (hmem x hx).2
    rw [show 2 * (N : ℝ) * Real.sin x = (N : ℝ) * (2 * Real.sin x) by ring,
      Real.log_mul (ne_of_gt hNpos) (by positivity)]
  have e1 := hlog2N θ Set.left_mem_uIcc
  have e2 := hlog2N θ' Set.right_mem_uIcc
  have hkey : (Real.log (kashaevProd N k') - Real.log (kashaevProd N k))
        - ratioQuarticModel N k k'
      = ((Real.log (kashaevProd N k') - Real.log (kashaevProd N k))
          - (logKashaevMain N k' - logKashaevMain N k))
        + (-(2 * (N : ℝ) / π))
          * (Lob θ' - (Lob θ - Real.log (2 * Real.sin θ) * (θ' - θ)
              - (Real.cos θ / Real.sin θ) * ((θ' - θ) ^ 2 / 2)
              + (1 / Real.sin θ ^ 2) * ((θ' - θ) ^ 3 / 6)
              + (-2 * Real.cos θ / Real.sin θ ^ 3) * ((θ' - θ) ^ 4 / 24)))
        + (Real.log (2 * Real.sin θ') - (Real.log (2 * Real.sin θ)
            + (Real.cos θ / Real.sin θ) * (θ' - θ)
            + (-(1 / Real.sin θ ^ 2)) * ((θ' - θ) ^ 2 / 2)))
        + (π / (6 * (N : ℝ))) * (Real.cos θ' / Real.sin θ' - Real.cos θ / Real.sin θ) := by
    unfold logKashaevMain ratioQuarticModel ratioQuarticPoly
    rw [← hθ, ← hθ', e1, e2]
    ring
  rw [hkey]
  have hfac : (0 : ℝ) < 2 * (N : ℝ) / π := by positivity
  have hR1 : |(-(2 * (N : ℝ) / π))
          * (Lob θ' - (Lob θ - Real.log (2 * Real.sin θ) * (θ' - θ)
              - (Real.cos θ / Real.sin θ) * ((θ' - θ) ^ 2 / 2)
              + (1 / Real.sin θ ^ 2) * ((θ' - θ) ^ 3 / 6)
              + (-2 * Real.cos θ / Real.sin θ ^ 3) * ((θ' - θ) ^ 4 / 24)))|
      ≤ (2 * (N : ℝ) / π) * (M₅ * |θ' - θ| ^ 5 / 120) := by
    rw [abs_mul, abs_neg, abs_of_pos hfac]
    exact mul_le_mul_of_nonneg_left hL hfac.le
  have hR3 : |(π / (6 * (N : ℝ))) * (Real.cos θ' / Real.sin θ' - Real.cos θ / Real.sin θ)|
      ≤ (π / (6 * (N : ℝ))) * (M * |θ' - θ|) := by
    rw [abs_mul, abs_of_pos (by positivity : (0 : ℝ) < π / (6 * (N : ℝ)))]
    exact mul_le_mul_of_nonneg_left hC (by positivity)
  have hS' : |Real.log (2 * Real.sin θ') - (Real.log (2 * Real.sin θ)
            + (Real.cos θ / Real.sin θ) * (θ' - θ)
            + (-(1 / Real.sin θ ^ 2)) * ((θ' - θ) ^ 2 / 2))|
      ≤ M₃ * |θ' - θ| ^ 3 / 6 := hS
  calc _ ≤ |(Real.log (kashaevProd N k') - Real.log (kashaevProd N k))
          - (logKashaevMain N k' - logKashaevMain N k)|
        + |(-(2 * (N : ℝ) / π))
          * (Lob θ' - (Lob θ - Real.log (2 * Real.sin θ) * (θ' - θ)
              - (Real.cos θ / Real.sin θ) * ((θ' - θ) ^ 2 / 2)
              + (1 / Real.sin θ ^ 2) * ((θ' - θ) ^ 3 / 6)
              + (-2 * Real.cos θ / Real.sin θ ^ 3) * ((θ' - θ) ^ 4 / 24)))|
        + |Real.log (2 * Real.sin θ') - (Real.log (2 * Real.sin θ)
            + (Real.cos θ / Real.sin θ) * (θ' - θ)
            + (-(1 / Real.sin θ ^ 2)) * ((θ' - θ) ^ 2 / 2))|
        + |(π / (6 * (N : ℝ))) * (Real.cos θ' / Real.sin θ' - Real.cos θ / Real.sin θ)| := by
        refine le_trans (abs_add_le _ _) ?_
        refine add_le_add (le_trans (abs_add_le _ _) ?_) le_rfl
        exact add_le_add (abs_add_le _ _) le_rfl
    _ ≤ _ := by linarith [h1, hR1, hR3, hS']

end QOU.Knot.FigureEightVolume
