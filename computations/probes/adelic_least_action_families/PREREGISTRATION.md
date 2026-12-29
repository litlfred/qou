# Preregistration: the volume family at the cyclotomic places (issue #21641, bean qou-0fgy)

Written 2026-12-29. Committed before the producer `volume_family_probe.py` first runs.
Owner card 2026-12-29, "Both" (run the next tests, root-of-unity families first).

## Which family, and why only this one

`rem:least-action-families` names two families that might be limits at q → 1 or at roots of unity:
continuous stationarity, and volume maximisation in hyperbolic geometry.

- Stationarity has no finite feasible set of braid words in the corpus. Its only place, q → 1, is Φ₁,
  and there every trace tested so far is a unit (`adelic_least_action/results.md`). So it is not
  testable here, and this probe does not test it.
- Volume maximisation can be made finite, as follows.

## Feasible sets and selection (fixed now)

For each L = 4, 5, 6, 7, 8, the feasible set F_L is all 2^L positive words of length L in σ₁, σ₂
(three strands). Every word in F_L has the same crossing count and the same degree, so the action at
∞ ties on all of F_L and that place selects nothing.

The volume rule selects, from F_L, the words whose closure has the largest hyperbolic volume.

- Volumes come from SnapPy's exterior of the braid closure, computed in high precision
  (`high_precision()`, about 63 digits). Volume is a mathematical invariant; no measured value enters.
- A closure counts as hyperbolic only if SnapPy reports "all tetrahedra positively oriented". The
  others are left out of the argmax.
- Two volumes count as equal if they differ by less than 10⁻⁴⁰.
- If no closure in F_L is hyperbolic, F_L is reported and not scored.

## Actions

a_P(w) = −v_P(tr_M(T_w)), with tr(1) = 1 and z = q³/(q²+1), in exact integers. The places are Φ_n for
n = 1..12. The cone status at each place is decided as in `adelic_least_action/PREREGISTRATION.md`
(non-cancelling, cancelling, or cone undetermined).

## Hypothesis (fixed now)

V1. For every scored L and every cyclotomic place Φ_n, the volume maximisers lie in argmin a_{Φ_n}.

Each (L, n) cell is reported as one of:

- holds / fails, if the place is non-cancelling (a test of the conjecture);
- agrees / disagrees, if the place is cancelling or cone undetermined (numerical only, not a test).

A cell where all of F_L ties at one action is labelled "uninformative". No hypothesis is changed after
the run.
