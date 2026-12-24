# Preregistration: the bulk share 1/2 is not an integral trace value (scope-(b) no-go for the edge-share jump)

Committed before any probe runs. Issue: see the PR. Follows PRs 12425 (class `OneCellEdgeShareRule`), 12515, 12539, 12352 and the ~12 negative routes of PRs 12286 to 12494, none of which is retested here.

## Claim (exact, q-uniform)
Let S be the multiplicative set of polynomials in Z[q] whose leading coefficient is +1 or -1, and let
R = Z[q, q^-1][S^-1], a subring of Q(q). Every quantum integer [n]_q, q - q^-1, 1 + q^2 and every product of these is a unit of R, so
every trace value of an integral Temperley-Lieb / Hecke element taken with the Markov (Ocneanu) weight z_D = q^3/(q^2+1) or
normalised by quantum dimensions lies in R, and so do Jones-Wenzl coefficients (ratios of quantum integers).
**Claim C1:** 1/2 is not in R. Proof plan: 1/2 = f/(q^k s) with f in Z[q], s in S, forces q^k s = 2 f, so every coefficient of
q^k s is even, contradicting the leading coefficient +-1.
**Claim C2 (consequence):** no share rule whose value at two or more cells is, identically in q, an element of R gives the bulk
share 1/2. In particular the jump z_D - 1/2 = (q-1)(2q^2+q+1)/(2(q^2+1)) is not in R. A derivation of the jump must contain a
non-integral rational, i.e. a division by a classical count (number of cells, levels or chiralities), and cannot come from
trace values alone.

## Scope
Scope (b) for the family "bulk share = an element of R, as an identity in q". Not excluded: rules that average over a
classical count (the 12539 level average, the Stokes-walk min(1, 2/t), the clamped sharing 1/t), rules with square roots
(unitary 6j normalisation), and pointwise coincidences at the fixed value q0 (not assumed transcendental here).

## Probe (sympy, exact; no AME input, no measured value)
P1. Membership test for the share candidates of the earlier routes, decided by: write the value as f/g with coprime
f, g in Z[q] and content-free numerator/denominator pair; the value is in R iff g/content has leading coefficient +-1 after
removing the integer content of f and g jointly, i.e. iff the reduced denominator is, up to sign and a power of q, in S and
no prime divides the denominator's content. Candidates: z_D, tau(e) = 1/[2], z_D^2, q^2/(1+q^2), 1/(1+q^2), z_D/[3]*[2],
ptr(sigma) = q^2, the Hilbert-series TL_3 level weights of 12539, (z_D + z_D^2)/2, min(1, 2/t) at t = 3, 1/2.
P2. The jump z_D - 1/2.
Predictions: every candidate built only from trace values and quantum integers is in R; exactly those carrying an explicit
classical average ((z_D + z_D^2)/2, 2/3, 1/2) and the jump are not.

## Stop rule
If any candidate built only from trace values and quantum integers (no explicit classical count) equals 1/2 identically in q,
C1 is false as applied and the audit says so. Otherwise C1 and C2 are recorded as a scope-(b) no-go, with a Lean theorem
(two does not divide a polynomial with leading coefficient +-1 over Z), nothing wired, no number changed.
