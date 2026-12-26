import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import Mathlib.Analysis.SpecialFunctions.NonIntegrable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.LoopDefs
import QOU.Transcendental.MathlibExt.MobiusEnergy.DistCircle
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopNormSubLe

/-!
# The Möbius energy of a rectifiable loop: `ofReal_le_loopIntegrand`

Archimedean step: T3 `ofReal_le_loopIntegrand`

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
/-- Near the diagonal the integrand controls the defect of the chord. -/
theorem ofReal_le_loopIntegrand {t x : ℝ} (hx : 0 < x) (hx' : x ≤ ℓ / 2) :
    ENNReal.ofReal ((x - ‖γ (t + x) - γ t‖) / x ^ 3) ≤ loopIntegrand ℓ γ t (t + x) := by
  have hℓ := h.pos
  have hD : ‖((t + x - t : ℝ) : AddCircle ℓ)‖ = x := by
    rw [dist_circle ⟨by linarith, by linarith⟩, add_sub_cancel_left, min_eq_left (by linarith)]
  rw [loopIntegrand, hD]
  have hc : ‖γ (t + x) - γ t‖ ≤ x := (h.norm_sub_le _ _).trans_eq (by rw [add_sub_cancel_left, abs_of_pos hx])
  rcases (norm_nonneg (γ (t + x) - γ t)).eq_or_lt with e | hpos
  · rw [← e, zero_pow two_ne_zero, ENNReal.ofReal_zero, ENNReal.inv_zero,
      ENNReal.top_sub (ENNReal.inv_ne_top.2 (ENNReal.ofReal_pos.2 (by positivity)).ne')]
    exact le_top
  set c := ‖γ (t + x) - γ t‖
  rw [← ENNReal.ofReal_inv_of_pos (by positivity), ← ENNReal.ofReal_inv_of_pos (by positivity),
    ← ENNReal.ofReal_sub _ (by positivity)]
  refine ENNReal.ofReal_le_ofReal ?_
  rw [show (c ^ 2)⁻¹ - (x ^ 2)⁻¹ = (x - c) * (x + c) / (c ^ 2 * x ^ 2) by field_simp; ring,
    div_le_div_iff₀ (by positivity) (by positivity)]
  have h1 : c ^ 2 ≤ x ^ 2 := pow_le_pow_left₀ hpos.le hc 2
  calc (x - c) * (c ^ 2 * x ^ 2) ≤ (x - c) * (x ^ 2 * x ^ 2) := by
        have := sub_nonneg.2 hc; gcongr
    _ = (x - c) * x * x ^ 3 := by ring
    _ ≤ (x - c) * (x + c) * x ^ 3 := by
        have := sub_nonneg.2 hc; gcongr; linarith

end IsLoop
end MobiusEnergy
