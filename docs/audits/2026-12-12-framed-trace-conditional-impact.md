# Framed trace as a conditional acceptance: impact on compute (2026-12-12)

Scope (a). Nothing is wired. Read-only analysis of the stated corpus facts; no compute was re-run here.

## Definition
With the Hecke relation sigma^2 = h sigma + 1, h = q - q^-1, the Markov trace obeys
tr(b sigma) = z tr(b) and tr(b sigma^-1) = (z - h) tr(b). For the fibre-dimension family
z_N = q^N/[N]_q one has z_N - h = z_N(q^-1) = q^(-2N) z_N exactly (checked N=2,3 at q0).
The two stabilisation factors differ by q^(2N). Define

    tr^fr(b) = q^(-N e(b)) * tr(b)           (e = exponent sum)

then adding a curl of either sign changes tr^fr only by the strand-count factor, the part the
corpus already treats as "fixed by the strand count" (qbeta_framed_splitting_order_probe.py).
The full Jones normalisation additionally multiplies by [N]^(n-1); that part is a constant per
strand count and is not needed for a comparison at fixed n.

## Impact on compute
* Writhe-0 words (every gamma-gamma word sigma0 sigma1^-1 ...): factor q^0 = 1. **No change.**
* Words with exponent sum e != 0 (single-crossing letters, sigma0^m ladder words, census
  letters of nuc11_interleaved): factor q^(-N e). At q0 = 1.1099786, N=2: e=1 gives 0.8116,
  e=2 gives 0.6588, i.e. a 19% and 34% relative shift in tr. This is the size to expect, not a
  measured shift of any dashboard row; the row-by-row numbers need the compute thread to rerun.
* Antiparticle (N32): mirror word at q^-1 equals the particle word exactly under tr^fr; under the
  raw trace it differs by q^(-2N e).

## Commutative ring R
Yes. tr^fr needs only that q is a unit of R (q^(-N e) with e in Z). It needs no division by
[N]_q if the strand-count factor is left aside. The full Jones normalisation needs [N]_q a unit
(for N=2, q + q^-1 invertible, the hypothesis the register already assumes for N2/N1).
Hecke relation, stabilisation factors z and z - h, and the identity z_N - h = q^(-2N) z_N hold
over Z[q, q^-1, [N]^-1] by direct algebra (the last identity is q^N(q-q^-1)/(q^N-q^-N) times
(1 - q^(-2N)) ... verified numerically only; the ring proof is a Lean task).

## Acceptance plan (not done)
1. Lean class FramedTraceReading (Conditional, no instance), carrying "mass uses tr^fr".
   Required before any Conditional row is wired (owner rule 2026-12-03).
2. Compute thread reruns the writhe-nonzero rows with tr^fr and reports deltas as a Conditional
   column beside the raw column; the raw column stays the default.
3. Owner chooses raw vs framed as the register's convention (a new convention row, like N37/N45).
