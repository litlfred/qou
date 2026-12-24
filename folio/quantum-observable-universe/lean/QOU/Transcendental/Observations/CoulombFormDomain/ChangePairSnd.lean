import QOU.Transcendental.Observations.CoulombFormDomain.ChangePairFst

/-!
# CoulombFormDomain: `changePair_snd`

One archimedean statement of `QOU.Transcendental.Observations.CoulombFormDomain`.

Archimedean step: T3 changePair_snd
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombFormDomain

open MeasureTheory Set Polynomial Filter InnerProductSpace
open QOU.Observations.CoulombRadialLadder QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombRadialIntegralReal

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {ℓ : ℕ} {β κ : ℝ}

theorem changePair_snd (β κ β' κ' : ℝ) (w : Pair) :
    (changePair β κ β' κ' w).snd = ((κ' / κ : ℝ) : ℂ) • w.snd := by
  rfl

end QOU.Transcendental.Observations.CoulombFormDomain
