import QOU.Transcendental.Nuclear.OneInstantonNormalization.BarOddLadderShapeOfOneInstanton
import QOU.Transcendental.Nuclear.BarOddLadderShape
import QOU.Transcendental.Nuclear.BarOddLadderShape.HasDerivAtSAtQstar

/-!
# `OneInstantonNormalization`, step 3 of 3: `hasDerivAt_S_at_qstar_oneInstanton`

Split from `QOU.Transcendental.Nuclear.OneInstantonNormalization` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_S_at_qstar_oneInstanton
-/

set_option autoImplicit false


namespace QOU.QBeta.OneInstantonNormalization

open QOU.QBeta


/-- **Consequence: the geometric `S`-slope at `q*` is `M(q*)·Z′ / u(q*)³`, exact.**
Chaining the realization into `BarOddLadderShape.hasDerivAt_S_at_qstar`: the
one-instanton lever slope at `q*` is the pure static lever with the amplitude
log-derivative dropping out — the committed exactness, now with the numerator slope
given geometrically as amplitude × phase-slope. The open magnitude check is
`M(q*)·Z′ = A′ ≈ +2.37`. -/
theorem hasDerivAt_S_at_qstar_oneInstanton
    {M Z u : ℝ → ℝ} {qstar M' Z' u' : ℝ}
    (hM : HasDerivAt M M' qstar) (hZ : HasDerivAt Z Z' qstar) (hZ0 : Z qstar = 0)
    (hslope : 0 < M qstar * Z') (hu : ∀ q, 0 < u q) (hu' : HasDerivAt u u' qstar) :
    HasDerivAt (fun q => M q * Z q / u q ^ 3) (M qstar * Z' / u qstar ^ 3) qstar := by
  have hinst : BarOddLadderShape (fun q => M q * Z q / u q ^ 3) (fun q => M q * Z q) u
      qstar (M qstar * Z') := barOddLadderShape_of_oneInstanton hM hZ hZ0 hslope hu
  exact hinst.hasDerivAt_S_at_qstar hu'


end QOU.QBeta.OneInstantonNormalization
