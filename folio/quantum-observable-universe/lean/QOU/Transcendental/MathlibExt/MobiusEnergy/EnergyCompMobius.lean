import Mathlib.Analysis.Calculus.ContDiff.Basic
import Mathlib.Analysis.Calculus.Darboux
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Shift
import Mathlib.Analysis.Calculus.LHopital
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.Taylor
import Mathlib.Analysis.Convex.StrictConvexBetween
import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Analysis.InnerProductSpace.Convex
import Mathlib.Analysis.Normed.Affine.Isometry
import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Geometry.Euclidean.Inversion.Calculus
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Measure.OpenPos
import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveHasDerivAt
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveSpeedPos
import QOU.Transcendental.MathlibExt.MobiusEnergy.ChordRelatedSpeed
import QOU.Transcendental.MathlibExt.MobiusEnergy.EnergyEqOfChordRelated
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsMobiusExistsFactor

/-!
# The Möbius energy of a closed curve: `energy_comp_mobius`

Archimedean step: T3 `energy_comp_mobius`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- **Möbius invariance of the Möbius energy** (Freedman–He–Wang, Theorem 2.1, for closed images). -/
theorem energy_comp_mobius {p : ℝ} {γ : ℝ → E} {T : E → E} {U : Set E} (h : IsClosedCurve p γ) (hT : IsMobius T U)
    (hU : ∀ t, γ t ∈ U) : IsClosedCurve p (T ∘ γ) ∧ energy p (T ∘ γ) = energy p γ := by
  obtain ⟨ρ, h1, h2, h3, h4⟩ := hT.exists_factor
  have hr : ChordRelated γ (T ∘ γ) (ρ ∘ γ) := ⟨fun t => h1 _ (hU t),
    h2.comp_continuous h.smooth.continuous hU, fun s t => h4 _ (hU s) _ (hU t)⟩
  have hs : ContDiff ℝ 2 (T ∘ γ) := contDiff_iff_contDiffAt.2 fun t => (h3 _ (hU t)).comp t h.smooth.contDiffAt
  have h' : IsClosedCurve p (T ∘ γ) := by
    refine ⟨h.pos, hs, fun t => congrArg T (h.periodic t), fun t => ?_, fun s hs' t ht' e => h.injOn hs' ht' ?_⟩
    · rw [← norm_pos_iff, hr.speed (h.hasDerivAt t).differentiableAt (hs.differentiable (by norm_num) t)]
      exact mul_pos (hr.pos t) (h.speed_pos t)
    · have := hr.chord s t
      rw [sub_eq_zero.2 e, norm_zero, zero_pow two_ne_zero, eq_comm, mul_eq_zero,
        or_iff_right (mul_pos (hr.pos s) (hr.pos t)).ne', sq_eq_zero_iff, norm_eq_zero, sub_eq_zero] at this
      exact this
  exact ⟨h', energy_eq_of_chordRelated h h' hr⟩

end MobiusEnergy
