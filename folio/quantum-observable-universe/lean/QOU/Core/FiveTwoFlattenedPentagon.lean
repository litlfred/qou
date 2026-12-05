/-
# The **flattened** pentagon: no branch hypotheses at all

Bean `qou-xblo`. `FiveTwoComplexPentagon` proved the five-term identity for
`cRogersL` when one variable is real, and measured it *failing* when both are
complex. This module removes the failure by removing the assumption that caused
it.

## The move

The five-term identity needs `log a₃ = log(1−x) − log(1−xy)` and four companions.
Those are branch conditions and they do fail. But nothing forces us to use
`log a₃` at all: carry the **expansion** `Λ₃ = log(1−x) − log(1−xy)` as the
logarithm, and the defect `δ = log a − Λ` simply never appears as a hypothesis.
The flattened term is

    flatRogers z Λ Λ' = Li₂(z) + ½·Λ·Λ' + (log(1−z) − Λ')·log z

and its derivative is `rogersDeriv z Λ Λ' · z′` **exactly** — the `log z` factor's
contribution cancels against the `Λ'` one. So §7h applies verbatim and the
flattened pentagon sum has vanishing derivative under `PentagonRegular` alone.

The point is that each `Λ` differentiates correctly *as a rational function*:

    Λ₃′ = −1/(1−x) + y/(1−xy) = (y−1)/((1−x)(1−xy)) = a₃′/a₃

with no branch choice made anywhere. That identity, and its four companions, is
what this module trades the branch conditions for.

## Where it lands

`flatRogers z Λ Λ' = cRogersL z + ½δ′·log z − ½δ·log(1−z) + ½δδ′` with
`δ = log z − Λ`, `δ′ = log(1−z) − Λ′`. Writing `δ = 2πi·p`, `δ′ = 2πi·q` this is
Neumann's `R(z; p, q)` up to his normalisation — so the theorem below is the
pentagon in `ℬ̂(ℂ)`, which is what bean `qou-xblo` said the lane needed.

Measured at 40 dps in
`computations/probes/qbeta_5two_route56_flattened_pentagon_probe.py`: at all four
two-variable points where the unflattened identity misses `π²/2` — by as much as
`(−0.447 + 0.354i)·π²` — the flattened sum is exactly `π²/2`, and every `(p,q)`
comes out an integer in `{0, ±1}`.

## ⚠ What is still owed

Lean gets constancy on a connected regular region and the value `π²/2` on any
region reaching the real square. It does **not** get a region joining the real
square to `(y₁, ȳ₁)`, so the 5₂ volume is still out of reach here. The probe's
two-variable points are evidence that the identity holds there, not a proof that
a region exists.

**The 5₂ sum rule is PROVED**: `FiveTwoComplexPentagon.fiveTwo_saddle_sum_rule`
and `fiveTwoSaddleSumRule_holds`, sorry-free, standard axioms.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, Prop 2.5 and §2 (`R(z;p,q)`, `ker ν`)
-/
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.NumberTheory.ZetaValues
import MathlibExt.FiveTwoFiveTermArguments
import MathlibExt.FiveTwoRogersExtend

/-!
# FiveTwoFlattenedPentagon

**Algebraic part, moved out of `QOU.Transcendental.Nuclear.FiveTwoFlattenedPentagon`** (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and namespace.
-/
namespace QOU.QBeta.FiveTwoFlattenedPentagon

/-! ### The five flattened terms of the pentagon -/

/-! ### Constancy, and the value -/

/-! ### Why `(y₁, ȳ₁)` is out of reach: it is ON the cut

The region hypothesis is not a technicality to be discharged later, and it is not
that the 5₂ conjugate pair lies in some awkward corner. It lies **on the boundary
of the domain**, exactly:

    y₃·(1 − y₁y₂) = y₃ − 1        [from `y₁y₂y₃ = 1`, one line]

so `1 − y₁ȳ₁ = (y₃−1)/y₃`, and `y₃ = 0.4301597… ∈ (0,1)` makes that a **negative
real** — numerically `−1.3247179…`, the negated plastic number, which is Route
55's map showing up again. A negative real is not in `slitPlane`, so
`PentagonRegular` fails at that configuration: `log(1 − xy)` sits on its branch
cut.

That is the whole obstruction, and it is sharper than "no region was found":

* the straight segment from any real `a ∈ (0,1)` to `y₁`, with `ȳ₁` fixed, is
  regular at **every** interior point — only the endpoint fails, and only in the
  one argument `1 − wy`;
* the approach is from the **upper** half-plane (`Im(1 − wȳ₁) = a(1−t)·Im y₁ > 0`),
  which is the side on which the principal `Complex.log` is continuous.

So what is missing is a **boundary-continuity** argument, not a region. Measured
in `computations/probes/qbeta_5two_route57_on_the_cut_probe.py`.

**The 5₂ sum rule is PROVED**: `FiveTwoComplexPentagon.fiveTwo_saddle_sum_rule`
and `fiveTwoSaddleSumRule_holds`, sorry-free, standard axioms. -/

section OnTheCut

/-- `c·(1 − ab) = c − 1` whenever `abc = 1` — one line, and it is the whole
obstruction. -/
theorem one_sub_mul_of_prod_eq_one {a b c : ℂ} (hprod : a * b * c = 1) :
    c * (1 - a * b) = c - 1 := by linear_combination -hprod

/-- A negative real is off the slit plane. -/
theorem not_mem_slitPlane_ofReal_neg {t : ℝ} (h : t < 0) :
    ((t : ℝ) : ℂ) ∉ Complex.slitPlane := by
  simp [Complex.ofReal_mem_slitPlane, h.not_gt]

end OnTheCut

end QOU.QBeta.FiveTwoFlattenedPentagon
