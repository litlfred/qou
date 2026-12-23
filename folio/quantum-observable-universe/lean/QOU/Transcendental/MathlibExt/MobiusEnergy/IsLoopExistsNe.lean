import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import Mathlib.Analysis.SpecialFunctions.NonIntegrable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.LoopDefs
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopNeOfLintegralNeTop
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopAeLintegralNeTop

/-!
# The Möbius energy of a rectifiable loop: `exists_ne`

Archimedean step: T3 `exists_ne`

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
/-- A loop of finite energy is not constant on any interval. -/
theorem exists_ne (hfin : loopEnergy ℓ γ ≠ ∞) {a b : ℝ} (ha : 0 ≤ a) (hab : a < b) (hb : b ≤ ℓ) :
    ∃ x ∈ Icc a b, ∃ y ∈ Icc a b, γ x ≠ γ y := by
  by_contra hcon
  push_neg at hcon
  have h1 : ∀ᵐ t ∂volume.restrict (Ioo a b), ∫⁻ s in Ioc 0 ℓ, loopIntegrand ℓ γ t s ≠ ∞ :=
    ae_restrict_of_ae_restrict_of_subset (t := Ioc 0 ℓ) (fun x hx => ⟨by linarith [hx.1], by linarith [hx.2]⟩)
      (h.ae_lintegral_ne_top hfin)
  haveI : NeBot (ae (volume.restrict (Ioo a b))) := by
    rw [ae_neBot, Ne, Measure.restrict_eq_zero, Real.volume_Ioo, ENNReal.ofReal_eq_zero]; linarith
  obtain ⟨t, h2, ht⟩ := (h1.and (ae_restrict_mem measurableSet_Ioo)).exists
  exact h.ne_of_lintegral_ne_top h2 (s := b) ⟨ht.2, by linarith [ht.1]⟩
    (hcon b ⟨hab.le, le_rfl⟩ t ⟨ht.1.le, ht.2.le⟩)

end IsLoop
end MobiusEnergy
