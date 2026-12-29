import QOU.Transcendental.MathlibExt.KhesinClosed.AbsGauss
import QOU.Transcendental.MathlibExt.KhesinClosed.NearPair

/-!
# The absolute Gauss integral of two short, almost straight curves: `lintegral_shift_le`

One step towards `lintegral_two_curves`; see `TwoCurves.lean`.

Archimedean step: T3 lintegral_shift_le
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set ENNReal QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

lemma lintegral_shift_le {F : ℝ × ℝ → ℝ≥0∞} (hF : Measurable F) {S T : Set ℝ}
    (hS : S ⊆ Icc (-(1 / 2)) (1 / 2)) (hT : T ⊆ Icc (-(1 / 2)) (1 / 2)) :
    ∫⁻ τ in T, ∫⁻ σ in S, F (τ, σ - τ) ≤
      ∫⁻ r in Icc (-1 : ℝ) 1, ∫⁻ a in Icc (-1 : ℝ) 1, F (r, a) := by
  have h1 : ∀ τ ∈ Icc (-(1 / 2) : ℝ) (1 / 2), ∫⁻ σ in S, F (τ, σ - τ) ≤
      ∫⁻ a in Icc (-1 : ℝ) 1, F (τ, a) := fun τ hτ => by
    calc _ ≤ ∫⁻ σ in (fun σ => σ - τ) ⁻¹' Icc (-1 : ℝ) 1, F (τ, σ - τ) := by
          refine lintegral_mono' (Measure.restrict_mono (fun σ hσ => ?_) le_rfl) le_rfl
          have := hS hσ
          simp only [mem_preimage, mem_Icc] at this hτ ⊢
          constructor <;> linarith
      _ = _ := (measurePreserving_sub_right volume τ).setLIntegral_comp_preimage measurableSet_Icc
          (hF.comp measurable_prodMk_left)
  calc _ ≤ ∫⁻ τ in Icc (-(1 / 2) : ℝ) (1 / 2), ∫⁻ σ in S, F (τ, σ - τ) :=
        lintegral_mono' (Measure.restrict_mono hT le_rfl) le_rfl
    _ ≤ ∫⁻ τ in Icc (-(1 / 2) : ℝ) (1 / 2), ∫⁻ a in Icc (-1 : ℝ) 1, F (τ, a) :=
        setLIntegral_mono' measurableSet_Icc h1
    _ ≤ _ := lintegral_mono' (Measure.restrict_mono
        (Icc_subset_Icc (by norm_num) (by norm_num)) le_rfl) le_rfl

end MathlibExt.KhesinClosed
