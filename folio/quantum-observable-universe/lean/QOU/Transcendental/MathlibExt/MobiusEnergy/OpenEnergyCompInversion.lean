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
import QOU.Transcendental.MathlibExt.MobiusEnergy.SpeedOfChord
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsMobiusExistsFactor
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsOpenCurveHasDerivAt
import QOU.Transcendental.MathlibExt.MobiusEnergy.OpenEnergyEq

/-!
# The Möbius energy of a closed curve: `openEnergy_comp_inversion`

Archimedean step: T3 `openEnergy_comp_inversion`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
variable {p : ℝ} {γ : ℝ → E}

/-- **A Möbius map that sends the point `γ t` of the curve to infinity lowers the energy by `4`** (Freedman–He–Wang,
Theorem 2.1). Such a map is an inversion centred at `γ t` followed by a similarity `T`. -/
theorem openEnergy_comp_inversion {T : E → E} {c R : ℝ} (h : IsClosedCurve p γ) (t : ℝ) (hc : 0 < c) (hR : R ≠ 0)
    (hT : ∀ x y, ‖T x - T y‖ = c * ‖x - y‖) :
    IsOpenCurve (fun s => T (EuclideanGeometry.inversion (γ t) R (γ s))) t (t + p) ∧
      openEnergy (fun s => T (EuclideanGeometry.inversion (γ t) R (γ s))) t (t + p) = energy p γ - 4 := by
  have hlt : t < t + p := by linarith [h.pos]
  obtain ⟨ρ, h1, h2, h3, h4⟩ := ((IsMobius.inversion (γ t) hR).comp (.similarity hc hT)).exists_factor
  have hU (s : ℝ) (hs : s ∈ Ioo t (t + p)) : γ s ∈ ({γ t}ᶜ ∩ EuclideanGeometry.inversion (γ t) R ⁻¹' univ : Set E) :=
    ⟨h.periodic.ne_of_mem_Ioo h.pos h.injOn hs, mem_univ _⟩
  set η := fun s => T (EuclideanGeometry.inversion (γ t) R (γ s))
  have hr : ChordRelatedOn γ η (ρ ∘ γ) (Ioo t (t + p)) := ⟨fun s hs => h1 _ (hU s hs),
    h2.comp h.smooth.continuous.continuousOn hU, fun s hs x hx => h4 _ (hU s hs) _ (hU x hx)⟩
  have hsm : ContDiffOn ℝ 2 η (Ioo t (t + p)) := fun s hs =>
    ((h3 _ (hU s hs)).comp s h.smooth.contDiffAt).contDiffWithinAt
  have hinf {l : Filter ℝ} (hl : ∀ᶠ s in l, s ∈ Ioo t (t + p)) (hl' : Tendsto γ l (𝓝 (γ t))) :
      Tendsto (fun s => ‖η s‖) l atTop := by
    have a1 : Tendsto (fun s => ‖γ s - γ t‖) l (𝓝[>] 0) := by
      refine tendsto_nhdsWithin_iff.2 ⟨by simpa using (hl'.sub_const (γ t)).norm, ?_⟩
      filter_upwards [hl] with s hs
      exact norm_pos_iff.2 (sub_ne_zero.2 (h.periodic.ne_of_mem_Ioo h.pos h.injOn hs))
    have a2 := (tendsto_inv_nhdsGT_zero.comp a1).const_mul_atTop (show 0 < c * R ^ 2 by positivity)
    refine tendsto_atTop_mono (fun s => ?_) (tendsto_atTop_add_const_right l (-‖T (γ t)‖) a2)
    have a3 := norm_sub_norm_le (η s) (T (γ t))
    have a4 : ‖η s - T (γ t)‖ = c * (R ^ 2 / ‖γ s - γ t‖) := by
      rw [hT, ← dist_eq_norm, EuclideanGeometry.dist_inversion_center, dist_eq_norm]
    simp only [Function.comp]
    have a5 : c * R ^ 2 * ‖γ s - γ t‖⁻¹ = c * (R ^ 2 / ‖γ s - γ t‖) := by ring
    linarith [norm_le_insert' (η s) (T (γ t)), norm_sub_le (η s) (T (γ t)), norm_sub_norm_le (T (γ t)) (η s),
      norm_sub_rev (η s) (T (γ t))]
  have hη : IsOpenCurve η t (t + p) := by
    refine ⟨hlt, hsm, fun s hs => ?_, hinf (Ioo_mem_nhdsGT hlt) ?_, hinf (Ioo_mem_nhdsLT hlt) ?_⟩
    · rw [← norm_pos_iff, speed_of_chord (hr.cont.continuousAt (isOpen_Ioo.mem_nhds hs)) (hr.pos s hs)
        (by filter_upwards [isOpen_Ioo.mem_nhds hs] with z hz using hr.chord z hz s hs)
        (h.hasDerivAt s).differentiableAt
        ((hsm.contDiffAt (isOpen_Ioo.mem_nhds hs)).differentiableAt (by norm_num))]
      exact mul_pos (hr.pos s hs) (h.speed_pos s)
    · exact (h.smooth.continuous.tendsto t).mono_left nhdsWithin_le_nhds
    · have := (h.smooth.continuous.tendsto (t + p)).mono_left (nhdsWithin_le_nhds (s := Iio (t + p)))
      rwa [h.periodic] at this
  exact ⟨hη, openEnergy_eq h hη hr⟩

end MobiusEnergy
