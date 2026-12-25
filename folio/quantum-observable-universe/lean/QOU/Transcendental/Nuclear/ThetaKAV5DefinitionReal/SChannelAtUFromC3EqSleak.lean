import QOU.Transcendental.Nuclear.ThetaKAV5DefinitionReal
import QOU.Nuclear.ThetaKHeatKernelDefinitionAndC3Bridge
import QOU.Nuclear.ChannelMeridianIdentification
import QOU.Transcendental.Nuclear.DeltaLambdaT5Assembly
import QOU.Nuclear.ThetaRealityBound
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# `ThetaKAV5DefinitionReal`, step 2 of 3: `s_channel_at_uFromC3_eq_sleak`

Split from `QOU.Transcendental.Nuclear.ThetaKAV5DefinitionReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 s_channel_at_uFromC3_eq_sleak
-/

set_option autoImplicit false


namespace QOU.Transcendental.Nuclear.ThetaKAV5DefinitionReal

open QOU.Knot.FigureEightComplexVolume
open QOU.QBeta.ChannelMeridianIdentification
open QOU.QBeta.DeltaLambdaT5Assembly
open QOU.QBeta.PhiBSArgumentIdentification
open QOU.QBeta.ThetaRealityBound
open QOU.Nuclear.ThetaKHeatKernelDefinitionAndC3Bridge


/-- **Exact AV5 Channel Realization Theorem (`qou-8vt2`).**
When `1 < q₀`, `0 < A_ω`, and the reality condition `0 ≤ thetaKSqFromC3 (c3 q₀) A_ω volK q₀` holds,
the channel `ch := channelFree (uFromC3 c3 A_ω volK) V₄₁ A_ω` has:
1. `(ch.u q₀).re = Real.log q₀`,
2. `(ch.u q₀).im = thetaKFromC3 (c3 q₀) A_ω volK q₀`, and
3. `A_ω * (V₄₁ (ch.u q₀)).im = c3 q₀ + volK` (exact recovery of `S_leak`!). -/
theorem s_channel_at_uFromC3_eq_sleak
    (c3 : ℝ → ℝ) (A_ω volK q₀ : ℝ)
    (_hq : 1 < q₀) (hA : 0 < A_ω)
    (hreal : 0 ≤ thetaKSqFromC3 (c3 q₀) A_ω volK q₀) :
    let ch := channelFree (uFromC3 c3 A_ω volK) V₄₁ A_ω
    (ch.u q₀).re = Real.log q₀ ∧
      (ch.u q₀).im = thetaKFromC3 (c3 q₀) A_ω volK q₀ ∧
      A_ω * (V₄₁ (ch.u q₀)).im = c3 q₀ + volK := by
  dsimp only [channelFree, uFromC3, nzCartanDeformation]
  refine ⟨rfl, rfl, ?_⟩
  have him := QOU.QBeta.DeltaLambdaBindingAssembly.binding_formula_of_imV₄₁ A_ω
    ⟨Real.log q₀, thetaKFromC3 (c3 q₀) A_ω volK q₀⟩
  rw [him]
  dsimp only
  unfold thetaKFromC3
  rw [Real.sq_sqrt hreal]
  unfold thetaKSqFromC3 thetaSq
  have hAκ : A_ω * cuspModulus ≠ 0 := ne_of_gt (mul_pos hA cuspModulus_pos)
  calc A_ω * cuspModulus * (Real.log q₀ ^ 2 - (Real.log q₀ ^ 2 - (c3 q₀ + volK) / (A_ω * cuspModulus)))
      = (A_ω * cuspModulus) * ((c3 q₀ + volK) / (A_ω * cuspModulus)) := by ring
    _ = c3 q₀ + volK := mul_div_cancel₀ _ hAκ

/-! ## §3. Scope-(b) Reality Exclusion of Depth-1 (`N = 2`) Heat-Kernel `c₃` & §3b Seed Carrier -/

/-- Archimedean evaluation of the `N = 2` (`d = 1`) derived Hecke-JM heat-kernel `c₃^{(N=2)}(t)`
at `q₀ = t^2` with structural seed `c₂ = -1`. -/
noncomputable def depthOneC3Real (t : ℝ) : ℝ :=
  depthOneC3Cleared t / t ^ 5


end QOU.Transcendental.Nuclear.ThetaKAV5DefinitionReal
