# Spectral transform / duality of the Reeb-lattice backscatter: preregistration

Written before scoring. Scope (a), Conditional only, nothing wired, no ACCURACY row, no measured value in any Lean statement.

## Hypothesis (owner, 2026-12-12)
A photon hit on a particle backscatters into the aether through the frame action / Dirac operator. The backscatter has a spectrum; read the length off the spectral data, not a single value. Spectral transform and duality are one structure (dual spectrum of the interaction graph, Tait/Kron).

## What is taken as "the backscatter spectrum" (and why it is more than an analogy, or not)
Taken: the response of the Reeb dilation lattice (amplitude q^x per step, second difference = bulk quantum pressure, proved in BondLengthFromPressure.lean) to a unit hit at site 0. Transform T: f -> F(z) = sum_x f(x) z^x (formal power series, coefficient extraction as inverse; ring-first). The lattice operator has symbol lambda(z) = q z + qi z^-1 - 2 = qi (q z - 1)^2 / z, a double zero at z = qi; its value at z = 1 is the pressure q + qi - 2. Duality: q <-> qi (inverted weights, the K4/Tait inversion of WeightedK4Spectrum.lean) sends z -> 1/z.
This is a definition on the corpus lattice, not a scattering amplitude: it is NOT an S-matrix pole claim. The earlier verdict (collider peaks are S-matrix poles, the peak picture an analogy) stands; this is Conditional until a link from the frame action to this lattice response is a class instance.

## Candidate responses (fixed now)
Shell depth p (mean period), normalised so the unit shell p = 1 has factor 1, replacing the rule factor 1 + c (p - 1):
- A double pole (1 - q z)^-2 with the Reeb weight q^p removed: factor (p + 1)/2, i.e. c = 1/2.
- B dual-symmetric poles q, qi: factor [p+1]_s / [2]_s, [n]_s = (q^n - qi^n)/(q - qi).
- C poles q and 1 (one-sided): factor (q^(p+1) - 1) / (q^2 - 1).
- D Tait-dual average of C and its qi image.
Reference: c = 1/r, r^2 = q + 1 + 1/q (in-sample window c in [0.570, 0.597]).

## Predictions (before running)
P1 A fails: c = 1/2 lies outside the window; expect 4 or fewer of the 10 in-sample molecules within 15%.
P2 B fails for the same reason (effective c about 0.51 to 0.52); at most 6 of 10.
P3 C and D are the live ones; I expect at most 7 of 10, and none to beat 1/r (10 of 10).
P4 No candidate is claimed to derive 1/r. If one passes 10 of 10 and the 3 held-out (HBr, HI, ICl), it is a lead to a spectral derivation, not a result.
P5 Length itself: the transform fixes only the dimensionless |Q| and the shell profile. The unit of length in metres is the Hartree length l_H = hbar c/E_h = lambda_C/alpha^2 = a0/alpha = hbar c/E_h (corrected 2026-12-12: this said the reduced Compton length, which is off by alpha^-2); r_e = |Q| l_H (1 + c (p - 1)) is the already-tested rule rewritten. So the m_e <-> length link is exactly one conjecture: the unit step of the lattice is the Hartree length. The transform cannot test that factor; the 13-molecule pass is its only evidence.

Data: computations/data/nist-webbook-*/constants.json (10 in-sample, HBr/HI/ICl held out). Alkali dimers excluded (known failure, shell count).


## Units erratum (2026-12-12, PR 13879)
The unit written "lambda_C" here, with r_e/lambda_C = rho alpha = 0.0102, is l_E = hbar c/E_h = lambda_C/alpha^2 (r_e/lambda_C = rho/alpha = 192). Numbers and rankings are unchanged; see `UNITS.md`.
