import MathlibExt.Order.PeriodicArc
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
import QOU.Transcendental.MathlibExt.MobiusEnergy.InversionLine
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveTendstoInnerViewRight
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveTendstoInnerViewLeft
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveDifferentiableAtView
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveDefectEqView

/-!
# The Möbius energy of a closed curve: `isRoundCircle_of_defect`

Archimedean step: T3 `isRoundCircle_of_defect`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

namespace IsClosedCurve
variable {p : ℝ} {γ : ℝ → E} (h : IsClosedCurve p γ)
include h

/-- If the angle density vanishes at one point of the curve, the curve is a round circle. -/
theorem isRoundCircle_of_defect {t : ℝ} (h0 : ∀ s ∈ Ioo t (t + p), defect γ t s = 0) :
    IsRoundCircle (range γ) := by
  have hv := h.speed_pos t
  set v := ‖deriv γ t‖ with hvd
  set w := v⁻¹ • deriv γ t with hw
  have hw1 : ‖w‖ = 1 := by rw [hw, norm_smul, norm_inv, hvd, norm_norm, inv_mul_cancel₀ hv.ne']
  have hvw : deriv γ t = v • w := by rw [hw, smul_inv_smul₀ hv.ne']
  -- the inverted curve is a straight line
  have hY (s : ℝ) (hs : s ∈ Ioo t (t + p)) : deriv (view γ t) s = ⟪deriv (view γ t) s, w⟫ • w := by
    have h1 := h0 s hs
    rw [h.defect_eq_view hs, hvw, norm_smul, hw1, inner_smul_right, mul_one, Real.norm_of_nonneg hv.le,
      ← mul_add, mul_eq_zero, or_iff_right hv.ne'] at h1
    have h2 : ‖deriv (view γ t) s - ⟪deriv (view γ t) s, w⟫ • w‖ ^ 2 = 0 := by
      rw [norm_sub_sq_real, inner_smul_right, norm_smul, hw1, mul_one, Real.norm_eq_abs, sq_abs,
        show ‖deriv (view γ t) s‖ = -⟪deriv (view γ t) s, w⟫ by linarith]
      ring
    exact sub_eq_zero.1 (norm_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 h2))
  have hZd (s : ℝ) (hs : s ∈ Ioo t (t + p)) :
      HasDerivAt (fun s => view γ t s - ⟪view γ t s, w⟫ • w) 0 s := by
    have a := (h.differentiableAt_view hs).hasDerivAt
    refine (a.sub ((a.inner ℝ (hasDerivAt_const s w)).smul_const w)).congr_deriv ?_
    rw [inner_zero_right, zero_add, ← hY s hs, sub_self]
  have hlt : t < t + p := by linarith [h.pos]
  have hmid : t + p / 2 ∈ Ioo t (t + p) := ⟨by linarith [h.pos], by linarith [h.pos]⟩
  set n := view γ t (t + p / 2) - ⟪view γ t (t + p / 2), w⟫ • w
  have hZ (s : ℝ) (hs : s ∈ Ioo t (t + p)) : view γ t s = n + ⟪view γ t s, w⟫ • w := by
    have := isOpen_Ioo.is_const_of_deriv_eq_zero isPreconnected_Ioo
      (fun s hs => (hZd s hs).differentiableAt.differentiableWithinAt) (fun s hs => (hZd s hs).deriv) hs hmid
    exact sub_eq_iff_eq_add.1 this
  have hwn : ⟪w, n⟫ = 0 := by
    rw [inner_sub_right, inner_smul_right, real_inner_self_eq_norm_sq, hw1, real_inner_comm]; ring
  -- it covers the whole line
  have hcov : ∀ a : ℝ, ∃ s ∈ Ioo t (t + p), ⟪view γ t s, w⟫ = a := by
    intro a
    have hc : ContinuousOn (fun s => ⟪view γ t s, deriv γ t⟫) (Ioo t (t + p)) := fun s hs =>
      ((h.differentiableAt_view hs).continuousAt.inner continuousAt_const).continuousWithinAt
    haveI : NeBot (𝓝[<] (t + p)) := nhdsLT_neBot _
    obtain ⟨s, hs, e⟩ := isPreconnected_Ioo.intermediate_value_Iii
      (l₁ := 𝓝[<] (t + p)) (l₂ := 𝓝[>] t) (le_principal_iff.2 (Ioo_mem_nhdsLT hlt))
      (le_principal_iff.2 (Ioo_mem_nhdsGT hlt)) hc (h.tendsto_inner_view_left t) (h.tendsto_inner_view_right t)
      (mem_univ (v * a))
    refine ⟨s, hs, ?_⟩
    simp only [hvw, inner_smul_right] at e
    exact mul_left_cancel₀ hv.ne' e
  have hback (s : ℝ) (hs : s ∈ Ioo t (t + p)) : γ s = γ t + (‖view γ t s‖ ^ 2)⁻¹ • view γ t s := by
    have h1 : ‖γ s - γ t‖ ≠ 0 := norm_ne_zero_iff.2 (sub_ne_zero.2 (h.periodic.ne_of_mem_Ioo h.pos h.injOn hs))
    rw [view, norm_smul, smul_smul, norm_inv, norm_pow, norm_norm]
    rw [show ((‖γ s - γ t‖ ^ 2)⁻¹ * ‖γ s - γ t‖) ^ 2 = (‖γ s - γ t‖ ^ 2)⁻¹ by field_simp, inv_inv,
      mul_inv_cancel₀ (pow_ne_zero 2 h1), one_smul, add_sub_cancel]
  have hn : n ≠ 0 := by
    intro hn
    obtain ⟨s, hs, e⟩ := hcov 0
    have h1 := hZ s hs
    rw [hn, e, zero_smul, add_zero] at h1
    have h2 := hback s hs
    rw [h1, smul_zero, add_zero] at h2
    exact h.periodic.ne_of_mem_Ioo h.pos h.injOn hs h2
  refine ⟨_, w, ‖n‖⁻¹ • n, (2 * ‖n‖)⁻¹, by have := norm_pos_iff.2 hn; positivity, hw1, ?_, ?_,
    Eq.trans ?_ (inversion_line (b := γ t) hn hw1 hwn)⟩
  · rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (norm_ne_zero_iff.2 hn)]
  · rw [inner_smul_right, hwn, mul_zero]
  · ext z
    constructor
    · rintro ⟨x, rfl⟩
      obtain ⟨s, hs, e⟩ := h.periodic.exists_mem_Ico h.pos x t
      rw [e]
      rcases hs.1.eq_or_lt with rfl | h1
      · exact mem_insert _ _
      · refine .inr ⟨⟪view γ t s, w⟫, ?_⟩
        simp only [← hZ s ⟨h1, hs.2⟩]
        exact (hback s ⟨h1, hs.2⟩).symm
    · rintro (rfl | ⟨a, rfl⟩)
      · exact ⟨t, rfl⟩
      · obtain ⟨s, hs, rfl⟩ := hcov a
        refine ⟨s, ?_⟩
        simp only [← hZ s hs]
        exact hback s hs

end IsClosedCurve
end MobiusEnergy
