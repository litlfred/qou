import QOU.Transcendental.Observations.CoulombFormDomain.IsClosedFormSpace

/-!
# CoulombFormDomain: `corePair_fst`

One archimedean statement of `QOU.Transcendental.Observations.CoulombFormDomain`.

Archimedean step: T3 corePair_fst
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombFormDomain

open MeasureTheory Set Polynomial Filter InnerProductSpace
open QOU.Observations.CoulombRadialLadder QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombRadialIntegralReal

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {ℓ : ℕ} {β κ : ℝ}

instance : CompleteSpace (formSpace ℓ β κ) := isClosed_formSpace.completeSpace_coe

/-- The pair of the function `r^{ℓ+1} e^{−pr} P`. -/
noncomputable def corePair (ℓ : ℕ) (β κ : ℝ) {p : ℝ} (hp : 0 < p) (P : ℝ[X]) : Pair :=
  WithLp.toLp 2 (expL2 hp (X ^ (ℓ + 1) * lowPoly β p P), (κ : ℂ) • expL2 hp (X ^ (ℓ + 1) * P))

theorem corePair_fst {p : ℝ} (hp : 0 < p) (P : ℝ[X]) :
    (corePair ℓ β κ hp P).fst = expL2 hp (X ^ (ℓ + 1) * lowPoly β p P) := rfl

end QOU.Transcendental.Observations.CoulombFormDomain
