import QOU.Transcendental.Zeta.HaberlandPairing

/-!
# Translation of a half line

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 shift_ray
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Haberland
open Complex MeasureTheory Set Filter Topology ComplexConjugate Polynomial PeriodPolynomial

/-- Translation of a half line. -/
theorem shift_ray (F : ℝ → ℂ) :
    (IntegrableOn (fun t => F (t + 1)) (Ioi 0) ↔ IntegrableOn F (Ioi 1)) ∧
      ∫ t in Ioi (0 : ℝ), F (t + 1) = ∫ t in Ioi (1 : ℝ), F t := by
  have hp : (fun t : ℝ => t + 1) ⁻¹' Ioi 1 = Ioi 0 := by ext t; simp
  have hm := measurePreserving_add_right volume (1 : ℝ)
  have he := (MeasurableEquiv.addRight (1 : ℝ)).measurableEmbedding
  rw [← hp]
  exact ⟨hm.integrableOn_comp_preimage he, hm.setIntegral_preimage_emb he F _⟩

end QOU.Transcendental.Zeta.Haberland
