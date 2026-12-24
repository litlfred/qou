# Preregistration: is the G2 twist T(T+1) the missing isospin slope of the beta- step? (2026-12-05)
Written before any fit is evaluated. Diagnostic, scope (a), nothing wired. AME2020 enters only as the comparison target
(inside "need", exactly as in beta_isospin_step_probe.py, whose 1009 per-transition rows are copied to per_row.json).
Literature/corpus first: IsospinCasimirTwist.lean (block scalar q^{2c}, 4T(T+1) = d^2 + 2|d| on the lowest block, step 4d / 0 / 4d-8),
IsospinGroundBlock (G5: lowest block is conditional on TwistGroundState), PR 12085 (two-coupling class, scale g underived),
PR 12133 (Casimir ratios, 0 hits), PR 12144 (asymmetry carries 75 % of variance).

## Definitions
r = need - model - pauli (strong step left after the production model and the Pauli ladder), per transition.
d = N - Z of the parent. Twist step shape s(d) = 4d (d >= 2), 0 (d = 1), 4d - 8 (d <= 0).
Candidates, each with ONE free scale c fitted through the origin (same freedom for all, so none is favoured):
 C0: c * s(d)          (twist as derived: block-only entry, no A dependence)
 C1: c * s(d) / A      (twist shape with a 1/A trace-to-energy map)
 C2: c * (4d - 4) / A  (classical (N-Z)^2/A step; control)
Score: R^2 = 1 - SSE/SST about the mean of r (uncentred fit, so R^2 can be negative). Samples: all 1009; odd-A parents only (pairing removed).

## Predictions
P1. R^2(C0) < R^2(C1) on both samples (an A-independent twist step cannot be the slope).
P2. |R^2(C1) - R^2(C2)| < 0.02 on both samples (the twist cusp at d <= 1 is not resolved by the data).
P3. The fitted scale of C1 and C2 is positive (the missing step has the sign of a symmetry penalty).
## Falsifiers
Any of P1-P3 failing is reported as failing. No scale from a fit is wired or proposed; a scale needs a derivation (G5 plus the trace-to-energy map).

## Outcome of the preregistered fit (no intercept)
P1 FALSE (C0 -0.112 < C1 -0.126 is false: C0 is slightly higher on all 1009; odd-A likewise), P2 held, P3 FALSE (fitted scales negative).
All three R^2 are negative: through the origin none of the shapes explains the remainder, which has a nonzero mean.

## Addendum (post hoc, written after seeing the outcome above; not graded against P1-P3)
Same three shapes with an intercept: r = a + c x, centred R^2. Purpose: separate "the slope is absent" from "the offset swamps a no-intercept fit".
