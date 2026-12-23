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
import QOU.Transcendental.MathlibExt.MobiusEnergy.HasDerivAtView
import QOU.Transcendental.MathlibExt.MobiusEnergy.NormDerivView
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveTendstoInnerViewRight
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveDifferentiableAtView
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveDefectEqView

/-!
# The Möbius energy of a closed curve: `defect_eq_zero_of_isRoundCircle`

Archimedean step: T3 `defect_eq_zero_of_isRoundCircle`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

namespace IsClosedCurve
variable {p : ℝ} {γ : ℝ → E} (h : IsClosedCurve p γ)
include h

/-- On a round circle the angle density vanishes. -/
theorem defect_eq_zero_of_isRoundCircle (hC : IsRoundCircle (range γ)) {t s : ℝ} (hs : s ∈ Ioo t (t + p)) :
    defect γ t s = 0 := by
  obtain ⟨c, e, f, ρ, hρ, he, hf, hef, hC⟩ := hC
  have hin (x : ℝ) : ∃ a b : ℝ, a ^ 2 + b ^ 2 = ρ ^ 2 ∧ γ x - c = a • e + b • f := by
    obtain ⟨a, b, h1, h2⟩ : γ x ∈ circle c e f ρ := hC ▸ mem_range_self x
    exact ⟨a, b, h1, by rw [h2, add_sub_cancel_left]⟩
  have hfe : ⟪f, e⟫ = 0 := by rw [real_inner_comm]; exact hef
  have hee : ⟪e, e⟫ = 1 := by rw [real_inner_self_eq_norm_sq, he, one_pow]
  have hff : ⟪f, f⟫ = 1 := by rw [real_inner_self_eq_norm_sq, hf, one_pow]
  have cE (a b : ℝ) : ⟪a • e + b • f, e⟫ = a := by
    rw [inner_add_left, inner_smul_left, inner_smul_left, hee, hfe]; simp
  have cF (a b : ℝ) : ⟪a • e + b • f, f⟫ = b := by
    rw [inner_add_left, inner_smul_left, inner_smul_left, hef, hff]; simp
  have cI (a b a' b' : ℝ) : ⟪a • e + b • f, a' • e + b' • f⟫ = a * a' + b * b' := by
    rw [inner_add_right, inner_smul_right, inner_smul_right, cE, cF]; ring
  have cN (a b : ℝ) : ‖a • e + b • f‖ ^ 2 = a ^ 2 + b ^ 2 := by rw [← real_inner_self_eq_norm_sq, cI]; ring
  -- tangents lie in the plane, and are orthogonal to the radius
  have hT (x : ℝ) : ∃ a b : ℝ, deriv γ x = a • e + b • f := by
    have h1 := (h.hasDerivAt x).sub_const c
    have h2 : HasDerivAt (fun y => ⟪γ y - c, e⟫ • e + ⟪γ y - c, f⟫ • f)
        (⟪deriv γ x, e⟫ • e + ⟪deriv γ x, f⟫ • f) x := by
      refine (((h1.inner ℝ (hasDerivAt_const x e)).smul_const e).add
        ((h1.inner ℝ (hasDerivAt_const x f)).smul_const f)).congr_deriv ?_
      simp only [inner_zero_right, zero_add]
    refine ⟨_, _, h1.unique (h2.congr_of_eventuallyEq (.of_forall fun y => ?_))⟩
    obtain ⟨a, b, -, e1⟩ := hin y
    simp only [e1, cE, cF]
  obtain ⟨m₁, m₂, hm, hM⟩ := hin t
  obtain ⟨g₁, g₂, hg⟩ := hT t
  have hgm : g₁ * m₁ + g₂ * m₂ = 0 := by
    have h1 : HasDerivAt (fun y => ‖γ y - c‖ ^ 2) (2 * ⟪γ t - c, deriv γ t⟫) t :=
      ((h.hasDerivAt t).sub_const c).norm_sq
    have h2 : HasDerivAt (fun y => ‖γ y - c‖ ^ 2) 0 t :=
      (hasDerivAt_const t (ρ ^ 2)).congr_of_eventuallyEq (.of_forall fun y => by
        obtain ⟨a, b, e1, e2⟩ := hin y
        simp only [e2, cN, e1])
    have h3 := h1.unique h2
    rw [hM, hg, cI] at h3
    linarith
  -- the velocity of the inverted curve is orthogonal to the radius too
  have hYM (x : ℝ) (hx : x ∈ Ioo t (t + p)) : ⟪view γ t x, γ t - c⟫ = -1 / 2 := by
    obtain ⟨a, b, e1, e2⟩ := hin x
    have h0 : ‖γ x - γ t‖ ^ 2 ≠ 0 := pow_ne_zero 2 (norm_ne_zero_iff.2 (sub_ne_zero.2 (h.periodic.ne_of_mem_Ioo h.pos h.injOn hx)))
    have h3 : γ x - γ t = (a - m₁) • e + (b - m₂) • f := by
      rw [show γ x - γ t = (γ x - c) - (γ t - c) by abel, e2, hM, sub_smul, sub_smul]; abel
    rw [view, inner_smul_left, conj_trivial, inv_mul_eq_iff_eq_mul₀ h0, h3, cN, hM, cI]
    nlinarith
  have hY (x : ℝ) (hx : x ∈ Ioo t (t + p)) : ∃ a b : ℝ, deriv (view γ t) x = a • e + b • f ∧ a * m₁ + b * m₂ = 0 := by
    obtain ⟨a, b, e1⟩ : ∃ a b : ℝ, deriv (view γ t) x = a • e + b • f := by
      obtain ⟨a, b, -, e2⟩ := hin x
      obtain ⟨a', b', e3⟩ := hT x
      have h3 : γ x - γ t = (a - m₁) • e + (b - m₂) • f := by
        rw [show γ x - γ t = (γ x - c) - (γ t - c) by abel, e2, hM, sub_smul, sub_smul]; abel
      rw [(hasDerivAt_view (h.hasDerivAt x) (h.periodic.ne_of_mem_Ioo h.pos h.injOn hx)).deriv, e3, h3]
      set r := (‖(a - m₁) • e + (b - m₂) • f‖ ^ 2)⁻¹
      set q := 2 * ⟪a' • e + b' • f, (a - m₁) • e + (b - m₂) • f⟫ / ‖(a - m₁) • e + (b - m₂) • f‖ ^ 4
      exact ⟨r * a' - q * (a - m₁), r * b' - q * (b - m₂), by module⟩
    refine ⟨a, b, e1, ?_⟩
    have h1 := (h.differentiableAt_view hx).hasDerivAt.inner ℝ (hasDerivAt_const x (γ t - c))
    have h2 : HasDerivAt (fun y => ⟪view γ t y, γ t - c⟫) 0 x :=
      (hasDerivAt_const x (-1 / 2 : ℝ)).congr_of_eventuallyEq (by
        filter_upwards [isOpen_Ioo.mem_nhds hx] with y hy using hYM y hy)
    have h3 := h1.unique h2
    rwa [inner_zero_right, zero_add, e1, hM, cI] at h3
  have hm0 : m₁ ≠ 0 ∨ m₂ ≠ 0 := by
    by_contra hc; push_neg at hc; rw [hc.1, hc.2] at hm; nlinarith
  -- so it is parallel to the tangent at `γ t`
  have hpar (x : ℝ) (hx : x ∈ Ioo t (t + p)) :
      ‖deriv γ t‖ * ‖deriv (view γ t) x‖ = |⟪deriv (view γ t) x, deriv γ t⟫| := by
    obtain ⟨a, b, e1, e2⟩ := hY x hx
    have h1 : a * g₂ - b * g₁ = 0 := by
      rcases hm0 with h0 | h0
      · refine (mul_eq_zero.1 (?_ : m₁ * (a * g₂ - b * g₁) = 0)).resolve_left h0
        linear_combination g₂ * e2 - b * hgm
      · refine (mul_eq_zero.1 (?_ : m₂ * (a * g₂ - b * g₁) = 0)).resolve_left h0
        linear_combination a * hgm - g₁ * e2
    rw [← sq_eq_sq₀ (by positivity) (abs_nonneg _), sq_abs, mul_pow, e1, hg, cN, cN, cI]
    linear_combination (a * g₂ - b * g₁) * h1
  have hne (x : ℝ) (hx : x ∈ Ioo t (t + p)) : ⟪deriv (view γ t) x, deriv γ t⟫ ≠ 0 := by
    intro h0
    have h1 := hpar x hx
    rw [h0, abs_zero, mul_eq_zero, or_iff_right (h.speed_pos t).ne',
      (hasDerivAt_view (h.hasDerivAt x) (h.periodic.ne_of_mem_Ioo h.pos h.injOn hx)).deriv,
      norm_deriv_view (sub_ne_zero.2 (h.periodic.ne_of_mem_Ioo h.pos h.injOn hx))] at h1
    have : 0 < ‖γ x - γ t‖ := norm_pos_iff.2 (sub_ne_zero.2 (h.periodic.ne_of_mem_Ioo h.pos h.injOn hx))
    exact (div_pos (h.speed_pos x) (pow_pos this 2)).ne' h1
  have hd (x : ℝ) (hx : x ∈ Ioo t (t + p)) :
      HasDerivAt (fun y => ⟪view γ t y, deriv γ t⟫) ⟪deriv (view γ t) x, deriv γ t⟫ x := by
    refine ((h.differentiableAt_view hx).hasDerivAt.inner ℝ (hasDerivAt_const x (deriv γ t))).congr_deriv ?_
    rw [inner_zero_right, zero_add]
  rcases hasDerivWithinAt_forall_lt_or_forall_gt_of_forall_ne (convex_Ioo t (t + p))
    (fun x hx => (hd x hx).hasDerivWithinAt) hne with hlt | hgt
  · rw [h.defect_eq_view hs, hpar s hs, abs_of_neg (hlt s hs)]; ring
  · exfalso
    have hmono : StrictMonoOn (fun y => ⟪view γ t y, deriv γ t⟫) (Ioo t (t + p)) := by
      refine strictMonoOn_of_deriv_pos (convex_Ioo _ _) (fun x hx => (hd x hx).continuousAt.continuousWithinAt)
        fun x hx => ?_
      rw [interior_Ioo] at hx
      rw [(hd x hx).deriv]; exact hgt x hx
    have h1 := (h.tendsto_inner_view_right t).eventually_gt_atTop ⟪view γ t s, deriv γ t⟫
    obtain ⟨y, h2, h3⟩ := (h1.and (Ioo_mem_nhdsGT hs.1)).exists
    exact lt_asymm h2 (hmono ⟨h3.1, h3.2.trans hs.2⟩ hs h3.2)

end IsClosedCurve
end MobiusEnergy
