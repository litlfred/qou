import QOU.Transcendental.Zeta.HasseConvergence
import QOU.Transcendental.Zeta.HasseRate
import QOU.Core.CutLimit
import QOU.Transcendental.Zeta.ContinuationBoundary.SummableEulerMajorant
import QOU.Transcendental.Zeta.ContinuationBoundary.Summable
import QOU.Transcendental.Zeta.ContinuationBoundary.Differentiable
import QOU.Transcendental.Zeta.ContinuationBoundary.Continuation
import QOU.Transcendental.Zeta.ContinuationBoundary.ContinuationOfMathlib
import QOU.Transcendental.Zeta.ContinuationBoundary.HasseReConvergesTo

/-!
# Where analysis enters the continuation of `ζ`

Archimedean step: T1 QOU.Transcendental.Zeta.ContinuationBoundary.ContinuationInputs.sondow

`QOU.Transcendental.Zeta.HasseConvergence` continues `(1 − 2^{1−s}) ζ(s)` to every `s ≠ 1`
through the Hasse–Sondow series `Σ_n 2^{−n−1} Δ_n(s)`. This file separates that proof into
its analytic inputs and its algebra.

`ContinuationInputs` packages every analytic fact the argument uses, one field each:

* **(H1) one elementary estimate** (`sondow`): Sondow's bound
  `‖Δ_k (l ↦ (x + l)^{−s})‖ ≤ ∏_{l<k} ‖s + l‖ · x^{−(Re s + k)}` for `x > 0`, `Re s + k ≥ 0`
  (Sondow, Proc. AMS 120 (1994) §3). Filled by the fundamental theorem of calculus
  (`QOU.Transcendental.Zeta.SondowBound`). No Γ-function and no Mellin transform.
* **(H1′) Euler's transform** (`euler`): `Σ_n 2^{−n−1} Δ_n a = Σ_i (−1)^i a_i` for absolutely
  summable `a`. Filled by rearranging an absolutely convergent double series
  (`QOU.Transcendental.Core.EulerTransform`).
* **(H2) holomorphic limits** (`holo_tsum`): a series of holomorphic functions with a
  summable majorant on an open set is holomorphic there. Filled by Weierstrass' theorem
  (`Complex.differentiableOn_tsum_of_summable_norm`).
* **(H3) the identity principle** (`identity`): two holomorphic functions on a connected open
  set that agree near one point agree everywhere on it. Filled by
  `AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq` (with Cauchy: holomorphic ⇒ analytic).
* **(H4) the Dirichlet region** (`dirichlet`): for `Re s > 1` the series sums to
  `(1 − 2^{1−s}) ζ(s)`. Filled by Euler's transform of the alternating Dirichlet series
  (`hasSum_hasse_zeta`). This is where the series is identified with `ζ` at all.
* **(H5) Mathlib's own continuation of `ζ`** (`zeta_holo`): `ζ` is holomorphic off `1`. Used
  *only* to compare with Mathlib's `riemannZeta`. Without it, (H1)–(H4) already define the
  continuation: the Hasse sum is entire and agrees with `(1 − 2^{1−s}) ζ(s)` on `Re s > 1`.

Everything else is algebra: differences compose, `Δ_{j+k} = Δ_j ∘ Δ_k`
(`QOU.Core.NewtonDifference.fwdDiff_add`), so the tail of the Hasse series from `k` on is the
Euler transform of `b_i(s) = Δ_k (l ↦ (i+1+l)^{−s})`, which (H1) makes absolutely summable once
`Re s + k > 1`; the triangle inequality gives the majorant (`norm_term_le`). The values at
`s = −m` are finite sums, with no analysis at all (`hasSum_hasse_neg_nat`).

The three conclusions below each name the fields they use:

* `ContinuationInputs.summable`: convergence for every `s` uses (H1) and (H1′).
* `ContinuationInputs.differentiable`: the sum is entire, using (H1), (H1′) and (H2).
* `ContinuationInputs.continuation`: the identity for every `s ≠ 1`, using (H1)–(H5).

`standardInputs` fills every field (H1 and H1′ from `SondowBound` and `EulerTransform`, the rest
from Mathlib), so `continuation_of_mathlib` recovers
`hasseZetaIdentity`.

**Not covered here.** The functional equation `s ↦ 1 − s` is a separate analytic input
(Poisson summation for `θ`); see `MathlibExt.ZetaTwoCusps` for its algebraic polar part.

Sorry-free, no new axioms.

The other archimedean statements of this file are a chain of modules under
`ContinuationBoundary/`, one each (`qou-lean-rules` §7e).
-/

namespace QOU.Transcendental.Zeta.ContinuationBoundary

open QOU.Transcendental.Zeta.HasseConvergence Filter Set

namespace ContinuationInputs

variable (I : ContinuationInputs)
include I

end ContinuationInputs

open QOU.Core.CutLimit in
/-- The imaginary part of the Hasse value is the located limit of the imaginary parts of its
partial sums. -/
theorem hasse_im_convergesTo (s : ℂ) :
    ConvergesTo (fun N : ℕ => (∑ n ∈ Finset.range N, (1 / 2 : ℂ) ^ (n + 1) * delta n s).im)
      (hasse s).im := by
  obtain ⟨C, hC⟩ := QOU.Transcendental.Zeta.HasseRate.norm_tsum_sub_partial_le s
  refine convergesTo_of_rate (C := C) fun N => ?_
  rw [abs_sub_comm, ← Complex.sub_im]
  exact (Complex.abs_im_le_norm _).trans (hC N)

end QOU.Transcendental.Zeta.ContinuationBoundary
