# Erratum: the unit behind the bond-length rule (issue 13867, PR 13868)

Raised by the length thread (PR 13879, docs/audits/length-dimensional/2026-12-12-length-from-epsilon-pressure-vertex-findings.md).

Rule as scored: r_e = a0 (|Q|/alpha)(1 + (pbar-1)/r), a0 = lambda_C/alpha. Hence r_e = (lambda_C/alpha^2) |Q| f, and the length unit the pure number |Q| f multiplies is lambda_C/alpha^2 = hbar c/E_h (the Hartree length, with E_h = m_e c^2 alpha^2), not the Compton length lambda_C. Any prose in these audits that reads "|Q| in units of lambda_C" for the bond rule should read lambda_C/alpha^2. Candidates scored literally in lambda_C (for example L5, 9.58 lambda_C) were computed with lambda_C itself and are correctly labelled; they stay negative.

Conclusion changes: none. All rho = r_e/a0 numbers, the 10/10 in-sample fit and the failures (Li2, Na2) are unchanged, because the scored quantity was rho = r_e/a0 = |Q| f/alpha. The correction sharpens the open point: the factor 1/alpha beyond a0 is the unexplained one (a0 has one alpha; the rule needs alpha^-2 relative to lambda_C), which agrees with the length thread that only one calibrated length per sector exists.
