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
import QOU.Transcendental.MathlibExt.MobiusEnergy.NormCoeEqMin
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurvePeriodicDeriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveSpeedPos
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveContDiffSpeed
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveArc
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurvePeriodicIntegrand
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurvePeriodicIntegrandLeft
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveIntegrandSymm
import QOU.Transcendental.MathlibExt.MobiusEnergy.ExistsBoundOfPeriodic
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveExistsLeChord
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveIntegrandNonnegLe
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveIntegrandSelf
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveContinuousArcLength

/-!
# The Möbius energy of a closed curve: `exists_bound`

Archimedean step: T3 `exists_bound`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

namespace IsClosedCurve
variable {p : ℝ} {γ : ℝ → E} (h : IsClosedCurve p γ)
include h

theorem exists_bound : ∃ C, ∀ t s, |integrand p γ t s| ≤ C := by
  obtain ⟨M, hM, hM'⟩ := h.exists_le_chord
  have hper : Function.Periodic (fun t => ‖deriv γ t‖) p := fun t => by simp only [h.periodic_deriv t]
  obtain ⟨V, hV, hV'⟩ := exists_bound_of_periodic h.pos h.contDiff_speed.continuous hper
  obtain ⟨W, hW, hW'⟩ := exists_bound_of_periodic h.pos
    (h.contDiff_speed.continuous.fun_inv₀ fun t => (h.speed_pos t).ne') (fun t => by rw [h.periodic_deriv])
  have hm (x : ℝ) : W⁻¹ ≤ ‖deriv γ x‖ := inv_le_of_inv_le₀ (h.speed_pos x) ((le_abs_self _).trans (hW' x))
  have hVb (x : ℝ) : ‖deriv γ x‖ ≤ V := (le_abs_self _).trans (hV' x)
  have hl := ((strictMono_of_hasDerivAt_pos h.arc.hasDeriv h.arc.speed).pos_of_map_add h.arc.per h.arc.pos)
  have hp := h.pos
  obtain ⟨δ, hδ, hδ1, hδ2⟩ : ∃ δ, 0 < δ ∧ V * δ ≤ arcLength γ p / 2 ∧ M * δ ^ 2 ≤ W⁻¹ / 2 := by
    have c1 : ∀ᶠ δ in 𝓝[>] (0 : ℝ), V * δ < arcLength γ p / 2 := by
      have : ContinuousAt (fun δ : ℝ => V * δ) 0 := by fun_prop
      exact (this.eventually (Iio_mem_nhds (by simpa using hl))).filter_mono nhdsWithin_le_nhds
    have c2 : ∀ᶠ δ in 𝓝[>] (0 : ℝ), M * δ ^ 2 < W⁻¹ / 2 := by
      have : ContinuousAt (fun δ : ℝ => M * δ ^ 2) 0 := by fun_prop
      exact (this.eventually (Iio_mem_nhds (by simpa using hW))).filter_mono nhdsWithin_le_nhds
    obtain ⟨δ, ⟨a, b⟩, c⟩ := ((c1.and c2).and self_mem_nhdsWithin).exists
    exact ⟨δ, c, a.le, b.le⟩
  set C₁ := 8 * M / W⁻¹ ^ 3 * V ^ 2
  have near (t s : ℝ) (h1 : t < s) (h2 : s - t ≤ δ) : |integrand p γ t s| ≤ C₁ := by
    have := sub_pos.2 h1
    exact h.integrand_nonneg_le hM (inv_pos.2 hW) h1 (hM' t s h1.le) hm hVb
      ((mul_le_mul_of_nonneg_left h2 hV.le).trans hδ1) ((by gcongr : M * (s - t) ^ 2 ≤ M * δ ^ 2).trans hδ2)
  have hS := h.continuous_arcLength
  have hγ := h.smooth.continuous
  have hv := h.contDiff_speed.continuous
  set K : Set (ℝ × ℝ) := Icc 0 p ×ˢ Icc δ (p - δ)
  have hKc : ContinuousOn (fun z : ℝ × ℝ => integrand p γ z.1 (z.1 + z.2)) K := by
    have hin (z : ℝ × ℝ) (hz : z ∈ K) : z.1 + z.2 ∈ Ioo z.1 (z.1 + p) := by
      have := hz.2; constructor <;> linarith [this.1, this.2]
    refine ContinuousOn.mul (ContinuousOn.sub ?_ ?_)
      ((hv.comp (by fun_prop : Continuous fun z : ℝ × ℝ => z.1 + z.2)).mul (hv.comp continuous_fst)).continuousOn
    · refine continuousOn_const.div (by fun_prop) fun z hz => ?_
      exact pow_ne_zero 2 (norm_ne_zero_iff.2 (sub_ne_zero.2 (h.periodic.ne_of_mem_Ioo h.pos h.injOn (hin z hz))))
    · have hq : Continuous fun z : ℝ × ℝ =>
          ((arcLength γ (z.1 + z.2) - arcLength γ z.1 : ℝ) : AddCircle (arcLength γ p)) :=
        (AddCircle.continuous_mk' _).comp (by fun_prop)
      refine continuousOn_const.div (hq.norm.pow 2).continuousOn fun z hz => ?_
      have := (strictMono_of_hasDerivAt_pos h.arc.hasDeriv h.arc.speed).sub_mem_Ioo_of_map_add h.arc.per (hin z hz)
      rw [norm_coe_eq_min this.1.le this.2.le]
      exact pow_ne_zero 2 (lt_min this.1 (sub_pos.2 this.2)).ne'
  obtain ⟨C₂, hC₂⟩ := (isCompact_Icc.prod isCompact_Icc).exists_bound_of_continuousOn hKc
  have hC₁ : 0 ≤ C₁ := by positivity
  refine ⟨max C₁ C₂, fun t s => ?_⟩
  obtain ⟨t', ht', e⟩ := (h.periodic_integrand_left s).exists_mem_Ico₀ hp t
  rw [e]
  obtain ⟨s', hs', e⟩ := (h.periodic_integrand t').exists_mem_Ico hp s t'
  rw [e]
  rcases hs'.1.eq_or_lt with rfl | h1
  · rw [integrand_self, abs_zero]; exact hC₁.trans (le_max_left _ _)
  rcases le_or_gt (s' - t') δ with h2 | h2
  · exact (near _ _ h1 h2).trans (le_max_left _ _)
  rcases le_or_gt (s' - t') (p - δ) with h3 | h3
  · refine le_trans ?_ (le_max_right _ _)
    have := hC₂ (t', s' - t') ⟨⟨ht'.1, ht'.2.le⟩, h2.le, h3⟩
    simpa using this
  · refine le_trans ?_ (le_max_left _ _)
    rw [← sub_add_cancel s' p, h.periodic_integrand t', integrand_symm]
    exact near _ _ (by linarith [hs'.2]) (by linarith)

end IsClosedCurve
end MobiusEnergy
