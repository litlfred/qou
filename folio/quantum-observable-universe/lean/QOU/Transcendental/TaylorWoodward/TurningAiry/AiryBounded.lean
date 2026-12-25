/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningAiry.AiryIm1

set_option autoImplicit false

/-!
# Comparison in the Airy window: `Airy.bounded`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate

noncomputable section

variable {C c e K M R δ w t : ℝ} {a : ℝ → ℝ}

variable {S S' : ℝ → ℂ} {ω : ℂ}

theorem Airy.bounded (A : Airy S S' ω) (R : ℝ) : ∃ M, 1 ≤ M ∧ ∀ x, |x| ≤ R → ‖S x‖ ≤ M ∧ ‖S' x‖ ≤ M := by
  obtain ⟨m, hm⟩ := (isCompact_Icc (a := -R) (b := R)).exists_bound_of_continuousOn (f := S) (fun x _ => (A.d0 x).continuousAt.continuousWithinAt)
  obtain ⟨m', hm'⟩ := (isCompact_Icc (a := -R) (b := R)).exists_bound_of_continuousOn (f := S') (fun x _ => (A.d1 x).continuousAt.continuousWithinAt)
  exact ⟨max 1 (max m m'), le_max_left _ _, fun x hx => ⟨(hm x (abs_le.1 hx)).trans ((le_max_left _ _).trans (le_max_right _ _)),
    (hm' x (abs_le.1 hx)).trans ((le_max_right _ _).trans (le_max_right _ _))⟩⟩

end

end QOU.TaylorWoodward.TurningPoint
