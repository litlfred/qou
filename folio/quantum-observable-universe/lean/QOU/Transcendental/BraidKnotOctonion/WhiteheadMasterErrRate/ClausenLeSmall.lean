import QOU.Transcendental.BraidKnotOctonion.WhiteheadMasterErrRate.ClausenGapDerivNonneg
import QOU.Transcendental.BraidKnotOctonion.WhiteheadMasterErrRate
import QOU.Transcendental.BraidKnotOctonion.WhiteheadTailDecay

/-!
# `WhiteheadMasterErrRate`, step 4 of 6: `clausen_le_small`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadMasterErrRate` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 clausen_le_small
-/


namespace QOU.Knot.WhiteheadInner

open Real QOU.Knot.FigureEightVolume


theorem clausen_le_small {θ : ℝ} (h0 : 0 ≤ θ) (h2 : θ ≤ π) :
    clausen θ ≤ θ * (1 + Real.log π) - θ * Real.log θ := by
  have hpi := Real.pi_pos
  have hmono : MonotoneOn clausenGap (Set.Icc 0 π) := by
    apply monotoneOn_of_deriv_nonneg (convex_Icc 0 π) continuous_clausenGap.continuousOn
    · intro x hx
      rw [interior_Icc] at hx
      exact (hasDerivAt_clausenGap hx.1 (by linarith [hx.2])).differentiableAt.differentiableWithinAt
    · intro x hx
      rw [interior_Icc] at hx
      rw [(hasDerivAt_clausenGap hx.1 (by linarith [hx.2])).deriv]
      exact clausenGap_deriv_nonneg hx.1 hx.2.le
  have := hmono ⟨le_refl 0, hpi.le⟩ ⟨h0, h2⟩ h0
  unfold clausenGap at this
  simp only [zero_mul, sub_zero, QOU.Knot.clausen_zero] at this
  linarith


end QOU.Knot.WhiteheadInner
