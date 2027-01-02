import QOU.Transcendental.Observations.CoulombLevels.LagInner

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# CoulombLevels: `core_defect`

One archimedean statement of `QOU.Transcendental.Observations.CoulombLevels`.

Archimedean step: T3 core_defect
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

/-- `⟨v, (1 − s K) w⟩` for a Laguerre function `v`. -/
theorem core_defect (hκ : κ ≠ 0) {q : ℝ} (hq : 0 < q) (n : ℕ) (w : formSpace ℓ β κ) :
    ⟪core ℓ β κ hq (lg ℓ q n), w - (β ^ 2 + κ ^ 2 - q ^ 2) • green (toL2 ℓ β κ) w⟫
      = ((defect ℓ β q n : ℝ) : ℂ)
        * ⟪expL2 hq (X ^ ℓ * lg ℓ q n), toL2 ℓ β κ w⟫ := by
  rw [inner_sub_right, ← Complex.coe_smul, inner_smul_right, green_inner, core_inner hκ,
    toL2_core hκ, hamPoly_lag,
    show X ^ ℓ * (C (defect ℓ β q n) * lg ℓ q n
        + C (β ^ 2 + κ ^ 2 - q ^ 2) * (X * lg ℓ q n))
      = C (defect ℓ β q n) * (X ^ ℓ * lg ℓ q n)
        + C (β ^ 2 + κ ^ 2 - q ^ 2) * (X ^ (ℓ + 1) * lg ℓ q n) by ring,
    expL2_add, expL2_smul, expL2_smul, inner_add_left, inner_smul_left, inner_smul_left, Complex.conj_ofReal,
    Complex.conj_ofReal]
  ring

end QOU.Transcendental.Observations.CoulombLevels
