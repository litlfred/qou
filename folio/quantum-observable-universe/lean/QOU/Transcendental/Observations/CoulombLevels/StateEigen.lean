import QOU.Transcendental.Observations.CoulombLevels.NoLevelNeg

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# CoulombLevels: `state_eigen`

One archimedean statement of `QOU.Transcendental.Observations.CoulombLevels`.

Archimedean step: T3 state_eigen
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombLevels

open MeasureTheory Set Polynomial InnerProductSpace
open QOU.Observations.CoulombRadialLadder QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombRadialIntegralReal
open QOU.Transcendental.Observations.CoulombFormDomain
open QOU.Transcendental.Observations.FormResolution

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {ℓ : ℕ} {β κ : ℝ}

/-- **The explicit states are eigenvectors.** -/
theorem state_eigen (hκ : κ ≠ 0) {q : ℝ} (hq : 0 < q) (hs : β ^ 2 + κ ^ 2 - q ^ 2 ≠ 0) {n : ℕ}
    (hn : q * (n + ((ℓ : ℝ) + 1)) = ((ℓ : ℝ) + 1) * β) :
    green (toL2 ℓ β κ) (core ℓ β κ hq (lg ℓ q n))
      = (β ^ 2 + κ ^ 2 - q ^ 2)⁻¹ • core ℓ β κ hq (lg ℓ q n) := by
  set S := core ℓ β κ hq (lg ℓ q n)
  have h : S - (β ^ 2 + κ ^ 2 - q ^ 2) • green (toL2 ℓ β κ) S = 0 := by
    refine ext_inner_right ℂ fun w => ?_
    have h1 := core_defect hκ hq n w
    rw [show defect ℓ β q n = 0 by rw [defect, hn, sub_self, mul_zero], Complex.ofReal_zero, zero_mul, inner_sub_right,
      ← Complex.coe_smul, inner_smul_right, green_inner] at h1
    rw [inner_zero_left, inner_sub_left, ← Complex.coe_smul, inner_smul_left, green_inner',
      Complex.conj_ofReal, h1]
  rw [eq_inv_smul_iff₀ hs]
  exact (sub_eq_zero.1 h).symm

end QOU.Transcendental.Observations.CoulombLevels
