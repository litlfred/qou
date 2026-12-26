import QOU.Transcendental.Observations.CoulombGap.CombNorm

/-!
# CoulombGap: `change_comb`

One archimedean statement of `QOU.Transcendental.Observations.CoulombGap`.

Archimedean step: T3 change_comb
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombGap

open MeasureTheory Set Polynomial InnerProductSpace
open QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombFormDomain
open QOU.Transcendental.Observations.FormResolution
open QOU.Transcendental.Observations.CoulombLevels

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {ℓ : ℕ} {β κ : ℝ}

theorem change_comb {q : ℝ} (hq : 0 < q) (F : Finset ℕ) (a : ℕ → ℂ) :
    change (ℓ := ℓ) (β := 0) hq.ne' β κ (comb ℓ 0 q hq F a) = comb ℓ β κ hq F a := by
  simp only [comb, map_sum, map_smul, lagState, change_core hq.ne' β κ hq]

end QOU.Transcendental.Observations.CoulombGap
