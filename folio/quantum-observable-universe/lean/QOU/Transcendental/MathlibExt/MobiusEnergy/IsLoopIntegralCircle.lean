import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import Mathlib.Analysis.SpecialFunctions.NonIntegrable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.LoopDefs
import QOU.Transcendental.MathlibExt.MobiusEnergy.HasDerivAtPrim
import QOU.Transcendental.MathlibExt.MobiusEnergy.ArcHasDerivAtPrim
import QOU.Transcendental.MathlibExt.MobiusEnergy.DistCircle

/-!
# The Möbius energy of a rectifiable loop: `integral_circle`

Archimedean step: T3 `integral_circle`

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
theorem integral_circle {t δ : ℝ} (hδ : 0 < δ) (hδ' : δ ≤ ℓ / 2) :
    IntervalIntegrable (fun s => (‖((s - t : ℝ) : AddCircle ℓ)‖ ^ 2)⁻¹) volume (t + δ) (t + ℓ - δ) ∧
      ∫ s in t + δ..t + ℓ - δ, (‖((s - t : ℝ) : AddCircle ℓ)‖ ^ 2)⁻¹ = 2 / δ - 4 / ℓ := by
  have hℓ := h.pos
  have hle : t + δ ≤ t + ℓ - δ := by linarith
  have hd (s : ℝ) (hs : s ∈ uIcc (t + δ) (t + ℓ - δ)) :
      HasDerivAt (fun s => prim ℓ (s - t)) (‖((s - t : ℝ) : AddCircle ℓ)‖ ^ 2)⁻¹ s := by
    rw [uIcc_of_le hle] at hs
    rw [← one_div]
    exact (hasDerivAt_prim (by linarith [hs.1]) (by linarith [hs.2])).comp_sub_const s t
  have hi : IntervalIntegrable (fun s => (‖((s - t : ℝ) : AddCircle ℓ)‖ ^ 2)⁻¹) volume (t + δ) (t + ℓ - δ) := by
    refine ContinuousOn.intervalIntegrable (ContinuousOn.inv₀ ?_ fun s hs => ?_)
    · exact (((AddCircle.continuous_mk' _).comp (by fun_prop : Continuous fun s : ℝ => s - t)).norm.pow 2).continuousOn
    · rw [uIcc_of_le hle] at hs
      rw [dist_circle ⟨by linarith [hs.1], by linarith [hs.2]⟩]
      exact pow_ne_zero 2 (lt_min (by linarith [hs.1]) (by linarith [hs.2])).ne'
  refine ⟨hi, ?_⟩
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd hi, show t + δ - t = δ by ring,
    show t + ℓ - δ - t = ℓ - δ by ring, prim, prim, if_pos hδ']
  split_ifs with h1
  · have : ℓ = 2 * δ := by linarith
    rw [this]; field_simp; ring
  · rw [sub_sub_cancel]; field_simp; ring

end IsLoop
end MobiusEnergy
