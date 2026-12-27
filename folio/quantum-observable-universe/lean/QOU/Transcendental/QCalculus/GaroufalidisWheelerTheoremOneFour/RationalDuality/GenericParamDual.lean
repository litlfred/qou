/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.WronskianInverse.NormWronskMulDualWronsk
import QOU.Core.GaroufalidisWheeler.ExchangedParameters

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `GenericParam.dual`

The matrix of rational functions is dual to itself under `q ↦ q⁻¹`.

Archimedean step: T3 `GenericParam.dual`
-/

set_option linter.unusedSectionVars false

open Finset Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {n : ℕ} {a b : Fin (n + 1) → ℂ} {q : ℂ}

theorem GenericParam.dual (h : GenericParam a b q) : GenericParam (fun i => (q * a i)⁻¹) (fun i => (b i)⁻¹) q := by
  refine ⟨h.q0, h.q1, fun i => inv_ne_zero (mul_ne_zero h.q0 (h.a0 i)), fun i => inv_ne_zero (h.b0 i), fun i j m k hk => ?_⟩
  have h1 := h.b0 i; have h2 := h.b0 j
  field_simp at hk
  have := h.d j i m k (by rw [mul_comm, hk, mul_comm])
  exact ⟨this.1.symm, this.2⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
