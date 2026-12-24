# Spectral transform / duality of the Reeb-lattice backscatter: findings (issue 13844)

Prereg: 2026-12-12-spectral-transform-preregistration.md (commit before scoring). Probe: computations/probes/diatomic_spectral_transform_probe.py; output 2026-12-12-spectral-transform-output.json. Lean: QOU/FluidDynamics/ReebSpectralTransform.lean. Scope (a), Conditional only, nothing wired, no ACCURACY row, no measured value in Lean.

## What is formal (Lean, ring-first)
Transform T f = sum f(x) X^x with coefficient extraction as inverse. The dilation-lattice second difference has symbol q z^2 - 2z + qi = qi (qz - 1)^2: a double zero at z = qi, value q + qi - 2 (the pressure |Q|) at z = 1. Inverting the weight (q <-> qi, the Tait/Kron inversion of WeightedK4Spectrum.lean) moves the zero to z = q. The unit-hit response is (1 - qX)^-2 with coefficients (p+1) q^p: linear in shell depth once the Reeb weight q^p is stripped. This is why the shell profile is linear (arithmetic) rather than geometric, which matches the earlier step-rule result that every geometric map failed.

## Where m_e enters
The transform fixes only the dimensionless |Q| and the shell profile. The length in metres is the Hartree length l_H = hbar c/E_h = lambda_C/alpha^2 = a0/alpha (= hbar/(m_e c alpha^2)), NOT the Compton length lambda_C = a0 alpha (corrected 2026-12-12 on the owner's ruling, length thread PR 13879). The whole m_e <-> length link is one conjecture, class BackscatterLengthIsCompton (the class name predates the correction; unit step = Hartree length), open, no instance. Its only evidence is the 13-molecule pass of r_e = |Q| l_H (1 + c(p-1)), already known.

## Scores (15% cut; 10 in-sample, 3 held-out HBr HI ICl; alkali dimers excluded)
| profile | in-sample | held-out | rms err % (13) |
|---|---|---|---|
| A double pole, c = 1/2 | 8/10 | 3/3 | 10.39 |
| B dual-symmetric poles q, qi | 8/10 | 3/3 | 9.08 |
| C one-sided poles q and 1 | 10/10 | 3/3 | 8.63 |
| D Tait-dual average of C | 8/10 | 3/3 | 9.61 |
| reference c = 1/r | 10/10 | 3/3 | 8.31 |

## Prereg check
P1 and P2 were WRONG: A and B pass 8/10, not at most 4 or 6; the 15% cut is too coarse to separate them by pass count (F2, Cl2 fail at -16 and -20%). P3 was wrong in the other direction: C passes 10/10 and 3/3, I predicted at most 7. P4 and P5 hold. Discriminating power is low: a linear c passes all 13 only in [0.57, 0.59], and C is effectively in that window at the shells present, so C is an alternative to 1/r with a spectral origin, not independent evidence.

## Honest reading
- The spectral transform gives a derived reason for a linear profile and for the unit |Q| (symbol at z = 1), both previously unexplained; it does not derive the slope. C is the one-sided (pole at 1, no mirror) response: it passes 13/13, B (the dual-symmetric one that duality suggests) does not. So duality symmetrisation hurts; the data prefers the one-sided response. That is a reading, not a derivation; no S-matrix pole claim is made.
- Backscatter peaks are not collider S-matrix poles; here the "spectrum" is the pole structure of a lattice response defined by the corpus, Conditional on a link from the frame action / Dirac operator to that lattice, which does not exist as a class instance yet.
- Contamination: the molecules and the target window were known; C's pass is in-sample for 10 of 13.
- Not tested: kappa (needs the transform of the response, not just its pole order); alkali dimers still fail (shell count, not the transform).

## Addendum: items 1 and 3 (same Lean file, sorry-free, lean-direct exit 0)
Item 1, one-sided boundary condition. Class `ForwardHitResponse`: the hit response R satisfies (1 - X)(1 - qX) R = 1, i.e. the forward propagator (shells accumulate, pole at z = 1, which duality z -> 1/z fixes) times the dilation propagator (pole qi). Proved: the response is unique and equals the cumulative shell sum, so the profile (q^(p+1) - 1)/(q^2 - 1) is a theorem under the class (`one_sided_response`, `forward_response_eq`). That is the C profile, 13/13 in the probe. The class is the open input: why the response is one-sided is the frame-action boundary condition, not derived. The dual-symmetric response (poles q and qi) scored worse.

Item 3, Compton unit. Proved identity `qCompton_numerator`: hbar_q * c_q^-1 = (1 - qi)(q - 1) = q + qi - 2 = |Q|. So the q-frame reduced Compton factor hbar_q/(m c_q) equals |Q|/m: the same (q-1)^2/q already listed as a candidate in the units thread (PR 13841). To pass from this to the ordinary reduced Compton length lambda_C = a0*alpha, and then to the Hartree length l_H = lambda_C/alpha^2 that the bond rule actually uses, further statements are needed (the second is the alpha^-2 conversion of the atomic unit, which R-C does not derive): the physical hbar and c are the unit-frame constants and hbar_q, c_q multiply them. That is ONE choice, not derived; labelled Reading R-C, class `QFrameComptonReading` (no instance). Consistency with PR 13827 (u^2 = q offset in the E0 kinetic inertia, a negative at U-1) was not rechecked here; R-C does not use u. It is the same kind of single choice as U-1, and the two readings are not shown independent.

## R-C against the kinetic-inertia offset u (PR 13827), preregistered
Prereg 2026-12-12-rc-vs-kinetic-inertia-preregistration.md; probe computations/probes/diatomic_rc_u_probe.py. C profile, unit scaled by 1 / u / 1/u (u = sqrt q): 13/13, 9/13 (N2 +20.1, CO +16.9, I2 +17.1, HI +15.5 fail), 11/13 (F2 -15.9, Cl2 -15.8 fail). Predictions held (u-variants fail, scale 1 passes). So R-C without the u offset is the only variant the molecular data accepts, consistent with 13827's negative (u not absorbed). Limit: the failures are 0.5 to 5 points past the cut, so this separates by pass count but is weak; the window is the same narrow one, in-sample for 10 of 13.


## Units erratum (2026-12-12, PR 13879)
The unit written "lambda_C" here, with r_e/lambda_C = rho alpha = 0.0102, is l_E = hbar c/E_h = lambda_C/alpha^2 (r_e/lambda_C = rho/alpha = 192). Numbers and rankings are unchanged; see `UNITS.md`.
