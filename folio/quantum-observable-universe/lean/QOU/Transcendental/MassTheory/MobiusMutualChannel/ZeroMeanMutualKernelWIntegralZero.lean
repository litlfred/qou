import QOU.Transcendental.MassTheory.MobiusMutualChannel.ZeroMeanMutualKernelNotPos
import QOU.MassTheory.MobiusEnergy
import MathlibExt.CrossingModelPairLocality
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import QOU.Core.MobiusMutualChannelAlgebra

/-!
# `MobiusMutualChannel`, step 9 of 25: `zeroMeanMutualKernelW_integral_zero`

Split from `QOU.Transcendental.MassTheory.MobiusMutualChannel` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 zeroMeanMutualKernelW_integral_zero
-/

set_option autoImplicit false


namespace QOU

open MeasureTheory
namespace LinkEmbedding
variable {M : Type*} {n : ℕ}

/-- **O2 against an arbitrary density.** The subtracted kernel has zero mean
    with respect to `w`, whatever `w` is — so the clearance no longer depends on
    which measure the fibre supplies, and in particular holds for arclength.

    The subtraction constant is still forced rather than chosen: it is the
    kernel's own `w`-mean, exactly as `c₀ = ⟨coth⟩_M` was forced in #7080. -/
theorem zeroMeanMutualKernelW_integral_zero (L : LinkEmbedding M n)
    (i j : Fin n) (s : ℝ) (w : ℝ → ℝ)
    (hw : IntervalIntegrable w volume 0 1)
    (hfw : IntervalIntegrable
      (fun t => L.mutualIntegrand i j s t * w t) volume 0 1)
    (hwne : (∫ t in (0:ℝ)..1, w t) ≠ 0) :
    ∫ t in (0:ℝ)..1, L.zeroMeanMutualKernelW i j s w t * w t = 0 := by
  have hsplit : ∀ t, L.zeroMeanMutualKernelW i j s w t * w t
      = L.mutualIntegrand i j s t * w t
        - L.weightedPairMean i j s w * w t := by
    intro t; unfold zeroMeanMutualKernelW; ring
  simp only [hsplit]
  rw [intervalIntegral.integral_sub hfw (hw.const_mul _),
    intervalIntegral.integral_const_mul]
  unfold weightedPairMean
  field_simp
  ring

end LinkEmbedding

end QOU
