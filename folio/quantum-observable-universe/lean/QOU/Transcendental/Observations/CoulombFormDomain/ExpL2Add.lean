import QOU.Transcendental.Observations.CoulombFormDomain.ExpPolyMemLp

/-!
# CoulombFormDomain: `expL2_add`

One archimedean statement of `QOU.Transcendental.Observations.CoulombFormDomain`.

Archimedean step: T3 expL2_add
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombFormDomain

open MeasureTheory Set Polynomial Filter InnerProductSpace
open QOU.Observations.CoulombRadialLadder QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombRadialIntegralReal

local notation "⟪" x ", " y "⟫" => inner ℂ x y

/-- `e^{−qr} Q(r)` as an element of `L²(0, ∞)`. -/
noncomputable def expL2 {q : ℝ} (hq : 0 < q) (Q : ℝ[X]) : L2 := (expPoly_memLp hq Q).toLp _

theorem expL2_add {q : ℝ} (hq : 0 < q) (P Q : ℝ[X]) : expL2 hq (P + Q) = expL2 hq P + expL2 hq Q := by
  rw [expL2, expL2, expL2, ← MemLp.toLp_add]
  exact MemLp.toLp_congr _ _ (Eventually.of_forall fun r => by simp [expPoly, mul_add])

end QOU.Transcendental.Observations.CoulombFormDomain
