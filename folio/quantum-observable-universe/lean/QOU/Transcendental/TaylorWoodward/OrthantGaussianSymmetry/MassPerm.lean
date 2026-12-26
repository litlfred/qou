/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.OrthantGaussian

set_option autoImplicit false

/-!
# Symmetry and bounds of the Gaussian integral over an orthant
-/

namespace MathlibExt.OrthantGaussian

open MeasureTheory

variable {n : ℕ} {C : Fin n → Fin n → ℝ}

/-- the integral does not depend on the order of the variables -/
theorem mass_perm (C : Fin n → Fin n → ℝ) (σ : Equiv.Perm (Fin n)) : mass (fun i j => C (σ i) (σ j)) = mass C := by
  have m := measurePreserving_piCongrLeft (fun _ : Fin n => (volume : Measure ℝ).restrict (Set.Ioi 0)) σ
  have := m.integral_comp' (g := fun s => Real.exp (-quad C s))
  unfold mass orthant
  rw [← this]
  refine integral_congr_ae (Filter.Eventually.of_forall fun s => ?_)
  dsimp only
  congr 2
  unfold quad
  symm
  rw [← Equiv.sum_comp σ]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [← Equiv.sum_comp σ]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [MeasurableEquiv.coe_piCongrLeft, Equiv.piCongrLeft_apply_apply, Equiv.piCongrLeft_apply_apply]

end MathlibExt.OrthantGaussian
