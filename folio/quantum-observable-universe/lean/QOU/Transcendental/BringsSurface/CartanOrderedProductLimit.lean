import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import QOU.Transcendental.LiftingDescent.AnalyticChenKZODE.TendstoEulerOrderedProdIsFundSol

/-!
# The multiplicative integral of a Cartan-valued connection is an exponential

Let `H` be an element of a complex Banach algebra and `a : ℝ → ℂ` continuous on `[0, 1]`. The
ordered products of the connection `a(t) H` converge to `exp ((∫₀¹ a) H)`. With `H = diag(1, -1)`
this is the passage from the ordered product to the limit in `conj:mi-sw-abelianisation`, granted
the Cartan hypothesis of that block. The Cartan hypothesis itself is not derived.

Archimedean step: the ordered products of `a(t) H` tend to `exp ((∫₀¹ a) H)`.

## References
- [yekutieli2015] multiplicative integration as a limit of ordered products
- [leitner2026] brings-surface/mi-sw-abelianisation
-/

set_option autoImplicit false

open Set Filter Topology NormedSpace
open QOU.Transcendental.LiftingDescent.AnalyticChenKZODE

namespace QOU.Transcendental.BringsSurface

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A] [NormOneClass A]

/-- **Abelianisation in the limit.** The ordered products of a connection `a(t) H` in one fixed
direction `H` converge to `exp ((∫₀¹ a) H)`. -/
-- Ref: [leitner2026] brings-surface/mi-sw-abelianisation
theorem tendsto_orderedProd_cartan (H : A) {a : ℝ → ℂ} (ha : ContinuousOn a (Icc 0 1)) :
    Tendsto (eulerOrderedProd fun t => a t • H) atTop (𝓝 (exp ((∫ t in (0 : ℝ)..1, a t) • H))) := by
  let b : ℝ → ℂ := IccExtend zero_le_one ((Icc (0 : ℝ) 1).restrict a)
  have hb : Continuous b := (continuousOn_iff_continuous_restrict.mp ha).Icc_extend'
  have hab : ∀ t ∈ Icc (0 : ℝ) 1, b t = a t := fun t ht => by
    simp only [b, IccExtend_of_mem _ _ ht]; rfl
  let F : ℝ → ℂ := fun t => ∫ s in (0 : ℝ)..t, b s
  have hF : ∀ t, HasDerivAt F (b t) t := fun t => hb.integral_hasStrictDerivAt 0 t |>.hasDerivAt
  have hU : IsLinearFundSol (fun t => a t • H) fun t => exp (F t • H) := by
    refine ⟨by simp [F], fun t ht => ?_⟩
    have h := (hasDerivAt_exp_smul_const' (𝕂 := ℂ) H (F t)).scomp t (hF t)
    rw [← smul_mul_assoc, hab t ht] at h
    exact h.hasDerivWithinAt
  have hF1 : F 1 = ∫ t in (0 : ℝ)..1, a t :=
    intervalIntegral.integral_congr fun t ht => hab t (by rwa [uIcc_of_le zero_le_one] at ht)
  rw [← hF1]
  exact tendsto_eulerOrderedProd_isFundSol (ha.smul continuousOn_const) hU

end QOU.Transcendental.BringsSurface
