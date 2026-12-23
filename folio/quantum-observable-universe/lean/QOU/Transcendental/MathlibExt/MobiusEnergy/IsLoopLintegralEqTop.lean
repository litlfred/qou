import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import Mathlib.Analysis.SpecialFunctions.NonIntegrable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.LoopDefs
import QOU.Transcendental.MathlibExt.MobiusEnergy.DistCircle
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopNormSubLe

/-!
# The Möbius energy of a rectifiable loop: `lintegral_eq_top`

Archimedean step: T3 `lintegral_eq_top`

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
/-- If the curve comes back to `γ t` the inner integral is infinite. -/
theorem lintegral_eq_top {t a b s₀ δ : ℝ} (hδ : 0 < δ) (hab : a < b) (ha : t + δ ≤ a) (hb : b ≤ t + ℓ - δ)
    (hs₀ : s₀ ∈ Icc a b) (h0 : γ s₀ = γ t) : ∫⁻ s in Ioc a b, loopIntegrand ℓ γ t s = ∞ := by
  by_contra hne
  have hm : AEStronglyMeasurable (fun s : ℝ => (s - s₀)⁻¹) (volume.restrict (Ioc a b)) :=
    (Measurable.inv (by fun_prop)).aestronglyMeasurable
  have hi : IntervalIntegrable (fun s : ℝ => (s - s₀)⁻¹) volume a b := by
    rw [intervalIntegrable_iff_integrableOn_Ioc_of_le hab.le]
    refine ⟨hm, ?_⟩
    have hC : ∫⁻ s in Ioc a b, (loopIntegrand ℓ γ t s + ((ENNReal.ofReal (δ ^ 2))⁻¹ + 1)) < ∞ := by
      rw [lintegral_add_right _ measurable_const, setLIntegral_const]
      refine ENNReal.add_lt_top.2 ⟨lt_top_iff_ne_top.2 hne, ENNReal.mul_lt_top ?_ (by simp)⟩
      refine ENNReal.add_lt_top.2 ⟨ENNReal.inv_lt_top.2 (ENNReal.ofReal_pos.2 (by positivity)), by simp⟩
    refine lt_of_le_of_lt (setLIntegral_mono' measurableSet_Ioc fun s hs => ?_) hC
    have hD : δ ≤ ‖((s - t : ℝ) : AddCircle ℓ)‖ := by
      rw [dist_circle ⟨by linarith [hs.1], by linarith [hs.2]⟩]
      exact le_min (by linarith [hs.1]) (by linarith [hs.2])
    have h1 : ‖γ s - γ t‖ ^ 2 ≤ (s - s₀) ^ 2 := by
      rw [← h0, ← sq_abs (s - s₀)]; exact pow_le_pow_left₀ (norm_nonneg _) (h.norm_sub_le _ _) 2
    calc ‖(s - s₀)⁻¹‖ₑ ≤ (ENNReal.ofReal ((s - s₀) ^ 2))⁻¹ + 1 := by
          rcases eq_or_ne (s - s₀) 0 with e | e
          · simp [e]
          · have hp : 0 < (s - s₀) ^ 2 := by positivity
            rw [← ofReal_norm_eq_enorm, ← ENNReal.ofReal_inv_of_pos hp, ← ENNReal.ofReal_one,
              ← ENNReal.ofReal_add (by positivity) zero_le_one]
            refine ENNReal.ofReal_le_ofReal ?_
            rw [norm_inv, Real.norm_eq_abs, ← sq_abs (s - s₀), ← inv_pow]
            nlinarith [sq_nonneg (|s - s₀|⁻¹ - 1), sq_nonneg |s - s₀|⁻¹]
      _ ≤ (ENNReal.ofReal (‖γ s - γ t‖ ^ 2))⁻¹ + 1 := by gcongr
      _ ≤ loopIntegrand ℓ γ t s + (ENNReal.ofReal (‖((s - t : ℝ) : AddCircle ℓ)‖ ^ 2))⁻¹ + 1 := by
          gcongr; exact le_tsub_add
      _ ≤ _ := by rw [add_assoc]; gcongr
  rw [intervalIntegrable_sub_inv_iff, uIcc_of_le hab.le] at hi
  exact hi.elim hab.ne fun hc => hc hs₀

end IsLoop
end MobiusEnergy
