/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.OrthantGaussian.IntegrableMul

set_option autoImplicit false

/-!
# Gaussian integrals over the positive orthant: `integrable_mass`
-/

namespace MathlibExt.OrthantGaussian

open MeasureTheory Set Filter Topology

noncomputable section

variable {n : ℕ} {C : Fin n → Fin n → ℝ} {s : Fin n → ℝ}

/-- the integrals -/
def mass (C : Fin n → Fin n → ℝ) : ℝ := ∫ s, Real.exp (-quad C s) ∂orthant n

def moment (C : Fin n → Fin n → ℝ) (i : Fin n) : ℝ := ∫ s, s i * Real.exp (-quad C s) ∂orthant n

def moment₂ (C : Fin n → Fin n → ℝ) (i j : Fin n) : ℝ := ∫ s, s i * s j * Real.exp (-quad C s) ∂orthant n

theorem integrable_mass (h : Unital C) : Integrable (fun s => Real.exp (-quad C s)) (orthant n) := by
  simpa using integrable_mul h (p := fun _ => 1) continuous_const fun s => by simpa using one_le_prod s

end

end MathlibExt.OrthantGaussian
