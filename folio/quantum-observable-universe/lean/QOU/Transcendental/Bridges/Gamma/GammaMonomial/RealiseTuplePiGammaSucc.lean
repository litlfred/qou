import QOU.Transcendental.Bridges.Gamma.GammaMonomial.RealiseTuplePiGammaZero
import QOU.Core.GammaMonomialCuts
import QOU.Transcendental.Realisation.MonomialAlgebraicRealisation
import QOU.Transcendental.Bridges.Gamma.GammaRat
import QOU.Transcendental.Bridges.Periods.Pi
import Mathlib.RingTheory.Algebraic.Integral

/-!
# `GammaMonomial`, step 3 of 4: `realiseTuple_piGamma_succ`

Split from `QOU.Transcendental.Bridges.Gamma.GammaMonomial` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 realiseTuple_piGamma_succ
-/


namespace QOU.Transcendental.Bridges.Gamma.GammaMonomial

open QOU.Core.LawvereCut QOU.Core.GammaStep QOU.Core.GammaMonomialCuts
open QOU.Core.MonomialAlgebraicCut QOU.Core.PeriodTranscendenceCuts
open QOU.Transcendental.Realisation.CutRealisation
open QOU.Transcendental.Realisation.ConjectureCutRealisation
open QOU.Transcendental.Realisation.MonomialAlgebraicRealisation
variable {k : ℕ}


theorem realiseTuple_piGamma_succ (a : Fin k → ℚ) (ha : ∀ j, 0 < a j) (j : Fin k) :
    realiseTuple (piGammaCuts a ha) (piGammaCuts_located a ha) j.succ = Real.Gamma (a j) :=
  realise_gammaCut (a j) (ha j)


end QOU.Transcendental.Bridges.Gamma.GammaMonomial
