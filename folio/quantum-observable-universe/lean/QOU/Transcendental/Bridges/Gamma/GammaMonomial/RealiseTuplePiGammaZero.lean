import QOU.Transcendental.Bridges.Gamma.GammaMonomial
import QOU.Core.GammaMonomialCuts
import QOU.Transcendental.Realisation.MonomialAlgebraicRealisation
import QOU.Transcendental.Bridges.Gamma.GammaRat
import QOU.Transcendental.Bridges.Periods.Pi
import Mathlib.RingTheory.Algebraic.Integral

/-!
# `GammaMonomial`, step 2 of 4: `realiseTuple_piGamma_zero`

Split from `QOU.Transcendental.Bridges.Gamma.GammaMonomial` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 realiseTuple_piGamma_zero
-/


namespace QOU.Transcendental.Bridges.Gamma.GammaMonomial

open QOU.Core.LawvereCut QOU.Core.GammaStep QOU.Core.GammaMonomialCuts
open QOU.Core.MonomialAlgebraicCut QOU.Core.PeriodTranscendenceCuts
open QOU.Transcendental.Realisation.CutRealisation
open QOU.Transcendental.Realisation.ConjectureCutRealisation
open QOU.Transcendental.Realisation.MonomialAlgebraicRealisation
variable {k : ℕ}


theorem realiseTuple_piGamma_zero (a : Fin k → ℚ) (ha : ∀ j, 0 < a j) :
    realiseTuple (piGammaCuts a ha) (piGammaCuts_located a ha) 0 = Real.pi :=
  (Periods.Pi.pi_eq_value).symm


end QOU.Transcendental.Bridges.Gamma.GammaMonomial
