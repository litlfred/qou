/-
# L4-1 sharp constant, step 3 (bean qou-shrp)

Applies the first Euler–Maclaurin correction (`EulerMaclaurinFirst.lean`) to
the smooth part `φ(x) = log(2 sin x / x)` of the log-sine cell defect.  The
E–M bracket needs `φ′` **antitone**, which is what this file establishes:

    φ′(x) = cot x − 1/x,      φ″(x) = 1/x² − 1/sin²x  <  0  on (0, π),

the inequality being just `sin x < x`.  Antitonicity then comes from the
standard derivative test on any `[a, b] ⊆ (0, π)`.

**Route note (honest scoping).**  The bean's step-3 plan routed through
`phiSinc x = log 2 + log (sinc x)` so that `φ` would be differentiable at the
closed endpoint `0`.  That turns out to be unnecessary *for this assembly*:
the `i = 0` cell never needs a derivative — it is already squeezed between
`h·(φ(h) − log 2)` and `0` by `LogSineSmoothPart.smooth_defect_squeeze`, and
that bracket collapses as `h → 0`.  So the E–M machinery is applied only to
the interior cells `[h, nh]`, where `φ` is honestly smooth and no removable
singularity is crossed.

The `sinc` differentiability infra of step 1 therefore stands on its own
merits as upstreamable Mathlib material rather than as a dependency of this
file — recorded so nobody infers a false chain of necessity.

Archimedean step: T2 phi_smooth_defect_sharp (the sharp smooth-defect constant).
-/

/-
**RETRACTION (2026-08-19) — `phi_smooth_defect_sharp` is SUBSUMED.**

`QOU.Knot.FigureEightVolume.abs_sum_logSinc_sub_euler_maclaurin`
(`LogSincNearZero.lean`, on main since 2026-08-10) already gives this, one full
order stronger, for the same function: `logSinc x = log(sin x) - log x` and
`phi x = log 2 + logSinc x`, so `phiDeriv = logSinc'` **identically**.
`hasDerivAt_phi'`, `hasDerivAt_phiDeriv` and `phiDeriv_antitoneOn` below
duplicate `hasDerivAt_logSinc`, `hasDerivAt_logSinc_deriv` and
`antitoneOn_logSinc_deriv`.

Normalised to the same quantity (`g = logSinc`, `a = h`, `b = nh`), this file
only BOUNDS the `O(h)` term by `(h/2)(g'(a) - g'(b))`, while the corpus result
IDENTIFIES it as `(h/12)(g'(b) - g'(a))` with an `O(h^2)` remainder.  The bound
here is exactly 6x loose -- and `computations/logsine_sharp_constant_check.py`
measured that 6 (6.0008, 5.9988, 6.0007, 6.0010 across N = 200..1600) while its
commit message called it "headroom".

**Assemble L4-1's smooth half from `abs_sum_logSinc_sub_euler_maclaurin`, not
from this file.**  Kept, not deleted: the proofs are correct and the two-sided
bracket form may still be wanted under the weaker hypotheses of
`EulerMaclaurinFirst.lean`.  Full account:
`docs/audits/2026-08-19-qou-shrp-duplicated-corpus-euler-maclaurin.md`.
-/

import QOU.Transcendental.BraidKnotOctonion.LogSineSharpConstant.PhiSmoothDefectSharp
import QOU.Transcendental.BraidKnotOctonion.EulerMaclaurinFirst
import QOU.Transcendental.BraidKnotOctonion.EulerMaclaurinFirst.CellDefectSubMidpointLe
import QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart
import QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart.SmoothDefectSqueeze
import QOU.Core.KashaevLevelProduct

/-!

This file is split into a chain under `LogSineSharpConstant/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; it is the chain end.
Names and namespaces are unchanged.

-/
  all_goals try (funext t; simp only [Pi.sub_apply, Pi.div_apply]; first | rfl | ring1)
