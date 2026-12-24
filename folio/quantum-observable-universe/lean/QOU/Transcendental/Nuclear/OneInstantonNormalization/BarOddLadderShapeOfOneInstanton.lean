import QOU.Transcendental.Nuclear.OneInstantonNormalization
import QOU.Transcendental.Nuclear.BarOddLadderShape
import QOU.Transcendental.Nuclear.BarOddLadderShape.HasDerivAtSAtQstar

/-!
# `OneInstantonNormalization`, step 2 of 3: `barOddLadderShape_of_oneInstanton`

Split from `QOU.Transcendental.Nuclear.OneInstantonNormalization` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 barOddLadderShape_of_oneInstanton
-/

set_option autoImplicit false


namespace QOU.QBeta.OneInstantonNormalization

open QOU.QBeta


/-- **The one-instanton Im form realizes a `BarOddLadderShape`.** Given the
one-instanton structure — a differentiable amplitude `M` (the smooth
`𝒜_K·e^{−Re𝔙/πℏ}·prefactor`), an Im-phase factor `Z` with a simple zero at `q*`
(`Z(q*) = 0`, slope `Z′`), a positive combined numerator slope `M(q*)·Z′ > 0`, and the
positive ladder lever `u` — the categorical meridian numerator `A = M·Z` and its lever
`S = A/u³` inhabit `BarOddLadderShape` with `A′ = M(q*)·Z′`. This is the geometric
realization `BarOddLadderShape` names as open, *conditional on* the one-instanton
structure holding for the actual `𝔙_q` (not proved here). -/
theorem barOddLadderShape_of_oneInstanton
    {M Z u : ℝ → ℝ} {qstar M' Z' : ℝ}
    (hM : HasDerivAt M M' qstar) (hZ : HasDerivAt Z Z' qstar) (hZ0 : Z qstar = 0)
    (hslope : 0 < M qstar * Z') (hu : ∀ q, 0 < u q) :
    BarOddLadderShape (fun q => M q * Z q / u q ^ 3) (fun q => M q * Z q) u qstar
      (M qstar * Z') where
  ladder := fun _ => rfl
  u_pos := hu
  zero_at_qstar := by simp [hZ0]
  deriv_at_qstar := numerator_hasDerivAt_at_zero hM hZ hZ0
  slope_pos := hslope


end QOU.QBeta.OneInstantonNormalization
