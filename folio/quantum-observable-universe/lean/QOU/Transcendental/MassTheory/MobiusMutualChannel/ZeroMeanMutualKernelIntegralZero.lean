import QOU.Transcendental.MassTheory.MobiusMutualChannel.InnerPairEnergyGe
import QOU.MassTheory.MobiusEnergy
import MathlibExt.CrossingModelPairLocality
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import QOU.Core.MobiusMutualChannelAlgebra

/-!
# `MobiusMutualChannel`, step 7 of 25: `zeroMeanMutualKernel_integral_zero`

Split from `QOU.Transcendental.MassTheory.MobiusMutualChannel` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 zeroMeanMutualKernel_integral_zero
-/

set_option autoImplicit false


namespace QOU

open MeasureTheory
namespace LinkEmbedding
variable {M : Type*} {n : ℕ}

/-- **The subtracted kernel satisfies O2.** Its mean over the parameter
    interval is exactly zero — which is the condition `∫_M Δu = 0` imposes and
    the unsubtracted kernel provably cannot meet. -/
theorem zeroMeanMutualKernel_integral_zero (L : LinkEmbedding M n)
    {δ : ℝ} (hδ : HasUniformSeparation L δ) {i j : Fin n} (hij : i ≠ j)
    (s : ℝ) (hmeas : Measurable fun t => L.mutualIntegrand i j s t) :
    ∫ t in (0:ℝ)..1, L.zeroMeanMutualKernel i j s t = 0 := by
  have hint := L.mutualIntegrand_intervalIntegrable hδ hij s 0 1 hmeas
  unfold zeroMeanMutualKernel
  rw [intervalIntegral.integral_sub hint intervalIntegrable_const]
  unfold innerPairEnergy
  simp

end LinkEmbedding

end QOU
