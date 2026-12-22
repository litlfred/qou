/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LeftStepsLe
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LineBelowHeight
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.AnalyticAtExtension
import QOU.Transcendental.MathlibExt.FaddeevIntegral.MeromorphicAtExtension
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExtensionEqDiv
import QOU.Transcendental.MathlibExt.FaddeevIntegral.SqrtBranchMulSelf
import QOU.Transcendental.MathlibExt.FaddeevIntegral.SqrtBranchRePos
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.Meromorphic.Order

/-!
# The ratio `(q̃ e(z/τ); q̃)_∞ / (q e(z); q)_∞`, `q = e(τ)`, `q̃ = e(-1/τ)`, `e(x) = e^{2πix}`, extends

Archimedean step: T3 `exists_analytic_extension`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric
open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift)

namespace Complex.Faddeev

attribute [local irreducible] extension

/-- `e(x) = e^{2πix}`. -/
local notation "e" => fun x : ℂ => Complex.exp (2 * Real.pi * Complex.I * x)

/-- **The ratio `(q̃ e(z/τ); q̃)_∞ / (q e(z); q)_∞`, `q = e(τ)`, `q̃ = e(-1/τ)`, `e(x) = e^{2πix}`, extends
from `Im τ > 0` to every `τ` off the negative real axis**: analytic in `(z, τ)` jointly away from
`z = -m - nτ` (`m ≥ 0`, `n ≥ 1`), and meromorphic in `z` for each `τ`. -/
theorem exists_analytic_extension : ∃ F : ℂ → ℂ → ℂ,
    (∀ z τ, 0 < τ.im → qPochInf (e τ * e z) (e τ) ≠ 0 →
      F z τ = qPochInf (e (-1 / τ) * e (z / τ)) (e (-1 / τ)) / qPochInf (e τ * e z) (e τ)) ∧
    (∀ z, ∀ τ ∈ slitPlane, (∀ m n : ℕ, z ≠ -(m + (n + 1) * τ)) →
      AnalyticAt ℂ (fun p : ℂ × ℂ => F p.1 p.2) (z, τ)) ∧
    ∀ τ ∈ slitPlane, MeromorphicOn (fun z => F z τ) Set.univ := by
  refine ⟨fun z τ => extension (sqrtBranch τ) ((z + τ) / sqrtBranch τ), fun z τ hτ hne => ?_, fun z τ hτ hz => ?_, fun τ hτ z _ => ?_⟩
  · have hs : τ ∈ slitPlane := Or.inr hτ.ne'
    have hb := sqrtBranch_re_pos hs
    have hsq := sqrtBranch_mul_self τ
    have hb0 : sqrtBranch τ ≠ 0 := by intro h; rw [h] at hb; simp at hb
    have hτ0 := slitPlane_ne_zero hs
    have hi : 0 < (sqrtBranch τ).im := by
      have h1 := congrArg im hsq; rw [mul_im] at h1
      by_contra hc; push_neg at hc; nlinarith
    have e1 : nome (sqrtBranch τ) = e τ := by unfold nome; rw [hsq]
    have e2 : expMul (sqrtBranch τ) ((z + τ) / sqrtBranch τ) = e τ * e z := by
      unfold expMul; rw [← exp_add]; congr 1; field_simp; ring
    have hinv : (sqrtBranch τ)⁻¹ * (sqrtBranch τ)⁻¹ = τ⁻¹ := by rw [← mul_inv, hsq]
    have e3 : dualNome (sqrtBranch τ) = e (-1 / τ) := by unfold dualNome; rw [hinv]; congr 1; ring
    have e4 : expMul (sqrtBranch τ)⁻¹ ((z + τ) / sqrtBranch τ) = e (z / τ) := by
      have : (z + τ) / sqrtBranch τ * (2 * Real.pi * I * (sqrtBranch τ)⁻¹) = 2 * Real.pi * I * (z / τ) + 2 * Real.pi * I := by
        rw [div_eq_mul_inv, show (z + τ) * (sqrtBranch τ)⁻¹ * (2 * Real.pi * I * (sqrtBranch τ)⁻¹)
          = (z + τ) * (2 * Real.pi * I) * ((sqrtBranch τ)⁻¹ * (sqrtBranch τ)⁻¹) by ring, hinv]
        field_simp
      unfold expMul; rw [this, exp_add, exp_two_pi_mul_I, mul_one]
    have h := extension_eq_div (w := (z + τ) / sqrtBranch τ) hb hi (by rw [e1, e2]; exact hne)
    rw [e1, e2, e3, e4] at h
    exact h
  · have hb := sqrtBranch_re_pos hτ
    have hb0 : sqrtBranch τ ≠ 0 := by intro h; rw [h] at hb; simp at hb
    have ha : AnalyticAt ℂ sqrtBranch τ := analyticAt_id.cpow analyticAt_const hτ
    have h2 : AnalyticAt ℂ (fun p : ℂ × ℂ => sqrtBranch p.2) (z, τ) := ha.comp_of_eq analyticAt_snd rfl
    have h3 : AnalyticAt ℂ (fun p : ℂ × ℂ => (((p.1 + p.2) / sqrtBranch p.2, sqrtBranch p.2) : ℂ × ℂ)) (z, τ) :=
      ((analyticAt_fst.add analyticAt_snd).div h2 hb0).prod h2
    have h4 := analyticAt_extension (w := (z + τ) / sqrtBranch τ) hb (fun m n h => hz m n (by
      rw [div_mul_cancel₀ _ hb0, sqrtBranch_mul_self] at h; linear_combination h))
    exact h4.comp_of_eq h3 rfl
  · have hb := sqrtBranch_re_pos hτ
    have h1 := meromorphicAt_extension hb ((z + τ) / sqrtBranch τ)
    have h2 : AnalyticAt ℂ (fun z => (z + τ) / sqrtBranch τ) z :=
      (analyticAt_id.add analyticAt_const).div analyticAt_const (by intro h; rw [h] at hb; simp at hb)
    exact MeromorphicAt.comp_analyticAt (f := extension (sqrtBranch τ)) (g := fun z => (z + τ) / sqrtBranch τ) h1 h2

end Complex.Faddeev
