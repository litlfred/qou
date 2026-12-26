import QOU.Transcendental.Observations.CoulombFormDomain.ExpL2Add

/-!
# CoulombFormDomain: `expL2_smul`

One archimedean statement of `QOU.Transcendental.Observations.CoulombFormDomain`.

Archimedean step: T3 expL2_smul
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombFormDomain

open MeasureTheory Set Polynomial Filter InnerProductSpace
open QOU.Observations.CoulombRadialLadder QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombRadialIntegralReal

local notation "⟪" x ", " y "⟫" => inner ℂ x y

theorem expL2_smul {q : ℝ} (hq : 0 < q) (a : ℝ) (Q : ℝ[X]) : expL2 hq (C a * Q) = (a : ℂ) • expL2 hq Q := by
  rw [expL2, expL2, ← MemLp.toLp_const_smul]
  exact MemLp.toLp_congr _ _ (Eventually.of_forall fun r => by simp [expPoly]; ring)

end QOU.Transcendental.Observations.CoulombFormDomain
