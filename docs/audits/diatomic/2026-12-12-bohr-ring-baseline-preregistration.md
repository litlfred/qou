# H2 bond length and force constant: classical baseline (preregistration, 2026-12-12, issue 13793)

Written before `fsh-guts/retired-probes/diatomic/computations/probes/h2_bohr_ring_baseline_probe.py (retired 2026-12-12, branch cat/cat-harness/fsh-guts)` was run (the numbers were seen once in a scratch float64 run, so the prediction below is stated as an expectation of the order of magnitude only).

## Dimensional frame (units tracked)
CAL-1 m_e and the conventions hbar, c fix mass and the action and speed scales; alpha (derived in the corpus) gives
- length unit a0 = hbar/(m_e c alpha) = lambda_C/alpha,
- energy unit E_h = m_e c^2 alpha^2,
- stiffness unit E_h/a0^2, frequency hbar^-1 E_h sqrt(m_e/mu) per sqrt(kappa).
So for H2: r_e = rho a0, k = kappa E_h/a0^2, B_e = (m_e/mu) E_h/(2 rho^2), omega_e = sqrt(kappa m_e/mu) E_h/hbar, with mu = m_p/2 (proton pin). The whole content of the bond length and force constant is two dimensionless numbers (rho, kappa). Measured: rho = 1.4011, kappa = 0.3692 (NIST, owner-supplied page).

## Baseline model (undergraduate pieces, no QOU input beyond alpha and hbar)
Bohr 1913 ring model: two nuclei at +-z on the axis, two electrons opposite on a midplane ring of radius rho, each with angular momentum hbar. Energy in atomic units E = 1/rho^2 - 4/sqrt(rho^2+z^2) + 1/(2z) + 1/(2 rho). Force constant from the Hessian with rho relaxed. The strand ordering [p1,e2,e1,p2] (the LP-dual ground state) has both electrons between the protons, which is the same geometry qualitatively.

## Predictions
- B1. The model gives r_e, D_e, k, omega_e each off by tens of percent (r_e too small, k too large). It is a zero-fit benchmark that a QOU axiom must beat, not a QOU derivation.
- B2. No QOU-specific substitution (q-deformed quantisation or couplings) is run: no mechanism in the corpus fixes one, and trying several against the same two targets would be selection.
- B3. HD and D2 follow from the same (rho, kappa) by reduced mass only (Born-Oppenheimer); they test the kinematics, not the new numbers. Their data was not supplied, so they stay unscored.
