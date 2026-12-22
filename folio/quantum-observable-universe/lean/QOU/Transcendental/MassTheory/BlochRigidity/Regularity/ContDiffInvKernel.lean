import QOU.Transcendental.MassTheory.BlochRigidity.Regularity.IntegrableOfVanish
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
# `Regularity`, step 7 of 9: `contDiff_invKernel`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Regularity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 contDiff_invKernel
-/


open MeasureTheory Complex

namespace QOU.Archimedean.BlochRigidity


/-- `Ψ(w) = ‖w⁻¹‖⁴ ψ(w⁻¹)` is smooth on all of `ℂ` when `ψ` is smooth and vanishes
outside a bounded set avoiding `0`: near `w = 0` it is identically zero. -/
theorem contDiff_invKernel {ψ : ℂ → ℝ} {M : ℝ} (hM : 0 < M) (hψ : ContDiff ℝ (⊤ : ℕ∞) ψ)
    (hψ0 : ∀ y, M < ‖y‖ → ψ y = 0) (hψz : ψ 0 = 0) :
    ContDiff ℝ (⊤ : ℕ∞) (fun w : ℂ => Complex.normSq w⁻¹ ^ 2 * ψ w⁻¹) := by
  rw [contDiff_iff_contDiffAt]
  intro w
  by_cases hw : w = 0
  · subst hw
    refine (contDiffAt_const (c := (0 : ℝ))).congr_of_eventuallyEq ?_
    have : Metric.ball (0 : ℂ) M⁻¹ ∈ nhds (0 : ℂ) := Metric.ball_mem_nhds _ (inv_pos.2 hM)
    filter_upwards [this] with v hv
    by_cases hv0 : v = 0
    · simp [hv0, hψz]
    · have : M < ‖v⁻¹‖ := by
        rw [norm_inv]
        rw [Metric.mem_ball, dist_zero_right] at hv
        exact (lt_inv_comm₀ hM (norm_pos_iff.2 hv0)).2 hv
      simp [hψ0 _ this]
  · have hi : ContDiffAt ℝ (⊤ : ℕ∞) (fun w : ℂ => w⁻¹) w := contDiffAt_inv ℝ hw
    exact ((contDiff_normSq.contDiffAt.comp w hi).pow 2).mul (hψ.contDiffAt.comp w hi)


end QOU.Archimedean.BlochRigidity
