/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SelfDualityMatrix.ThetaRatioShift

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Proposition 3.1: `ok`

A step of the proof of equation (119), the self-duality of the solution matrices.

Archimedean step: T3 `ok`

-- Ref: [garoufalidis-wheeler-modular] §3.2, Proposition 3.1.
-/

open Finset

open Polynomial (aeval)

open MathlibExt.QPochhammerTheta MathlibExt.QDifference

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {n : ℕ}

variable {A B : Fin (n + 1) → ℂ} {q t : ℂ}

namespace Separated

theorem ok (h : Separated A B q) (j : Fin (n + 1)) (t : ℂ) : SeriesOK (nodeParam A B q j t) := by
  refine ⟨h.q0, h.q1, fun i l hl => ?_⟩
  simp only [nodeParam] at hl
  have hj := h.b0 j
  by_cases hij : i = j
  · subst hij
    rw [mul_div_assoc, div_self hj, mul_one, ← pow_succ'] at hl
    have h1 : ‖q ^ (l + 1)‖ < 1 := by
      rw [norm_pow]; exact pow_lt_one₀ (norm_nonneg _) h.q1 (by omega)
    rw [hl, norm_one] at h1; exact lt_irrefl _ h1
  · refine h.bb i j hij (-((l : ℤ) + 1)) ?_
    rw [zpow_neg, zpow_add₀ h.q0, zpow_natCast, zpow_one]
    have := h.q0
    field_simp at hl ⊢
    linear_combination hl

end Separated

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
