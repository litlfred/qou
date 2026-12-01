/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QCalculus.BraidKnot.QuantumDilogarithm

/-!
# `QOU.Transcendental.QCalculus.QuantumDilogarithmReal` — Archimedean `ℝ` Specialisation

Archimedean `ℝ`-valued companion to `QCalculus.BraidKnot.QuantumDilogarithm` (`Refs: qou-dk7p`),
living inside `QOU/Transcendental/` with **zero `opaque`s**.

Evaluates the `N`-step real product `phiQRealTrunc N q z = ∏_{k=1}^N (1 - q^{-k} z)⁻¹` and the
`N`-step symmetric `q`-dilogarithm partial sum `li2QRealTrunc N q z = ∑_{n=1}^N z^n / (n [n]_q)`,
recording `phiQRealTrunc_at_zero = 1`, `li2QRealTrunc_at_zero = 0`, `towerTermRealTrunc_at_zero = 0`,
and the archimedean disambiguation `phiQRealTrunc N q 0 ≠ towerTermRealTrunc N q 0` for all `N, q`.

-- Ref: [kashaev1997] Kashaev, Lett. Math. Phys. 39 (1997) 269–275
-- Ref: [leitner2026] prop:mass-endomorphism-tower
-/

set_option autoImplicit false

namespace QOU.BraidKnot.RealSpec

open Finset

/-- Symmetric real `q`-bracket `[n]_q = ∑_{j=0}^{n-1} q^{n - 1 - 2j}` (`[1]_q = 1`). -/
noncomputable def qBracketReal (q : ℝ) (n : ℕ) : ℝ :=
  ∑ j ∈ range n, q ^ ((n : ℤ) - 1 - 2 * (j : ℤ))

/-- Finite real product approximant `Φ_q^{[N]}(z) = ∏_{k=1}^N (1 - q^{-k} z)⁻¹` (`0 opaque`s). -/
noncomputable def phiQRealTrunc (N : ℕ) (q z : ℝ) : ℝ :=
  ∏ k ∈ range N, (1 - (q ^ (k + 1))⁻¹ * z)⁻¹

/-- Finite real partial sum `Li₂^{q,[N]}(z) = ∑_{n=1}^N z^n / (n [n]_q)` (`0 opaque`s). -/
noncomputable def li2QRealTrunc (N : ℕ) (q z : ℝ) : ℝ :=
  ∑ k ∈ range N, z ^ (k + 1) / (((k + 1 : ℕ) : ℝ) * qBracketReal q (k + 1))

/-- Canonical real tower partial sum `-Li₂^{q,[N]}(-|V|)`. -/
noncomputable def towerTermRealTrunc (N : ℕ) (q V : ℝ) : ℝ :=
  -li2QRealTrunc N q (-|V|)

@[simp]
theorem phiQRealTrunc_at_zero (N : ℕ) (q : ℝ) : phiQRealTrunc N q 0 = 1 := by
  simp [phiQRealTrunc]

@[simp]
theorem li2QRealTrunc_at_zero (N : ℕ) (q : ℝ) : li2QRealTrunc N q 0 = 0 := by
  unfold li2QRealTrunc
  refine sum_eq_zero fun k _ => ?_
  rw [zero_pow (Nat.succ_ne_zero k), zero_div]

@[simp]
theorem towerTermRealTrunc_at_zero (N : ℕ) (q : ℝ) : towerTermRealTrunc N q 0 = 0 := by
  simp [towerTermRealTrunc]

theorem phiQRealTrunc_ne_li2QRealTrunc (N : ℕ) :
    ¬ (∀ q z : ℝ, phiQRealTrunc N q z = -li2QRealTrunc N q (-z)) := by
  intro h
  have h0 := h 1 0
  rw [phiQRealTrunc_at_zero, neg_zero, li2QRealTrunc_at_zero, neg_zero] at h0
  exact one_ne_zero h0

theorem phiQRealTrunc_at_zero_ne_towerTermRealTrunc_at_zero (N : ℕ) (q : ℝ) :
    phiQRealTrunc N q 0 ≠ towerTermRealTrunc N q 0 := by
  rw [phiQRealTrunc_at_zero, towerTermRealTrunc_at_zero]
  exact one_ne_zero

end QOU.BraidKnot.RealSpec
