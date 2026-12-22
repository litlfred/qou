import QOU.Transcendental.MathlibExt.DilogReflection

/-! Definitions for `QOU.Transcendental.MathlibExt.TwoPowerCurveArea`: the two primitives, the potential and the curve. -/

namespace TwoPowerCurve

open Filter Set Real MeasureTheory
open scoped Topology
open _root_.QPochhammer

/-- `η(u) = -Li₂(-u) = Li₂(u) - Li₂(u²)/2`. -/
noncomputable def eta (u : ℝ) : ℝ := LiTwo u - LiTwo (u ^ 2) / 2

/-- Primitive of `a/(e^a - 1)`, vanishing at infinity. -/
noncomputable def primP (a : ℝ) : ℝ := a * Real.log (1 - exp (-a)) - LiTwo (exp (-a))

/-- Primitive of `c/(e^c + 1)`, vanishing at infinity. -/
noncomputable def primE (c : ℝ) : ℝ := -(c * Real.log (1 + exp (-c))) - eta (exp (-c))

/-- `G(a, b) = P(a) - E(b) + E(a+b) - ab`. -/
noncomputable def pot (a b : ℝ) : ℝ := primP a - primE b + primE (a + b) - a * b

/-- `b(a)` runs along the curve `(1 + y^n)/(1 + y) = (1 - t^n)/(1 - t)`, `t = e^{-a}`,
`y = e^b > 1`. -/
def IsPowerCurve (n : ℝ) (b : ℝ → ℝ) : Prop :=
  ∀ a, 0 < a → 0 < b a ∧
    (1 + exp (n * b a)) * (1 - exp (-a)) = (1 - exp (-(n * a))) * (1 + exp (b a))

/-- Logarithm of the left side of the curve. -/
noncomputable def lhsLog (n b : ℝ) : ℝ := Real.log (1 + exp (n * b)) - Real.log (1 + exp b)

end TwoPowerCurve
