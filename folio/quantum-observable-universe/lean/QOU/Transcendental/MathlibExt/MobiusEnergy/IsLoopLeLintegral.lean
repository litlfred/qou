import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import Mathlib.Analysis.SpecialFunctions.NonIntegrable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.LoopDefs
import QOU.Transcendental.MathlibExt.MobiusEnergy.ArcIntegralSub
import QOU.Transcendental.MathlibExt.MobiusEnergy.DistCircle
import QOU.Transcendental.MathlibExt.MobiusEnergy.NormViewSub
import QOU.Transcendental.MathlibExt.MobiusEnergy.OfRealIntegralLe
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopNormSubLe
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopContinuous
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopNormViewSubLe
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopLintegralEqTop
import QOU.Transcendental.MathlibExt.MobiusEnergy.PtolemyEq
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopIntegralCircle

/-!
# The Möbius energy of a rectifiable loop: `le_lintegral`

Archimedean step: T3 `le_lintegral`

-- Ref: [bryson-freedman-he-wang1993] Theorem A
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace ENNReal

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

namespace IsLoop
variable {ℓ : ℝ} {γ : ℝ → E} (h : IsLoop ℓ γ)
include h

/-- **The basic estimate at one point**: the integral over the parameters at distance at least `δ` from `t`. -/
theorem le_lintegral {t δ x y z : ℝ} (hδ : 0 < δ) (hx : t + δ ≤ x) (hxy : x ≤ y) (hyz : y ≤ z)
    (hz : z ≤ t + ℓ - δ) (hδ' : δ < ℓ / 2) :
    ENNReal.ofReal (‖γ (t + δ) - γ (t - δ)‖ / δ ^ 2 - 2 / δ + 4 / ℓ + ptolemy γ t x y z / ℓ ^ 3)
      ≤ ∫⁻ s in Ioc t (t + ℓ), loopIntegrand ℓ γ t s := by
  have hℓ := h.pos
  have hlt : t + δ < t + ℓ - δ := by linarith
  refine le_trans ?_ (lintegral_mono_set (Ioc_subset_Ioc (show t ≤ t + δ by linarith)
    (show t + ℓ - δ ≤ t + ℓ by linarith)))
  by_cases h0 : ∃ s₀ ∈ Icc (t + δ) (t + ℓ - δ), γ s₀ = γ t
  · obtain ⟨s₀, hs₀, e⟩ := h0
    rw [h.lintegral_eq_top hδ hlt le_rfl le_rfl hs₀ e]; exact le_top
  push_neg at h0
  have hpos (s : ℝ) (hs : s ∈ Icc (t + δ) (t + ℓ - δ)) : 0 < ‖γ s - γ t‖ := norm_pos_iff.2 (sub_ne_zero.2 (h0 s hs))
  have hγ := h.continuous
  obtain ⟨i2, e2⟩ := h.integral_circle (t := t) hδ hδ'.le
  have i1 {a b : ℝ} (ha : t + δ ≤ a) (hab : a ≤ b) (hb : b ≤ t + ℓ - δ) :
      IntervalIntegrable (fun s => (‖γ s - γ t‖ ^ 2)⁻¹) volume a b := by
    refine ContinuousOn.intervalIntegrable (ContinuousOn.inv₀ (by fun_prop) fun s hs => ?_)
    rw [uIcc_of_le hab] at hs
    exact pow_ne_zero 2 (hpos s ⟨ha.trans hs.1, hs.2.trans hb⟩).ne'
  -- the integral as a real number
  have e1 : ∫⁻ s in Ioc (t + δ) (t + ℓ - δ), loopIntegrand ℓ γ t s
      = ∫⁻ s in Ioc (t + δ) (t + ℓ - δ),
        ENNReal.ofReal ((‖γ s - γ t‖ ^ 2)⁻¹ - (‖((s - t : ℝ) : AddCircle ℓ)‖ ^ 2)⁻¹) := by
    refine setLIntegral_congr_fun measurableSet_Ioc fun s hs => ?_
    have h1 : 0 < ‖((s - t : ℝ) : AddCircle ℓ)‖ := by
      rw [dist_circle ⟨by linarith [hs.1], by linarith [hs.2]⟩]
      exact lt_min (by linarith [hs.1]) (by linarith [hs.2])
    simp only [loopIntegrand]
    rw [ENNReal.ofReal_sub _ (by positivity), ENNReal.ofReal_inv_of_pos (pow_pos (hpos s (Ioc_subset_Icc_self hs)) 2),
      ENNReal.ofReal_inv_of_pos (by positivity)]
  rw [e1]
  have i3 := (i1 le_rfl hlt.le le_rfl).sub i2
  rw [intervalIntegrable_iff_integrableOn_Ioc_of_le hlt.le] at i3
  refine le_trans (ENNReal.ofReal_le_ofReal ?_) (ofReal_integral_le i3)
  rw [← intervalIntegral.integral_of_le hlt.le, intervalIntegral.integral_sub (i1 le_rfl hlt.le le_rfl) i2, e2]
  -- the length of the inverted curve
  have hx' : x ∈ Icc (t + δ) (t + ℓ - δ) := ⟨hx, by linarith⟩
  have hy' : y ∈ Icc (t + δ) (t + ℓ - δ) := ⟨by linarith, by linarith⟩
  have hz' : z ∈ Icc (t + δ) (t + ℓ - δ) := ⟨by linarith, hz⟩
  have l1 := h.norm_view_sub_le (t := t) hx fun s hs => h0 s ⟨hs.1, hs.2.trans hx'.2⟩
  have l2 := h.norm_view_sub_le (t := t) hxy fun s hs => h0 s ⟨hx'.1.trans hs.1, hs.2.trans hy'.2⟩
  have l3 := h.norm_view_sub_le (t := t) hyz fun s hs => h0 s ⟨hy'.1.trans hs.1, hs.2.trans hz'.2⟩
  have l4 := h.norm_view_sub_le (t := t) hz fun s hs => h0 s ⟨hz'.1.trans hs.1, hs.2⟩
  have hsum : ∫ s in t + δ..t + ℓ - δ, (‖γ s - γ t‖ ^ 2)⁻¹ = (∫ s in t + δ..x, (‖γ s - γ t‖ ^ 2)⁻¹)
      + (∫ s in x..y, (‖γ s - γ t‖ ^ 2)⁻¹) + (∫ s in y..z, (‖γ s - γ t‖ ^ 2)⁻¹)
      + ∫ s in z..t + ℓ - δ, (‖γ s - γ t‖ ^ 2)⁻¹ := by
    rw [intervalIntegral.integral_add_adjacent_intervals (i1 le_rfl hx hx'.2) (i1 hx hxy hy'.2),
      intervalIntegral.integral_add_adjacent_intervals (i1 le_rfl hy'.1 hy'.2) (i1 hy'.1 hyz hz),
      intervalIntegral.integral_add_adjacent_intervals (i1 le_rfl hz'.1 hz) (i1 hz'.1 hz le_rfl)]
  have ha : t + δ ∈ Icc (t + δ) (t + ℓ - δ) := ⟨le_rfl, hlt.le⟩
  have hb : t + ℓ - δ ∈ Icc (t + δ) (t + ℓ - δ) := ⟨hlt.le, le_rfl⟩
  have tri : ‖view γ t (t + ℓ - δ) - view γ t (t + δ)‖ ≤ ‖view γ t x - view γ t (t + δ)‖
      + ‖view γ t x - view γ t z‖ + ‖view γ t (t + ℓ - δ) - view γ t z‖ := by
    have := norm_add₃_le (a := view γ t (t + ℓ - δ) - view γ t z) (b := -(view γ t x - view γ t z))
      (c := view γ t x - view γ t (t + δ))
    rw [norm_neg, show view γ t (t + ℓ - δ) - view γ t z + -(view γ t x - view γ t z)
      + (view γ t x - view γ t (t + δ)) = view γ t (t + ℓ - δ) - view γ t (t + δ) by abel] at this
    linarith
  -- chords are at most arcs
  have cle {s : ℝ} (hs : s ∈ Icc (t + δ) (t + ℓ - δ)) : ‖γ s - γ t‖ ≤ ℓ :=
    (h.norm_sub_le s t).trans (by rw [abs_of_nonneg (by linarith [hs.1])]; linarith [hs.2])
  have q1 : ptolemy γ t x y z / ℓ ^ 3
      ≤ ‖view γ t x - view γ t y‖ + ‖view γ t y - view γ t z‖ - ‖view γ t x - view γ t z‖ := by
    rw [div_le_iff₀ (by positivity), ptolemy_eq (h0 x hx') (h0 y hy') (h0 z hz')]
    refine mul_le_mul_of_nonneg_left ?_ ?_
    · have := mul_le_mul (mul_le_mul (cle hx') (cle hy') (norm_nonneg _) hℓ.le) (cle hz') (norm_nonneg _) (by positivity)
      exact this.trans_eq (by ring)
    · have := norm_sub_le_norm_sub_add_norm_sub (view γ t x) (view γ t y) (view γ t z)
      linarith
  have q2 : ‖γ (t + δ) - γ (t - δ)‖ / δ ^ 2 ≤ ‖view γ t (t + ℓ - δ) - view γ t (t + δ)‖ := by
    have e : γ (t + ℓ - δ) = γ (t - δ) := by rw [show t + ℓ - δ = t - δ + ℓ by ring, h.periodic]
    rw [norm_view_sub (h0 _ hb) (h0 _ ha), norm_sub_rev (γ (t + ℓ - δ))]
    have p1 := hpos _ ha
    have p2 := hpos _ hb
    rw [e] at p2 ⊢
    refine div_le_div_of_nonneg_left (norm_nonneg _) (by positivity) ?_
    rw [sq]
    refine mul_le_mul ?_ ?_ p1.le hδ.le
    · refine (h.norm_sub_le _ _).trans_eq ?_
      rw [show t - δ - t = -δ by ring, abs_neg, abs_of_pos hδ]
    · refine (h.norm_sub_le _ _).trans_eq ?_
      rw [show t + δ - t = δ by ring, abs_of_pos hδ]
  rw [hsum]
  rw [norm_sub_rev (view γ t x) (view γ t y)] at q1
  rw [norm_sub_rev (view γ t y) (view γ t z)] at q1
  linarith

end IsLoop
end MobiusEnergy
