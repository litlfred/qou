import QOU.Transcendental.Observations.CoulombFormDomain.ToL2Apply

/-!
# CoulombFormDomain: `toL2_core`

One archimedean statement of `QOU.Transcendental.Observations.CoulombFormDomain`.

Archimedean step: T3 toL2_core
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombFormDomain

open MeasureTheory Set Polynomial Filter InnerProductSpace
open QOU.Observations.CoulombRadialLadder QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombRadialIntegralReal

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {ℓ : ℕ} {β κ : ℝ}

theorem toL2_core (hκ : κ ≠ 0) {p : ℝ} (hp : 0 < p) (P : ℝ[X]) :
    toL2 ℓ β κ (core ℓ β κ hp P) = expL2 hp (X ^ (ℓ + 1) * P) := by
  have hκ' : (κ : ℂ) ≠ 0 := by exact_mod_cast hκ
  rw [toL2_apply]
  show (κ⁻¹ : ℂ) • (corePair ℓ β κ hp P).snd = _
  rw [corePair_snd, smul_smul, inv_mul_cancel₀ hκ', one_smul]

end QOU.Transcendental.Observations.CoulombFormDomain
