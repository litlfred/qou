# Diatomic vibration and rotation: preregistration (2026-12-12, issue 13793)

Written before the probe `computations/probes/diatomic_rotor_vibration_probe.py` was run. Scope (a): comparison only. Measured values appear only in the comparison column of the probe, never in a proof or a derived column.

## Question
Which parts of the H2 rotational and vibrational structure does the corpus derive, and how do they compare with measurement?

## What the corpus supplies (literature-first note below)
1. A q-rotor ladder E_j = [j]_q [j+1]_q hbar_q (hydrogen partition function block, information-theory/hydrogen-partition-function.md).
2. z_vib = 1 + O(hbar_q^2): no vibrational level structure is derived for the Borromean/trefoil atom.
3. The Hartree scale E_h, and the proton pin q0 = 1.10997858275...
4. Not supplied: any potential V(r), equilibrium distance r_e, or force constant k. The H2 bond length is qualitative only (molecular-construction/h2-bond-length-interpretation.md), and the H2 binding energy of the LP-dual witness misses D_0 by 81 percent (computations/h2-molecular-binding.witness.json, assertion failed).

So B_e = hbar^2/(2 mu r_e^2) and omega_e = sqrt(k/mu) each need one datum the corpus does not derive (r_e, k). Only dimensionless shape statements are testable without a free datum.

## Predictions (fixed before running)
- P1. Rotational ratios: the q-rotor gives E_2/E_1 = [3]_q and E_3/E_1 = [3]_q[4]_q/([1]_q[2]_q), exactly, with no free datum. At q0 these exceed the classical 3 and 6 by about 1.5 percent and 3.7 percent.
- P2. Measured H2 ratios (rigid rotor plus centrifugal distortion D_e) are below the classical 3 and 6 (E_3/E_1 about 5.95). So the q-rotor deviates from measurement in the wrong direction and the error exceeds 4 percent at J=3. Scope-(a) negative: this reading of the fibre rotor does not describe molecular rotation.
- P3. The q-number ladder reading of vibration, E_n proportional to [n+1/2]_q, has level spacings that increase with n (positive anharmonicity), opposite to the measured decreasing spacings (omega_e x_e > 0). Sign wrong at real q0, consistent with the anti-spring finding of 2026-12-03 (springs restore only at |q| = 1).
- P4. Free data count: B_e needs r_e, omega_e needs k, so no absolute B_e or omega_e is derived. Reported as a gap, not filled. No fit of r_e or k to measurement is made, and no coincidence search is run.

## Decision rule
All of P1 to P3 holding means: negative result, no ACCURACY row asserting agreement; one comparison row recorded as Conditional on the stated reading, disagreeing. Any P failing is reported as such.

## Literature
Born-Oppenheimer scaling (omega proportional to mu^(-1/2), B proportional to mu^(-1)), Dunham expansion, Kratzer and Morse relations, and Huber and Herzberg (1979) constants are standard textbook results. The H2 constants used for comparison (B_e 60.853, D_e 0.0471, omega_e 4401.21, omega_e x_e 121.34 cm^-1, r_e 0.74144 A) were recalled from Huber and Herzberg and not re-fetched in this session (arxiv and NIST hosts not reachable here); verify before citing. No library hit was searched beyond library/INDEX.md (no diatomic-spectroscopy source is held).
