import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import Mathlib.Analysis.SpecialFunctions.NonIntegrable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.LoopDefs
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopContinuous
import QOU.Transcendental.MathlibExt.MobiusEnergy.PtolemyNonneg
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopFourAddLe

/-!
# The Möbius energy of a rectifiable loop: `ptolemy_eq_zero`

Archimedean step: T3 `ptolemy_eq_zero`

-- Ref: [bryson-freedman-he-wang1993] Theorem A
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace ENNReal

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

namespace IsLoop
variable {ℓ : ℝ} {γ : ℝ → E} (h : IsLoop ℓ γ)
include h

/-- At energy `4`, Ptolemy's inequality is an equality on the curve. -/
theorem ptolemy_eq_zero (h4 : loopEnergy ℓ γ = 4) {a b c : ℝ} (ha : 0 < a) (hab : a ≤ b) (hbc : b ≤ c) (hc : c < ℓ)
    (t : ℝ) : ptolemy γ t (t + a) (t + b) (t + c) = 0 := by
  have hℓ := h.pos
  have hγ := h.continuous
  have h1 := h.four_add_le (by rw [h4]; simp) ha hab hbc hc
  rw [h4] at h1
  have hP : Continuous fun t => ptolemy γ t (t + a) (t + b) (t + c) := by unfold ptolemy; fun_prop
  have h2 : ∫ t in (0)..ℓ, ptolemy γ t (t + a) (t + b) (t + c) ≤ 0 := by
    have : (∫ t in (0)..ℓ, ptolemy γ t (t + a) (t + b) (t + c)) / ℓ ^ 3 ≤ 0 := by
      simp only [ENNReal.toReal_ofNat] at h1; linarith
    rwa [div_le_iff₀ (by positivity), zero_mul] at this
  have hper : Function.Periodic (fun t => ptolemy γ t (t + a) (t + b) (t + c)) ℓ := fun t => by
    simp only [ptolemy, add_right_comm t ℓ, h.periodic _]
  obtain ⟨t', ht', e⟩ := hper.exists_mem_Ico₀ hℓ t
  rw [show ptolemy γ t (t + a) (t + b) (t + c) = _ from e]
  by_contra hne
  have hpos : 0 < ptolemy γ t' (t' + a) (t' + b) (t' + c) := lt_of_le_of_ne (ptolemy_nonneg γ _ _ _ _) (Ne.symm hne)
  refine absurd h2 (not_le.2 ?_)
  exact intervalIntegral.integral_pos hℓ hP.continuousOn (fun t _ => ptolemy_nonneg γ _ _ _ _)
    ⟨t', ⟨ht'.1, ht'.2.le⟩, hpos⟩

end IsLoop
end MobiusEnergy
