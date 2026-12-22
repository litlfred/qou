import QOU.Transcendental.MassTheory.BlochRigidity.Regularity.IntegralCompInvOneSubMul
import QOU.Transcendental.MassTheory.BlochRigidity.Regularity
import Mathlib.MeasureTheory.Function.Jacobian
import Mathlib.RingTheory.Complex
import Mathlib.MeasureTheory.Measure.Lebesgue.Complex
import Mathlib.Analysis.Calculus.BumpFunction.Normed
import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
import Mathlib.Analysis.Convolution
import Mathlib.Analysis.Calculus.Deriv.Inv
import QOU.MassTheory.BlochRigidity.Algebra
import QOU.Core.RegularityAlgebra

/-!
# `Regularity`, step 5 of 9: `contDiffOn_integral_kernel`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Regularity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 contDiffOn_integral_kernel
-/


open MeasureTheory Complex

namespace QOU.Archimedean.BlochRigidity


/-- An integral against a smooth, parameter-dependent kernel with fixed compact support
`k` is smooth in the parameter, for any `φ` continuous on a neighbourhood of `k`.
(Mathlib's convolution-with-parameter theorem, evaluated at `0`.) -/
theorem contDiffOn_integral_kernel {φ : ℂ → ℝ} {U k s : Set ℂ} (hk : IsCompact k)
    (hkU : k ⊆ U) (hφ : ContinuousOn φ U) (hs : IsOpen s) {K : ℂ → ℂ → ℝ}
    (hK : ContDiffOn ℝ (⊤ : ℕ∞) (Function.uncurry K) (s ×ˢ Set.univ))
    (hKs : ∀ p ∈ s, ∀ t ∉ k, K p t = 0) :
    ContDiffOn ℝ (⊤ : ℕ∞) (fun p => ∫ t, K p t * φ t) s := by
  set f : ℂ → ℝ := k.indicator φ
  set g : ℂ → ℂ → ℝ := fun p u => K p (-u)
  have hf : LocallyIntegrable f volume := by
    have : IntegrableOn φ k volume := (hφ.mono hkU).integrableOn_compact hk
    exact ((integrable_indicator_iff hk.measurableSet).2 this).locallyIntegrable
  have hgs : ∀ p, ∀ x, p ∈ s → x ∉ -k → g p x = 0 := by
    intro p x hp hx
    exact hKs p hp (-x) (by simpa [Set.mem_neg] using hx)
  have hg : ContDiffOn ℝ (⊤ : ℕ∞) (Function.uncurry g) (s ×ˢ Set.univ) := by
    have : Function.uncurry g = Function.uncurry K ∘ (fun q : ℂ × ℂ => (q.1, -q.2)) := rfl
    rw [this]
    refine hK.comp (contDiff_fst.prodMk contDiff_snd.neg).contDiffOn ?_
    intro q hq; exact ⟨hq.1, Set.mem_univ _⟩
  have main := contDiffOn_convolution_right_with_param_comp (μ := volume)
    (ContinuousLinearMap.lsmul ℝ ℝ) (v := fun _ : ℂ => (0 : ℂ)) contDiffOn_const hs
    hk.neg hgs hf hg
  refine main.congr ?_
  intro p hp
  rw [convolution_def]
  refine integral_congr_ae (Filter.Eventually.of_forall fun t => ?_)
  simp only [ContinuousLinearMap.lsmul_apply, smul_eq_mul, zero_sub, neg_neg, g, f]
  by_cases ht : t ∈ k
  · simp [Set.indicator_of_mem ht, mul_comm]
  · simp [Set.indicator_of_notMem ht, hKs p hp t ht]


end QOU.Archimedean.BlochRigidity
