import QOU.Transcendental.Observations.CoulombFormDomain.CorePairMem

/-!
# CoulombFormDomain: `gradPair_fst`

One archimedean statement of `QOU.Transcendental.Observations.CoulombFormDomain`.

Archimedean step: T3 gradPair_fst
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombFormDomain

open MeasureTheory Set Polynomial Filter InnerProductSpace
open QOU.Observations.CoulombRadialLadder QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombRadialIntegralReal

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {ℓ : ℕ} {β κ : ℝ}

/-- `r^{ℓ+1} e^{−pr} P` as an element of the form space. -/
noncomputable def core (ℓ : ℕ) (β κ : ℝ) {p : ℝ} (hp : 0 < p) (P : ℝ[X]) : formSpace ℓ β κ :=
  ⟨corePair ℓ β κ hp P, corePair_mem hp P⟩

/-- The pair of the function `r^{ℓ+1} e^{−pr} P` with `ℓ ≥ 1`, one power of `r` lower than the bound
states of orbital number `ℓ + 1`. -/
noncomputable def gradPair (ℓ : ℕ) (β κ : ℝ) {p : ℝ} (hp : 0 < p) (P : ℝ[X]) : Pair :=
  WithLp.toLp 2 (expL2 hp (X ^ ℓ * (X * lowPoly β p P - P)), (κ : ℂ) • expL2 hp (X ^ (ℓ + 1) * P))

theorem gradPair_fst {p : ℝ} (hp : 0 < p) (P : ℝ[X]) :
    (gradPair ℓ β κ hp P).fst = expL2 hp (X ^ ℓ * (X * lowPoly β p P - P)) := rfl

end QOU.Transcendental.Observations.CoulombFormDomain
