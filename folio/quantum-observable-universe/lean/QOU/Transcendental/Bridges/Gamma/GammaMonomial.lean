import QOU.Core.GammaMonomialCuts
import QOU.Transcendental.Realisation.MonomialAlgebraicRealisation
import QOU.Transcendental.Bridges.Gamma.GammaRat
import QOU.Transcendental.Bridges.Gamma.GammaRat.GammaAddOneOfCuts
import QOU.Transcendental.Bridges.Periods.Pi
import Mathlib.RingTheory.Algebraic.Integral

/-!
# QOU.Transcendental.Bridges.Gamma.GammaMonomial — the Γ-monomial cut form names `√π^b ∏ Γ(aⱼ)^{mⱼ}`

Bean `qou-tnz2`; owner rulings 2026-12-04 (21:01Z, 21:56Z). A naming bridge of the
Gamma family (governing conjecture Rohrlich–Lang, not used or assumed here). Only
another bridge or the root imports this file.

Human statement (`gammaMonomialAlgebraicCut_iff`): *for positive rationals `aⱼ`,
the cut statement `GammaMonomialAlgebraicCut b a m` holds exactly when the real number
`√π^b · ∏ Γ(aⱼ)^{mⱼ}` is algebraic over `ℚ`.* This is the hypothesis side of
Rohrlich–Lang for positive arguments, read on cuts.

Proof: the real points of the tuple are `π` (`pi_eq_value`) and `Γ(aⱼ)`
(`gamma_eq_value`), all positive; `monomialAlgebraicCut_iff` turns the cut statement
into algebraicity of `π^b ∏ Γ(aⱼ)^{2mⱼ} = (√π^b ∏ Γ(aⱼ)^{mⱼ})²`; and a number is
algebraic iff its square is (`IsAlgebraic.pow`, `IsAlgebraic.of_pow`).

Archimedean step: T2 gammaMonomialAlgebraicCut_iff

No `sorry`, no axiom, no empirical input.

Archimedean step: T3 `realise_gammaCut`. The remaining 3 statement(s) of this file are one per module in the `GammaMonomial/` chain; import `QOU.Transcendental.Bridges.Gamma.GammaMonomial.GammaMonomialAlgebraicCutIff` for all of them.

-/

namespace QOU.Transcendental.Bridges.Gamma.GammaMonomial

open QOU.Core.LawvereCut QOU.Core.GammaStep QOU.Core.GammaMonomialCuts
open QOU.Core.MonomialAlgebraicCut QOU.Core.PeriodTranscendenceCuts
open QOU.Transcendental.Realisation.CutRealisation
open QOU.Transcendental.Realisation.ConjectureCutRealisation
open QOU.Transcendental.Realisation.MonomialAlgebraicRealisation

variable {k : ℕ}

theorem realise_gammaCut (a : ℚ) (ha : 0 < a) :
    realise (gammaCut a ha) (gammaCut_located a ha) = Real.Gamma a := by
  exact (GammaRat.gamma_eq_value a _ _ ha a.den_pos (den_mul_eq_natAbs_num ha)).symm


end QOU.Transcendental.Bridges.Gamma.GammaMonomial
