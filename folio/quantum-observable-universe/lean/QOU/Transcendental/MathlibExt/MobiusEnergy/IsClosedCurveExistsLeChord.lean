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
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveContDiffDeriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveHasDerivAt
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurvePeriodicDeriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveSpeedPos
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveContDiffSpeed
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveArc
import QOU.Transcendental.MathlibExt.MobiusEnergy.ExistsBoundOfPeriodic
import QOU.Transcendental.MathlibExt.MobiusEnergy.NormMulNormSubInnerLe

/-!
# The Möbius energy of a closed curve: `exists_le_chord`

Archimedean step: T3 `exists_le_chord`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

namespace IsClosedCurve
variable {p : ℝ} {γ : ℝ → E} (h : IsClosedCurve p γ)
include h

/-- Chord against arc to third order, uniformly along the curve. -/
theorem exists_le_chord : ∃ M, 0 < M ∧ ∀ t s, t ≤ s →
    arcLength γ s - arcLength γ t - M * (s - t) ^ 3 ≤ ‖γ s - γ t‖ := by
  have hd : Differentiable ℝ (deriv γ) := h.contDiff_deriv.differentiable one_ne_zero
  have hc2 : Continuous (deriv (deriv γ)) := h.contDiff_deriv.continuous_deriv le_rfl
  have hp2 : Function.Periodic (deriv (deriv γ)) p := fun t => by
    rw [← deriv_comp_add_const, funext h.periodic_deriv]
  obtain ⟨K, hK, hK'⟩ := exists_bound_of_periodic h.pos hc2 hp2
  have hL (x y : ℝ) : ‖deriv γ x - deriv γ y‖ ≤ K * ‖x - y‖ :=
    Convex.norm_image_sub_le_of_norm_deriv_le (𝕜 := ℝ) (fun x _ => hd x) (fun x _ => hK' x) convex_univ (mem_univ y) (mem_univ x)
  obtain ⟨W, hW, hW'⟩ := exists_bound_of_periodic h.pos
    (h.contDiff_speed.continuous.fun_inv₀ fun t => (h.speed_pos t).ne') (fun t => by rw [h.periodic_deriv])
  refine ⟨K ^ 2 / 6 * W, by positivity, fun t s hs => ?_⟩
  set S := arcLength γ
  have hg : MonotoneOn (fun x => ⟪γ x - γ t, deriv γ t⟫ - ‖deriv γ t‖ * (S x - S t) + K ^ 2 / 6 * (x - t) ^ 3)
      (Ici t) := by
    have hD (x : ℝ) : HasDerivAt
        (fun x => ⟪γ x - γ t, deriv γ t⟫ - ‖deriv γ t‖ * (S x - S t) + K ^ 2 / 6 * (x - t) ^ 3)
        (⟪deriv γ x, deriv γ t⟫ - ‖deriv γ t‖ * ‖deriv γ x‖ + K ^ 2 / 2 * (x - t) ^ 2) x := by
      have h1 := ((h.hasDerivAt x).sub_const (γ t)).inner ℝ (hasDerivAt_const x (deriv γ t))
      have h2 := ((h.arc.hasDeriv x).sub_const (S t)).const_mul ‖deriv γ t‖
      have h3 := (((hasDerivAt_id x).sub_const t).pow 3).const_mul (K ^ 2 / 6)
      refine ((h1.sub h2).add h3).congr_deriv ?_
      simp only [inner_zero_right, zero_add, id]
      ring
    refine monotoneOn_of_deriv_nonneg (convex_Ici t) (fun x _ => (hD x).continuousAt.continuousWithinAt)
      (fun x _ => (hD x).differentiableAt.differentiableWithinAt) fun x _ => ?_
    rw [(hD x).deriv]
    have h1 := norm_mul_norm_sub_inner_le (deriv γ x) (deriv γ t)
    have h2 : ‖deriv γ x - deriv γ t‖ ^ 2 ≤ K ^ 2 * (x - t) ^ 2 := by
      rw [← sq_abs (x - t), ← mul_pow]
      exact pow_le_pow_left₀ (norm_nonneg _) (hL x t) 2
    nlinarith
  have h1 := hg (mem_Ici.2 le_rfl) (mem_Ici.2 hs) hs
  simp only [sub_self, inner_zero_left, mul_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow,
    add_zero] at h1
  have h2 := real_inner_le_norm (γ s - γ t) (deriv γ t)
  have h3 := h.speed_pos t
  have h4 : ‖deriv γ t‖⁻¹ ≤ W := (le_abs_self _).trans (hW' t)
  have h5 : 0 ≤ K ^ 2 / 6 * (s - t) ^ 3 := by have := sub_nonneg.2 hs; positivity
  have h6 : S s - S t - K ^ 2 / 6 * (s - t) ^ 3 * ‖deriv γ t‖⁻¹ ≤ ‖γ s - γ t‖ := by
    rw [← sub_nonneg]
    have : 0 ≤ (‖γ s - γ t‖ * ‖deriv γ t‖ - ‖deriv γ t‖ * (S s - S t) + K ^ 2 / 6 * (s - t) ^ 3) * ‖deriv γ t‖⁻¹ :=
      mul_nonneg (by linarith) (inv_nonneg.2 h3.le)
    refine this.trans_eq ?_
    field_simp
    ring
  nlinarith [mul_le_mul_of_nonneg_left h4 h5]

end IsClosedCurve
end MobiusEnergy
