import QOU.Transcendental.MathlibExt.InjectionStrongLaw.Defs
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.IIndepFunArrayLaw
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.MapEvalArrayLaw
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.MapReindexArrayLaw
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.MapPermArrayLaw
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.LintegralLastExceed
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.MaximalInequality
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.IntegralEvalEdges
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.IntegralMulEqZero
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.IntegralSqLe
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.AeTendstoZeroOfSq
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.BoundedTendsto
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.IntegrableAbsBound
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.IntegrableTruncBound
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.IntegrableTruncError
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.IntegrableEdgeProd
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.TendstoIntegralTruncError
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.AeExistsLevel
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.TendstoCardInjections
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.InjSumTendsto

/-!
# A strong law for sums over injections

Let `(y_s)` be i.i.d. real variables indexed by the unordered pairs of natural numbers and `I` a finite
linear order. For integrable `f e true`, `f e false` with the same mean `m e`, one factor for each edge
`e` of `I`, almost surely `N^{-|I|} ∑_g ∏_e f e (o_g e) (y_{g e}) → ∏_e m e`, the sum over the injections
`g : I → {0, …, N-1}` (`injSum_tendsto`). Only first moments are used: the truncated terms are handled
by second moments, and the tails for all `N` at once by a maximal inequality that follows from
exchangeability (`maximal_inequality`).

-- Ref: [blitvic2012-clt] §3, proof of Theorem 2 (arXiv:1205.4003v1)
-/
