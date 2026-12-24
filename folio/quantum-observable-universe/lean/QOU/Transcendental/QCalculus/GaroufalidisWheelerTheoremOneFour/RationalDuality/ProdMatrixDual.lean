/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RationalDuality.RatValueDual

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `prodMatrix_dual`

The matrix of rational functions is dual to itself under `q ↦ q⁻¹`.

Archimedean step: T3 `prodMatrix_dual`
-/

set_option linter.unusedSectionVars false

open Finset Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {n : ℕ} {a b : Fin (n + 1) → ℂ} {q : ℂ}

variable {t : ℂ}

/-- **The matrix of rational functions is dual to itself** under `q ↦ q⁻¹`, `a ↦ q⁻¹ a`, `b ↦ q⁻² b`. -/
theorem prodMatrix_dual (h : GenericParam a b q) (ht : ArgOff a b q t) (i l : Fin (n + 1)) :
    entry (prodMatrix (fun i => q⁻¹ * a i) (fun i => (q ^ 2)⁻¹ * b i) q⁻¹ t) i l = entry (prodMatrix a b q t) l i := by
  have h0 := h.q0
  obtain ⟨h1, h2⟩ := ht.nat h0 i
  have h3 := nodeSum_eq h h1 h2 (l + i)
  have h4 := ratValue_dual h (ht.mul_pow h0 l) (l + i)
  rw [Fintype.card_fin] at h3
  rw [show (q ^ ((l : ℕ) + i))⁻¹ * (q ^ (l : ℕ) * t) = (q ^ (i : ℕ))⁻¹ * t by rw [pow_add]; field_simp, h3] at h4
  rw [prodMatrix, prodMatrix, entry_ofEntries, entry_ofEntries, h4, inv_pow, inv_inv, add_comm (i : ℕ)]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
