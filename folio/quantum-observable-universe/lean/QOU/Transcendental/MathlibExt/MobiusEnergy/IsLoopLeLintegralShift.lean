import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import Mathlib.Analysis.SpecialFunctions.NonIntegrable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.LoopDefs
import QOU.Transcendental.MathlibExt.MobiusEnergy.OfRealIntegralLe
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopContinuous
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopOfRealLeLoopIntegrand

/-!
# The Möbius energy of a rectifiable loop: `le_lintegral_shift`

Archimedean step: T3 `le_lintegral_shift`

-- Ref: [bryson-freedman-he-wang1993] Theorem A
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace ENNReal

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

namespace IsLoop
variable {ℓ : ℝ} {γ : ℝ → E} (h : IsLoop ℓ γ)
include h

omit [InnerProductSpace ℝ E] in
theorem le_lintegral_shift {ε x : ℝ} (hx : 0 < x) (hxl : x ≤ ℓ / 2)
    (hcon : ε * x ^ 2 ≤ ∫ t in (0)..ℓ, (x - ‖γ (t + x) - γ t‖)) :
    ENNReal.ofReal (ε / x) ≤ ∫⁻ t in Ioc 0 ℓ, loopIntegrand ℓ γ t (t + x) := by
  have hγ := h.continuous
  have hc : Continuous fun t => (x - ‖γ (t + x) - γ t‖) / x ^ 3 := by fun_prop
  have hint : IntegrableOn (fun t => (x - ‖γ (t + x) - γ t‖) / x ^ 3) (Ioc 0 ℓ) :=
    (hc.integrableOn_Icc).mono_set Ioc_subset_Icc_self
  refine le_trans (ENNReal.ofReal_le_ofReal ?_) ((ofReal_integral_le hint).trans
    (lintegral_mono fun t => h.ofReal_le_loopIntegrand hx hxl))
  rw [integral_div, ← intervalIntegral.integral_of_le h.pos.le, le_div_iff₀ (pow_pos hx 3)]
  refine le_trans (le_of_eq ?_) hcon
  field_simp

end IsLoop
end MobiusEnergy
