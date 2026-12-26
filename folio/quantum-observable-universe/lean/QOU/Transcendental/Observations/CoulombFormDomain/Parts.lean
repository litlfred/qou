import QOU.Transcendental.Observations.CoulombFormDomain.CorePairSnd

/-!
# CoulombFormDomain: `parts`

One archimedean statement of `QOU.Transcendental.Observations.CoulombFormDomain`.

Archimedean step: T3 parts
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombFormDomain

open MeasureTheory Set Polynomial Filter InnerProductSpace
open QOU.Observations.CoulombRadialLadder QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombRadialIntegralReal

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {ℓ : ℕ} {β κ : ℝ}

/-- Integration by parts, both functions of the form `e^{−qr}·polynomial`. -/
theorem parts {p q : ℝ} (hp : 0 < p) (hq : 0 < q) (F G A B : ℝ[X])
    (h : F * A - G * B = derivative (F * B) - C (q + p) * (F * B)) (h0 : (F * B).coeff 0 = 0) :
    ⟪expL2 hq F, expL2 hp A⟫ = ⟪expL2 hq G, expL2 hp B⟫ := by
  rw [inner_expL2, inner_expL2, ← sub_eq_zero, ← Complex.ofReal_sub, ← map_sub, h,
    (expInt_boundary (add_pos hq hp)).rule, h0, neg_zero, Complex.ofReal_zero]

end QOU.Transcendental.Observations.CoulombFormDomain
