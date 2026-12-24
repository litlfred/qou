/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.OrthantGaussian.IntegrableMoment₂

set_option autoImplicit false

/-!
# Gaussian integrals over the positive orthant: `integral_split`
-/

namespace MathlibExt.OrthantGaussian

open MeasureTheory Set Filter Topology

noncomputable section

variable {n : ℕ} {C : Fin n → Fin n → ℝ} {s : Fin n → ℝ}

/-! ### Integration by parts -/

section parts

variable {C : Fin (n + 1) → Fin (n + 1) → ℝ} {k : Fin (n + 1)}

theorem integral_split (k : Fin (n + 1)) {F : (Fin (n + 1) → ℝ) → ℝ} (hF : Integrable F (orthant (n + 1))) :
    ∫ s, F s ∂orthant (n + 1) = ∫ y, (∫ t in Ioi (0 : ℝ), F (k.insertNth t y)) ∂orthant n ∧
      ∀ᵐ y ∂orthant n, IntegrableOn (fun t : ℝ => F (k.insertNth t y)) (Ioi 0) := by
  have m := (measurePreserving_piFinSuccAbove (fun _ : Fin (n + 1) => (volume : Measure ℝ).restrict (Ioi 0)) k).symm
  have hF' : Integrable (fun z : ℝ × (Fin n → ℝ) => F (k.insertNth z.1 z.2)) (((volume : Measure ℝ).restrict (Ioi 0)).prod (orthant n)) :=
    m.integrable_comp_of_integrable hF
  constructor
  · rw [← integral_prod_symm _ hF']
    exact (m.integral_comp' F).symm
  · exact hF'.prod_left_ae

end parts

end

end MathlibExt.OrthantGaussian
