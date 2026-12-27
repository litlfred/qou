/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SelfDualityMatrix.NodeSolNumer

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Proposition 3.1: `scale`

A step of the proof of equation (119), the self-duality of the solution matrices.

Archimedean step: T3 `scale`

-- Ref: [garoufalidis-wheeler-modular] §3.2, Proposition 3.1.
-/

open Finset

open Polynomial (aeval)

open MathlibExt.QPochhammerTheta MathlibExt.QDifference

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {n : ℕ} {A B : Fin (n + 1) → ℂ} {q t β : ℂ}

namespace Separated

/-- Parameters moved by powers of `q`. -/
theorem scale (h : Separated A B q) (k l : Fin (n + 1) → ℤ) (hl : l 0 = 0)
    {A' B' : Fin (n + 1) → ℂ} (hA : ∀ i, A' i = A i * q ^ k i) (hB : ∀ i, B' i = B i * q ^ l i) :
    Separated A' B' q := by
  have h0 := h.q0
  have key : ∀ (x y : ℂ) (u v m : ℤ), x * q ^ u = y * q ^ v * q ^ m → x = y * q ^ (v + m - u) :=
    fun x y u v m hx => by
      rw [zpow_sub₀ h0, zpow_add₀ h0, ← mul_div_assoc, ← mul_assoc, ← hx,
        mul_div_cancel_right₀ _ (zpow_ne_zero _ h0)]
  exact ⟨h0, h.q1, fun i => by rw [hB]; exact mul_ne_zero (h.b0 i) (zpow_ne_zero _ h0),
    by rw [hB, hl, zpow_zero, mul_one, h.bq],
    fun i j hij m hm => h.bb i j hij _ (key _ _ _ _ _ (by rw [← hA' hB i, ← hA' hB j]; exact hm)),
    fun i j m hm => h.ab i j _ (key _ _ _ _ _ (by rw [← hA' hA i, ← hA' hB j]; exact hm))⟩
where
  hA' {A A' : Fin (n + 1) → ℂ} {k : Fin (n + 1) → ℤ} (h : ∀ i, A' i = A i * q ^ k i) (i) :
    A' i = A i * q ^ k i := h i

end Separated

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
