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

/-!
# The Möbius energy of a closed curve: `IsMobius.exists_factor`

Archimedean step: T3 `IsMobius.exists_factor`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

theorem IsMobius.exists_factor {T : E → E} {U : Set E} (h : IsMobius T U) :
    ∃ ρ : E → ℝ, (∀ x ∈ U, 0 < ρ x) ∧ ContinuousOn ρ U ∧ (∀ x ∈ U, ContDiffAt ℝ 2 T x) ∧
      ∀ x ∈ U, ∀ y ∈ U, ‖T x - T y‖ ^ 2 = ρ x * ρ y * ‖x - y‖ ^ 2 := by
  induction h with
  | similarity hc h =>
    rename_i T c
    have hi : Isometry fun x => c⁻¹ • T x := Isometry.of_dist_eq fun x y => by
      rw [dist_eq_norm, ← smul_sub, norm_smul, h, dist_eq_norm, norm_inv, Real.norm_of_nonneg hc.le,
        inv_mul_cancel_left₀ hc.ne']
    have h2 : ContDiff ℝ 2 T := by
      set A := hi.affineIsometryOfStrictConvexSpace
      have e : T = fun x => c • (A.linearIsometry.toContinuousLinearMap x + A 0) := by
        funext x
        have h1 := A.map_vadd 0 x
        rw [vadd_eq_add, add_zero, vadd_eq_add] at h1
        have h2 : A x = c⁻¹ • T x := rfl
        rw [LinearIsometry.coe_toContinuousLinearMap, ← h1, h2, smul_inv_smul₀ hc.ne']
      rw [e]
      exact contDiff_const.smul (A.linearIsometry.toContinuousLinearMap.contDiff.add contDiff_const)
    exact ⟨fun _ => _, fun _ _ => hc, continuousOn_const, fun x _ => h2.contDiffAt, fun x _ y _ => by
      rw [h]; ring⟩
  | inversion c hR =>
    rename_i R
    refine ⟨fun x => R ^ 2 / ‖x - c‖ ^ 2, fun x hx => ?_, ?_, fun x hx => ?_, fun x hx y hy => ?_⟩
    · have := norm_pos_iff.2 (sub_ne_zero.2 hx); positivity
    · exact continuousOn_const.div (by fun_prop) fun x hx =>
        pow_ne_zero 2 (norm_ne_zero_iff.2 (sub_ne_zero.2 hx))
    · exact contDiffAt_const.inversion contDiffAt_const contDiffAt_id hx
    · have := EuclideanGeometry.dist_inversion_inversion hx hy R
      rw [dist_eq_norm, dist_eq_norm, dist_eq_norm, dist_eq_norm] at this
      rw [this]; ring
  | comp _ _ ih ih' =>
    obtain ⟨ρ, h1, h2, h3, h4⟩ := ih
    obtain ⟨ρ', h1', h2', h3', h4'⟩ := ih'
    rename_i T T' U U' _ _
    refine ⟨fun x => ρ x * ρ' (T x), fun x hx => mul_pos (h1 x hx.1) (h1' _ hx.2), ?_, fun x hx => ?_,
      fun x hx y hy => ?_⟩
    · exact (h2.mono inter_subset_left).mul (h2'.comp
        (fun x hx => (h3 x hx.1).continuousAt.continuousWithinAt) fun x hx => hx.2)
    · exact (h3' _ hx.2).comp x (h3 x hx.1)
    · simp only [Function.comp]
      rw [h4' _ hx.2 _ hy.2, h4 _ hx.1 _ hy.1]; ring

end MobiusEnergy
