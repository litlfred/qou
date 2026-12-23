/-
# The complex Euler reflection identity on the full doubly-slit plane

    Li₂ z + Li₂ (1 − z) = π²/6 − log z · log (1 − z)
        for every  z ∈ ℂ ∖ ((−∞, 0] ∪ [1, ∞))

with `Li₂ = cLiTwoExt` (the integral continuation, analytic on `ℂ ∖ [1,∞)` by
`QOU.MathlibExt.analyticOnNhd_cLiTwoExt`) and `log` Mathlib's principal branch.

`QOU.Archimedean.cLiTwo_reflection` proves the identity only on `ball(½, ½)`,
where all four terms are given by series. This file continues it to the largest
domain on which the principal-branch statement is meaningful: `z` and `1 − z`
must both avoid `[1,∞)` (the `Li₂` cut) and both avoid `(−∞,0]` (the `log` cut);
the two pairs of conditions coincide, giving

    reflDomain = {z | z.im ≠ 0 ∨ (0 < z.re ∧ z.re < 1)}
              = slitPlane ∩ (1 − ·)⁻¹' slitPlane.

Proof: identity theorem. Both sides are analytic on `reflDomain`, which is open
and star-convex about `½` (hence preconnected), and they agree on the
neighbourhood `ball(½,½)` of `½`.

Sorry-free, no axioms beyond the standard three. Beans `qou-ph1k`, `qou-gkco`.

-- Ref: [leitner2026] beans qou-ph1k, qou-gkco, qou-clx8

Archimedean step: T1 `cLiTwoExt_reflection` (T1: analyticity in a continuous variable; the rest of the file is meant to be restated on cuts). Polylog family, bean `qou-tnz8`.

The domain `reflDomain` and its membership and star-convexity lemmas are algebraic and live in `QOU.Core.ComplexDilogDomains`. The 4 archimedean statements of this file are one per module in the `ComplexDilogReflectionExt/` chain; import `QOU.Transcendental.MassTheory.ComplexDilogReflectionExt.CLiTwoExtReflection` for all of them.

-/
import QOU.Transcendental.QCalculus.ComplexDilogBridge
import QOU.Transcendental.QCalculus.ComplexDilogarithmUnique
import QOU.Transcendental.QCalculus.ComplexDilogarithmUnique.EqOnOfAnalyticOnNhdOfEventuallyEq
import QOU.Transcendental.QCalculus.ComplexRogersDilog.BranchIm
import QOU.Core.ComplexDilogDomains

namespace QOU.Archimedean
open _root_.ConstantOffOnePoint _root_.DilogReflection


open Complex QOU.MathlibExt Set


/-! `reflDomain`, its membership lemmas and its star-convexity about `½` are in
`QOU.Core.ComplexDilogDomains`; the analytic steps are the `ComplexDilogReflectionExt/` chain. -/

end QOU.Archimedean
