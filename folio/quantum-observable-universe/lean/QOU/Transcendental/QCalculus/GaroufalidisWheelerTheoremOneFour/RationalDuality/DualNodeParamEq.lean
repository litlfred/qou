/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RationalDuality.GenericParamDual

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `dualNodeParam_eq`

The matrix of rational functions is dual to itself under `q ↦ q⁻¹`.

Archimedean step: T3 `dualNodeParam_eq`
-/

set_option linter.unusedSectionVars false

open Finset Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {n : ℕ} {a b : Fin (n + 1) → ℂ} {q : ℂ}

theorem dualNodeParam_eq (h : GenericParam a b q) (j : Fin (n + 1)) (t : ℂ) :
    dualNodeParam a b q j t = nodeParam (fun i => (q * a i)⁻¹) (fun i => (b i)⁻¹) q j (t * ∏ i, q * a i / b i) := by
  have h0 := h.q0
  have h1 := h.a0; have h2 := h.b0
  simp only [dualNodeParam, nodeParam, Prod.mk.injEq, true_and, and_true]
  constructor <;> funext i <;> have := h1 i <;> have := h2 i <;> have := h2 j <;> field_simp

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
