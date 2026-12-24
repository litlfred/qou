import QOU.Core.MertensEpsForm
import QOU.Transcendental.MathlibExt.SummatoryContinuation.MertensSqrtBoundIff
import QOU.Transcendental.MathlibExt.SummatoryContinuation.RiemannHypothesisIffRight
import QOU.Transcendental.MathlibExt.SummatoryContinuation.RiemannZetaNeZeroIff

/-!
# The Riemann hypothesis in its non-analytic Mertens form

`QOU.Core.MertensEpsForm` states Littlewood's equivalence as the class `LittlewoodMertens`, because
its proof is analytic. This module proves it (`littlewoodMertens`), so every statement under the
class holds without an assumption, `riemannHypothesis_iff_tail` among them. Neither side of the
equivalence is claimed: the Riemann hypothesis is open.

The proof is the case `ζ`, `r = 1/2` of `SummatoryContinuation.LFunction_ne_zero_iff`, which holds
for every Dirichlet character and every `r ≥ 0`. Bean qou-pddf.

## References
- [littlewood1912]
- [titchmarsh1986] §14.25
-/

namespace QOU.Transcendental.Zeta.MertensForm

/-- **Littlewood's theorem.** The Riemann hypothesis holds if and only if the Mertens function
satisfies the square-root bound. -/
instance littlewoodMertens : LittlewoodMertens where
  equiv := by
    rw [SummatoryContinuation.riemannHypothesis_iff_right,
      SummatoryContinuation.riemannZeta_ne_zero_iff (by norm_num),
      SummatoryContinuation.mertensSqrtBound_iff]

end QOU.Transcendental.Zeta.MertensForm
