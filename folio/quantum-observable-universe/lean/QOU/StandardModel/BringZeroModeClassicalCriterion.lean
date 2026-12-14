/-
Copyright (c) 2026 QOU contributors. All rights reserved.
-/
import Mathlib.Tactic

/-!
# Bring `Σ₄` Zero-Mode `q → 1` Dichotomy: Modular-Defect vs Static-Charge Coupling (`qou-vexf`)

Formalizes the electromagnetic half of `NF-P6` (bean `qou-vexf`, addressing `qou-aemx` and
`qou-az9l`) over a generic integral domain `K` (§7c, zero `ℝ`, zero empirical literals, zero `sorry`):

1. **Regime I — Modular-Defect Charge Coupling (`modularDefect_em_vanishes_at_one`):**
   Cleared Cartan modular defect `2 Δν_X(q) = F_X - F_X⁻¹` vanishes at the classical point `F_X = 1`,
   so pair energy vanishes identically at `q = 1` even when `α⁻¹(1) = Z_top + T(1)` is a unit.

2. **Regime II — Static Charge Coupling (`staticCharge_incompatible_with_finite_alphaInv`):**
   For nonzero static charges `Q_A ≠ 0, Q_B ≠ 0`, `α · Q_A · Q_B = 0 ↔ α = 0`, which is impossible
   whenever `(Z_top + T(1)) · α = 1`.

-- Ref: [leitner2026] beans qou-vexf, qou-aemx, qou-az9l, qou-qzvs
-/

namespace QOU.AlphaEM.BringZeroModeClassicalCriterion

section GenericCommRing

variable {K : Type*} [CommRing K]

/-- Inverse electromagnetic coupling `α⁻¹ = Z_top + T_tower`. -/
def alphaInvAnsatz (zTop towerVal : K) : K := zTop + towerVal

/-- Electromagnetic coupling from a unit inverse coupling `α⁻¹ : Kˣ`. -/
def alphaAnsatz (alphaInv : Kˣ) : K := ((alphaInv⁻¹ : Kˣ) : K)

/-- Cleared modular Cartan charge defect `2 Δν(F_X) = F_X - F_X⁻¹` for `fX : Kˣ`. -/
def modularChargeDefect (fX : Kˣ) : K := (fX : K) - ((fX⁻¹ : Kˣ) : K)

/-- Cleared pair electromagnetic energy (`4 · E_mod`) in the modular-defect regime. -/
def emPairModular (alpha : K) (fA fB : Kˣ) : K :=
  alpha * modularChargeDefect fA * modularChargeDefect fB

/-- Pair electromagnetic energy in the static-charge regime: `α · Q_A · Q_B`. -/
def emPairStatic (alpha qA qB : K) : K :=
  alpha * qA * qB

/-- At the classical point `F_X = 1`, `2 Δν(1) = 0`. -/
theorem modularChargeDefect_one : modularChargeDefect (1 : Kˣ) = 0 := by
  unfold modularChargeDefect
  simp

/-- Exact bar-oddness `2 Δν(F_X⁻¹) = -2 Δν(F_X)`. -/
theorem modularChargeDefect_inv (fX : Kˣ) :
    modularChargeDefect fX⁻¹ = -modularChargeDefect fX := by
  unfold modularChargeDefect
  rw [inv_inv]
  ring

/-- **Regime I (Modular-Defect Compatibility with Finite Form B at `q = 1`):**
at `F_A = F_B = 1`, `emPairModular alpha 1 1 = 0` for every `alpha`, even when
`alphaInvAnsatz zTop towerVal * alpha = 1` forces `alpha ≠ 0`. -/
theorem modularDefect_em_vanishes_at_one [Nontrivial K] (zTop towerVal alpha : K) :
    emPairModular alpha 1 1 = 0 ∧
      (alphaInvAnsatz zTop towerVal * alpha = 1 → alpha ≠ 0) := by
  refine ⟨?_, ?_⟩
  · unfold emPairModular
    rw [modularChargeDefect_one, mul_zero]
  · intro hunit ha0
    rw [ha0, mul_zero] at hunit
    exact zero_ne_one hunit

/-- **Regime II (Static-Charge Dichotomy):** over an integral domain, for nonzero static charges
`qA ≠ 0` and `qB ≠ 0`, `emPairStatic alpha qA qB = 0` **if and only if** `alpha = 0`. -/
theorem staticCharge_em_vanishes_iff_alpha_zero [IsDomain K] (alpha qA qB : K)
    (hqA : qA ≠ 0) (hqB : qB ≠ 0) :
    emPairStatic alpha qA qB = 0 ↔ alpha = 0 := by
  unfold emPairStatic
  rw [mul_assoc, mul_eq_zero]
  simp [mul_ne_zero hqA hqB]

/-- **Incompatibility of Static Nonzero Charges with a Finite Invertible `q = 1` Inverse Coupling:**
if `alphaInvAnsatz zTop towerVal * alpha = 1`, then for any `qA ≠ 0` and `qB ≠ 0`,
`emPairStatic alpha qA qB ≠ 0`. -/
theorem staticCharge_incompatible_with_finite_alphaInv [IsDomain K]
    (zTop towerVal alpha qA qB : K)
    (hfin : alphaInvAnsatz zTop towerVal * alpha = 1) (hqA : qA ≠ 0) (hqB : qB ≠ 0) :
    emPairStatic alpha qA qB ≠ 0 := by
  intro hzero
  have ha0 := (staticCharge_em_vanishes_iff_alpha_zero alpha qA qB hqA hqB).mp hzero
  exact (modularDefect_em_vanishes_at_one zTop towerVal alpha).2 hfin ha0

end GenericCommRing

end QOU.AlphaEM.BringZeroModeClassicalCriterion
