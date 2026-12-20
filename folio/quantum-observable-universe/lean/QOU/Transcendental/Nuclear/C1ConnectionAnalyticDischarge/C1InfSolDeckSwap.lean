import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge.InfSideSeriesBracketEqZero

/-!
# `C1ConnectionAnalyticDischarge`, step 14 of 33: `c1InfSol_deck_swap`

Split from `QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 c1InfSol_deck_swap
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open QOU.QBeta.C1Poles
open QOU.QBeta.C1Series
open QOU.QBeta.C1ConnectionAlgebra
open MultiplicativeEllipticLiouville

namespace QOU.QBeta.C1Analytic

/-! ## §2. Canonical Theta-Normalised Solutions, Meromorphy, and Operator Satisfaction -/

/-- Canonical `0`-side solution `y_{0,t}(z) = (θ_P(z) / θ_P(z / t)) · G_t(z)` (`p = P²`, `q = P⁴`). -/
noncomputable def c1ZeroSol (P : ℝ) (t z : ℂ) : ℂ :=
  (qThetaC P z / qThetaC P (z / t)) *
    zeroSideSeries ((P ^ 2 : ℝ) : ℂ) ((P ^ 4 : ℝ) : ℂ) t z

/-- Canonical `∞`-side solution `y_{∞,T}(z) = H_T(z⁻¹) / θ_P(z / T)` (`p = P²`). -/
noncomputable def c1InfSol (P : ℝ) (T z : ℂ) : ℂ :=
  infSideSeries ((P ^ 2 : ℝ) : ℂ) T z⁻¹ / qThetaC P (z / T)

/-- Deck involution swaps the two `∞`-side canonical solutions: `y_{∞,-T}(-z) = y_{∞,T}(z)`. -/
theorem c1InfSol_deck_swap (P : ℝ) (T z : ℂ) :
    c1InfSol P (-T) (-z) = c1InfSol P T z := by
  unfold c1InfSol
  have hdiv : (-z) / (-T) = z / T := neg_div_neg_eq z T
  rw [inv_neg, infSideSeries_neg_T, hdiv]

end QOU.QBeta.C1Analytic
