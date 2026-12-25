import QOU.Transcendental.Observations.CoulombFormDomain.GradPairFst

/-!
# CoulombFormDomain: `gradPair_snd`

One archimedean statement of `QOU.Transcendental.Observations.CoulombFormDomain`.

Archimedean step: T3 gradPair_snd
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombFormDomain

open MeasureTheory Set Polynomial Filter InnerProductSpace
open QOU.Observations.CoulombRadialLadder QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombRadialIntegralReal

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {ℓ : ℕ} {β κ : ℝ}

theorem gradPair_snd {p : ℝ} (hp : 0 < p) (P : ℝ[X]) :
    (gradPair ℓ β κ hp P).snd = (κ : ℂ) • expL2 hp (X ^ (ℓ + 1) * P) := rfl

end QOU.Transcendental.Observations.CoulombFormDomain
