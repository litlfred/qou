# Preregistration: the Lamb-shift prefactor from the integer-square ladder, and the n^-3 law on the lines

Date 2026-12-13, owner ask: "need QOU derivation" of the Lamb shift. Written and committed before the Lean file is checked and before the probe runs. Scope (a).

## Prior work
PR 13809 (`docs/audits/2026-12-12-lamb-shift-1s-explained-and-scored.md`, branch claude/lamb-shift-1s) tested four routes:
- contact density by scaling: partial. It gives Z^3 but "not the constant 1/pi".
- skein-loop log: negative.
- Uehling as an R-II loop: negative.
- q-dim log: negative.

Those routes are not repeated here. Literature: the Hellmann-Feynman derivation of <1/r^2> by differentiating in l, and the S-state identity |psi(0)|^2 = (mu/2 pi) <dV/dr> (Schwinger; textbook, e.g. Bethe-Salpeter), are cited from memory.

## Analytic claim (Lean, sorry-free; field algebra only; no empirical value)
Inputs:
- (H1) The QOU ladder, conditional on the Pauli relation of `RydbergContentLadder`: E(n_r, l) = -kappa/n^2 with n = n_r + l + 1, so E depends on (n_r, l) only through n.
- (H2) Hellmann-Feynman in l, as a stated hypothesis: X := <1/r^2> satisfies (2l+1) X/(2 mu) = dE/dl.
- (H3) The S-state cusp identity, as a stated hypothesis: rho := |psi(0)|^2 = (mu/2 pi) Z alpha X at l = 0.
- (H4) kappa = mu (Z alpha)^2/2. This is the Rydberg scale, a unit identification.

Conclusions:
- X = 2 mu^2 (Z alpha)^2 / ((2l+1) n^3).
- rho = mu^3 (Z alpha)^3 / (pi n^3). This includes the 1/pi that PR 13809 found missing.
- Hence the Bethe prefactor (2 alpha/(3 pi m^2)) * 4 pi Z alpha rho = 4 alpha (Z alpha)^4 mu^3/(3 pi m^2 n^3). That is the textbook coefficient of the Lamb logarithm.

The logarithm and its constant (ln k0, 10/9, 4/15) are NOT derived. The claim is that QOU's integer square fixes everything in the Lamb shift except the log bracket, given (H2) and (H3).

## Measured test (probe, NIST levels only, no constants)
Define L_n := E(nS1/2) - E(nP1/2). This pair is exactly degenerate in Dirac theory, so L_n is the pure Lamb splitting.
- N1: for every n with sigma(L_n)/L_n < 1% (H I), n^3 L_n is within 5% of the mean of those values.
- N2: the uncertainty-weighted least-squares slope of ln L_n against ln n over all n = 2..12 lies in [-3.1, -2.9]. The exponents -2 and -4 are excluded at more than 3 sigma.
- N3: the same as N1 for D I.

Caveat stated in advance: many NIST level values are QED theory, so N1 to N3 partly test theory against theory. Disclosure: while drafting, I computed the n = 2 D/H Lamb ratio, 1.00135 against the reduced-mass cube 1.00082; the gap is the deuteron size. It is not used as a test.

## Fail rule
Each item is reported as held or failed, as written. Errata are appended.
