import QOU.Transcendental.Nuclear.ThetaKAV5DefinitionReal.SChannelAtUFromC3EqSleak
import QOU.Nuclear.ThetaKHeatKernelDefinitionAndC3Bridge
import QOU.Nuclear.ChannelMeridianIdentification
import QOU.Transcendental.Nuclear.DeltaLambdaT5Assembly
import QOU.Nuclear.ThetaRealityBound
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# `ThetaKAV5DefinitionReal`, step 3 of 3: `depthOne_heatKernel_excluded_for_figureEight`

Split from `QOU.Transcendental.Nuclear.ThetaKAV5DefinitionReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 depthOne_heatKernel_excluded_for_figureEight
-/

set_option autoImplicit false


namespace QOU.Transcendental.Nuclear.ThetaKAV5DefinitionReal

open QOU.Knot.FigureEightComplexVolume
open QOU.QBeta.ChannelMeridianIdentification
open QOU.QBeta.DeltaLambdaT5Assembly
open QOU.QBeta.PhiBSArgumentIdentification
open QOU.QBeta.ThetaRealityBound
open QOU.Nuclear.ThetaKHeatKernelDefinitionAndC3Bridge


/-- **Scope-(b) Reality-Bound Exclusion of `N = 2` (Depth-1) Heat-Kernel `c₃` (`qou-8vt2`).**
For any `t : ℝ` (`q₀ = t^2`) with `1 < t`, `4 * t^2 ≤ 5`, `0 ≤ Real.log (t^2)`,
`Real.log (t^2) ≤ 1 / 5`, and `2 ≤ volK` (all holding at `q_0^(p) ≈ 1.10998` and
`Vol(4₁) ≈ 2.02988`, where `thetaKSqFromC3 ≈ -1.5482`), the `N = 2` depth-1 heat-kernel `c₃`
yields `thetaKSqFromC3 (depthOneC3Real t) 3 cuspModulus volK (t^2) < 0`, violating reality of `ϑ_K`
and structurally forcing `N ≥ 3` (`d ≥ 2`). -/
theorem depthOne_heatKernel_excluded_for_figureEight
    (t volK : ℝ) (ht1 : 1 < t) (ht5 : 4 * t ^ 2 ≤ 5)
    (hlog0 : 0 ≤ Real.log (t ^ 2)) (hlog_ub : Real.log (t ^ 2) ≤ 1 / 5)
    (hvol : 2 ≤ volK) :
    thetaKSqFromC3 (depthOneC3Real t) 3 volK (t ^ 2) < 0 := by
  rcases depthOneC3Cleared_bounds_of_subquarter t ht1 ht5 with ⟨hc3_neg, hc3_lb⟩
  have ht5_ge1 : (1 : ℝ) ≤ t ^ 5 := one_le_pow₀ (le_of_lt ht1)
  have ht5_pos : (0 : ℝ) < t ^ 5 := lt_of_lt_of_le zero_lt_one ht5_ge1
  have hc3_div_lb : -81 / 1024 ≤ depthOneC3Real t := by
    unfold depthOneC3Real
    rw [div_le_div_iff₀ (by norm_num : (0 : ℝ) < 1024) ht5_pos]
    have h81 : (-81 : ℝ) * t ^ 5 ≤ -81 * 1 := by nlinarith
    linarith
  have hsleak_lb : (1900 : ℝ) / 1024 ≤ depthOneC3Real t + volK := by linarith
  have hκ_ub : cuspModulus ≤ 1 / 2 := by
    unfold cuspModulus
    have hs3 : Real.sqrt 3 ≤ 2 := by
      rw [Real.sqrt_le_iff]
      norm_num
    linarith
  have h3κ_pos : 0 < 3 * cuspModulus := mul_pos (by norm_num) cuspModulus_pos
  have h3κ_ub : 3 * cuspModulus ≤ 3 / 2 := by linarith
  have hquot_lb : 1 ≤ (depthOneC3Real t + volK) / (3 * cuspModulus) := by
    rw [le_div_iff₀ h3κ_pos]
    linarith
  have hlog_sq : Real.log (t ^ 2) ^ 2 ≤ 1 / 25 := by
    have h := pow_le_pow_left₀ hlog0 hlog_ub 2
    linarith
  unfold thetaKSqFromC3 thetaSq
  linarith

/-- **Rule-13a / §3b Specification Carrier for the `N ≥ 3` (`d ≥ 2`) Fibre Seed of `ϑ_K` (`qou-8vt2`):**
isolates the open mathematical input required beyond `c₂ = -1` once `N = 2` (`d = 1`) is excluded
above (`0` global instances declared; prevents silent anchor-inversion fitting). -/
class DepthTwoThetaKSeedSpec where
  /-- Fibre-derived `k = 1` recursion seed evaluator `c₁(q₀)` for `N = 3` (`B₃` figure-eight strand count). -/
  c1Seed : ℝ → ℝ
  /-- Derived `N = 3` (`d = 2`) recursion coefficients `a₁(q₀)` and `a₂(q₀)` from `QHeatKernelRecursion`. -/
  a1Coeff : ℝ → ℝ
  a2Coeff : ℝ → ℝ
  /-- Reality guard on `(1, ∞)` at GGM Stokes integer `A_ω = 3` and `(V₄₁ 0).re = Vol(4₁)`. -/
  reality_nonneg : ∀ q₀ : ℝ, 1 < q₀ →
    0 ≤ thetaKSqFromC3 (depthTwoC3FromSeed (a1Coeff q₀) (a2Coeff q₀) (c1Seed q₀))
      3 (V₄₁ 0).re q₀


end QOU.Transcendental.Nuclear.ThetaKAV5DefinitionReal
