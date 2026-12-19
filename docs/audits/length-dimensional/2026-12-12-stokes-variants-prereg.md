# Preregistration: signed/framed holonomy and Steinberg-wall ordering variants of the Stokes area test

Written before the run. Scope (a); nothing wired; Conditional. Follows
2026-12-12-stokes-area-bound-state-prereg.md (unsigned step q: no root).
Common: q proton pin, a, b as before, bound condition A (W(A+1)-W(A)) + N W(A) = 0, N = 6, 9, 12, A integer 0..200.

V1 signed: each facet is one gamma-gamma vertex sigma sigma^-1, so the signed step alternates q, q^-1.
   W1(A) = trace with exponent e(A) = A mod 2: W1(A) = a q^e + b (-1/q)^e. (Owner ruling 2026-12-03 keeps
   signed holonomy for characters and unsigned for lengths, so this is a comparison arm, not the canonical reading.)
   Prediction P1: W1 is bounded, so F(A) = A (W1(A+1)-W1(A)) + N W1(A) changes sign (a root exists) at
   A* ~ N/(1 - W1(1)) on even A. This root is a parity artifact of the alternation, not evidence; it is
   reported but cannot be scored (no length target for A*).
V2 framed: framing twist per facet = full-twist eigenvalue q^(2 c(lambda)) of the two-row block; for the
   symmetric channel c = 0 per generator pair. Reduced to W2(A) = a q^(2A) + b (-1/q)^A q^(... ) as below:
   we use the Steinberg wall ordering instead (V3); V2 is identical to the full-twist test already run
   (no root, PR 13879), so it is cited, not rerun.
V3 Steinberg wall: E12(x)E23(y) = E23(y)E13(xy)E12(x) adds a cross term xy per ordered pair of
   steps; with unit steps and unsigned weight q per step the pair factor is q, so
   W3(A) = a q^(A + C(A,2)) + b (-1)^A q^(-A + C(A,2)).
   Prediction P3: both channels carry the same positive q^C(A,2) factor; the antisymmetric one is smaller
   by q^(-2A) at each A, so F > 0 and no root.
Selection hazard: V1 is a one-parameter family of alternations chosen after the V0 negative; a root there
carries no weight.

## Result
V1 signed: sign changes first at A = 15, 23, 31 for N = 6, 9, 12 (then on every step: F oscillates with parity).
Confirms P1: A* = N/(1 - W1(1)) = N/0.3873 = 15.5, 23.2, 31.0, linear in N with slope 1/(1 - W1(1)).
This is a parity artifact of the alternating exponent, not a bound state, and it supplies no length (no target,
and an area unit is still free). V2 (framed) is the full-twist test of PR 13879: no root, cited.
V3 Steinberg wall: F > 0 for A in 0..200 (minima 4.32, 6.15, 7.99); no root. Confirms P3.
So neither variant yields a usable root: scope (a) negative; the missing input is not in these Stokes orderings
as defined here.
