import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import Mathlib.Analysis.SpecialFunctions.NonIntegrable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.LoopDefs
import QOU.Transcendental.MathlibExt.MobiusEnergy.NormViewSub
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopNormSubLe
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopContinuous

/-!
# The Möbius energy of a rectifiable loop: `norm_view_sub_le`

Archimedean step: T3 `norm_view_sub_le`

-- Ref: [bryson-freedman-he-wang1993] Theorem A
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace ENNReal

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

namespace IsLoop
variable {ℓ : ℝ} {γ : ℝ → E} (h : IsLoop ℓ γ)
include h

/-- The inverted curve is no longer than the integral of `1/|γ(s) - γ(t)|²`. -/
theorem norm_view_sub_le {t a b : ℝ} (hab : a ≤ b) (h0 : ∀ s ∈ Icc a b, γ s ≠ γ t) :
    ‖view γ t b - view γ t a‖ ≤ ∫ s in a..b, (‖γ s - γ t‖ ^ 2)⁻¹ := by
  have hγ := h.continuous
  have hcn : ContinuousOn (fun s => (‖γ s - γ t‖ ^ 2)⁻¹) (Icc a b) :=
    ContinuousOn.inv₀ (by fun_prop) fun s hs => pow_ne_zero 2 (norm_ne_zero_iff.2 (sub_ne_zero.2 (h0 s hs)))
  have hi : IntervalIntegrable (fun s => (‖γ s - γ t‖ ^ 2)⁻¹) volume a b :=
    (uIcc_of_le hab ▸ hcn : ContinuousOn _ (uIcc a b)).intervalIntegrable
  have hv : ContinuousOn (view γ t) (Icc a b) := hcn.smul (by fun_prop)
  have hB : ContinuousOn (fun s => ∫ u in a..s, (‖γ u - γ t‖ ^ 2)⁻¹) (Icc a b) := by
    have := intervalIntegral.continuousOn_primitive_interval (μ := volume) (a := a) (b := b)
      (f := fun s => (‖γ s - γ t‖ ^ 2)⁻¹) (by rw [uIcc_of_le hab]; exact hcn.integrableOn_Icc)
    rwa [uIcc_of_le hab] at this
  refine image_le_of_liminf_slope_right_le_deriv_boundary (f := fun s => ‖view γ t s - view γ t a‖)
    (B := fun s => ∫ u in a..s, (‖γ u - γ t‖ ^ 2)⁻¹) (B' := fun s => (‖γ s - γ t‖ ^ 2)⁻¹)
    (hv.sub continuousOn_const).norm (by simp) hB
    (fun x hx => ?_) (fun x hx r hr => ?_) ⟨hab, le_rfl⟩
  · have hx' : Icc a b ∈ 𝓝[≥] x := Icc_mem_nhdsGE_of_mem hx
    refine intervalIntegral.integral_hasDerivWithinAt_right
      (hi.mono_set (by rw [uIcc_of_le hab, uIcc_of_le hx.1]; exact Icc_subset_Icc_right hx.2.le))
      (s := Ici x) (t := Ioi x) ?_ ?_
    · exact ⟨Icc a b, nhdsWithin_mono x Ioi_subset_Ici_self hx', hcn.aestronglyMeasurable measurableSet_Icc⟩
    · exact ((hcn x (Ico_subset_Icc_self hx)).mono_of_mem_nhdsWithin hx').mono Ioi_subset_Ici_self
  · have hx0 := h0 x (Ico_subset_Icc_self hx)
    have hpx : 0 < ‖γ x - γ t‖ := norm_pos_iff.2 (sub_ne_zero.2 hx0)
    have hc : ContinuousAt (fun z => 1 / (‖γ z - γ t‖ * ‖γ x - γ t‖)) x :=
      continuousAt_const.div (by fun_prop) (mul_pos hpx hpx).ne'
    have h1 : ∀ᶠ z in 𝓝[>] x, 1 / (‖γ z - γ t‖ * ‖γ x - γ t‖) < r :=
      (hc.eventually (Iio_mem_nhds (by
        change 1 / (‖γ x - γ t‖ * ‖γ x - γ t‖) < r
        rw [← sq, one_div]; exact hr))).filter_mono nhdsWithin_le_nhds
    refine Eventually.frequently ?_
    filter_upwards [h1, Ioo_mem_nhdsGT hx.2] with z hz hz'
    have hz0 := h0 z ⟨hx.1.trans hz'.1.le, hz'.2.le⟩
    have hpz : 0 < ‖γ z - γ t‖ := norm_pos_iff.2 (sub_ne_zero.2 hz0)
    have hzx : 0 < z - x := sub_pos.2 hz'.1
    refine lt_of_le_of_lt ?_ hz
    rw [slope_def_field, div_le_iff₀ hzx]
    calc ‖view γ t z - view γ t a‖ - ‖view γ t x - view γ t a‖ ≤ ‖view γ t z - view γ t x‖ := by
          refine (norm_sub_norm_le _ _).trans_eq ?_
          rw [sub_sub_sub_cancel_right]
      _ = ‖γ z - γ x‖ / (‖γ z - γ t‖ * ‖γ x - γ t‖) := norm_view_sub hz0 hx0
      _ ≤ (z - x) / (‖γ z - γ t‖ * ‖γ x - γ t‖) := by
          gcongr
          exact (h.norm_sub_le z x).trans_eq (abs_of_pos hzx)
      _ = _ := by ring

end IsLoop
end MobiusEnergy
