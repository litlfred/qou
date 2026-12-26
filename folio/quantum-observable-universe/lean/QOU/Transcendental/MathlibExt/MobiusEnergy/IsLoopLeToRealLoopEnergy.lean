import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import Mathlib.Analysis.SpecialFunctions.NonIntegrable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.LoopDefs
import QOU.Transcendental.MathlibExt.MobiusEnergy.ArcIntegralSub
import QOU.Transcendental.MathlibExt.MobiusEnergy.OfRealIntegralLe
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopContinuous
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopLeLintegral
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopLintegralInner

/-!
# The Möbius energy of a rectifiable loop: `le_toReal_loopEnergy`

Archimedean step: T3 `le_toReal_loopEnergy`

-- Ref: [bryson-freedman-he-wang1993] Theorem A
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace ENNReal

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

namespace IsLoop
variable {ℓ : ℝ} {γ : ℝ → E} (h : IsLoop ℓ γ)
include h

/-- The basic estimate, integrated over the curve. -/
theorem le_toReal_loopEnergy (hfin : loopEnergy ℓ γ ≠ ∞) {δ a b c : ℝ} (hδ : 0 < δ) (hδ' : δ < ℓ / 2)
    (ha : δ ≤ a) (hab : a ≤ b) (hbc : b ≤ c) (hc : c ≤ ℓ - δ) :
    4 - (∫ t in (0)..ℓ, (2 * δ - ‖γ (t + 2 * δ) - γ t‖)) / δ ^ 2
      + (∫ t in (0)..ℓ, ptolemy γ t (t + a) (t + b) (t + c)) / ℓ ^ 3 ≤ (loopEnergy ℓ γ).toReal := by
  have hℓ := h.pos
  have hγ := h.continuous
  have hP : Continuous fun t => ptolemy γ t (t + a) (t + b) (t + c) := by unfold ptolemy; fun_prop
  have hA : Continuous fun t => ‖γ (t + δ) - γ (t - δ)‖ := by fun_prop
  have hF : Continuous fun t => ‖γ (t + δ) - γ (t - δ)‖ / δ ^ 2 - 2 / δ + 4 / ℓ
      + ptolemy γ t (t + a) (t + b) (t + c) / ℓ ^ 3 := by fun_prop
  have h1 : ENNReal.ofReal (∫ t in Ioc 0 ℓ, (‖γ (t + δ) - γ (t - δ)‖ / δ ^ 2 - 2 / δ + 4 / ℓ
      + ptolemy γ t (t + a) (t + b) (t + c) / ℓ ^ 3)) ≤ loopEnergy ℓ γ := by
    refine (ofReal_integral_le (hF.integrableOn_Icc.mono_set Ioc_subset_Icc_self)).trans (lintegral_mono fun t => ?_)
    simp only
    rw [h.lintegral_inner t]
    exact h.le_lintegral hδ (by linarith) (by linarith) (by linarith) (by linarith) hδ'
  have h2 := (ENNReal.ofReal_le_iff_le_toReal hfin).1 h1
  refine le_trans (le_of_eq ?_) h2
  have hshift : ∫ t in (0)..ℓ, ‖γ (t + δ) - γ (t - δ)‖ = ∫ t in (0)..ℓ, ‖γ (t + 2 * δ) - γ t‖ := by
    have hper : Function.Periodic (fun t => ‖γ (t + 2 * δ) - γ t‖) ℓ := fun t => by
      change ‖γ (t + ℓ + 2 * δ) - γ (t + ℓ)‖ = _
      rw [add_right_comm, h.periodic, h.periodic]
    have e1 := intervalIntegral.integral_comp_sub_right (a := 0) (b := ℓ) (fun t => ‖γ (t + 2 * δ) - γ t‖) δ
    have e2 := hper.intervalIntegral_add_eq (0 - δ) 0
    rw [zero_add] at e2
    rw [show ℓ - δ = 0 - δ + ℓ by ring, e2] at e1
    rw [← e1]
    refine intervalIntegral.integral_congr fun t _ => ?_
    rw [show t - δ + 2 * δ = t + δ by ring]
  have i1 : IntervalIntegrable (fun t => ‖γ (t + δ) - γ (t - δ)‖ / δ ^ 2) volume 0 ℓ :=
    (by fun_prop : Continuous _).intervalIntegrable _ _
  have e4 := intervalIntegral.integral_div (a := 0) (b := ℓ) (μ := volume) (ℓ ^ 3)
    (fun t => ptolemy γ t (t + a) (t + b) (t + c))
  have i2 : IntervalIntegrable (fun t => ptolemy γ t (t + a) (t + b) (t + c) / ℓ ^ 3) volume 0 ℓ :=
    (by fun_prop : Continuous _).intervalIntegrable _ _
  have i3 : IntervalIntegrable (fun t => ‖γ (t + 2 * δ) - γ t‖) volume 0 ℓ :=
    (by fun_prop : Continuous _).intervalIntegrable _ _
  rw [← intervalIntegral.integral_of_le hℓ.le, intervalIntegral.integral_add
    ((i1.sub intervalIntegrable_const).add intervalIntegrable_const) i2,
    intervalIntegral.integral_add (i1.sub intervalIntegrable_const) intervalIntegrable_const,
    intervalIntegral.integral_sub i1 intervalIntegrable_const, intervalIntegral.integral_div, hshift, intervalIntegral.integral_sub intervalIntegrable_const i3]
  simp only [intervalIntegral.integral_const, sub_zero, smul_eq_mul]
  rw [e4]
  generalize ∫ t in (0)..ℓ, ‖γ (t + 2 * δ) - γ t‖ = I
  generalize (∫ t in (0)..ℓ, ptolemy γ t (t + a) (t + b) (t + c)) / ℓ ^ 3 = J
  field_simp
  ring

end IsLoop
end MobiusEnergy
