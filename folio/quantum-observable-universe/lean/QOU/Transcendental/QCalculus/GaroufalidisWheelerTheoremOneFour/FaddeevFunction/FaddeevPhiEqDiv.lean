/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FaddeevFunction.FaddeevPhiAddOne

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `faddeevPhi_eq_div`

Faddeev's quantum dilogarithm in the variables `y`, `τ`, with quasi-periods `1` and `τ`.

Archimedean step: T3 `faddeevPhi_eq_div`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift jacobiTheta)

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

/-- the product formula in the upper half plane -/
theorem faddeevPhi_eq_div {τ y : ℂ} (h : 0 < τ.im) (hne : qPochInf (e y) (e τ) ≠ 0) :
    faddeevPhi y τ = qPochInf (e (-1 / τ) * e (y / τ)) (e (-1 / τ)) / qPochInf (e y) (e τ) := by
  have hs : τ ∈ slitPlane := Or.inr h.ne'
  have hb := sqrtBranch_re_pos hs
  have hsq := sqrtBranch_mul_self τ
  have hb0 := sb_ne hs
  have hi : 0 < (sqrtBranch τ).im := by
    have h1 := congrArg im hsq; rw [mul_im] at h1
    by_contra hc; push_neg at hc; nlinarith
  have e1 : nome (sqrtBranch τ) = e τ := by unfold nome QOU.QCalculus.GaroufalidisWheelerSlash.e; rw [hsq]
  have e2 : expMul (sqrtBranch τ) (y / sqrtBranch τ) = e y := by
    unfold expMul QOU.QCalculus.GaroufalidisWheelerSlash.e; congr 1; field_simp
  have hinv : (sqrtBranch τ)⁻¹ * (sqrtBranch τ)⁻¹ = τ⁻¹ := by rw [← mul_inv, hsq]
  have e3 : dualNome (sqrtBranch τ) = e (-1 / τ) := by
    unfold dualNome QOU.QCalculus.GaroufalidisWheelerSlash.e; rw [hinv]; congr 1; ring
  have e4 : expMul (sqrtBranch τ)⁻¹ (y / sqrtBranch τ) = e (y / τ) := by
    unfold expMul QOU.QCalculus.GaroufalidisWheelerSlash.e; congr 1
    rw [div_eq_mul_inv, show y * (sqrtBranch τ)⁻¹ * (2 * Real.pi * I * (sqrtBranch τ)⁻¹)
      = y * (2 * Real.pi * I) * ((sqrtBranch τ)⁻¹ * (sqrtBranch τ)⁻¹) by ring, hinv]; ring
  have h := extension_eq_div (w := y / sqrtBranch τ) hb hi (by rw [e1, e2]; exact hne)
  rwa [e1, e2, e3, e4] at h

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
