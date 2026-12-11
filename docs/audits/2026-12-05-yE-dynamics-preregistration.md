# Energy dependence Y(E) and U-1: preregistration (2026-12-05)

Written and committed before the probe `computations/qbeta/ye_dynamics_scale_probe.py` was run.
Context: PR #11850 §7a-7d (PdD screening) and PR #11861 (D+D branching) both stop at the same gaps:
(G1) no frequency-bearing object except the gyrator two-port, whose C, L have no physical value;
(G2) the energy scale U-1 (W_e = q(q-1)) is only a named Reading.

## Question
Does the corpus's discrete dynamics (transfer-matrix step, thermal/Reeb step, gyrator, Reeb-Hodge Maxwell limit)
yield a parameter-free Y(E), including its absolute energy scale?

## Split of the question (stated before computing)
(A) SHAPE: Y as a function of E/E_unit, where E_unit is whatever the time step tau turns into energy.
(B) SCALE: the value of E_unit in MeV. By Buckingham, one dimensionful input (CAL-1) fixes one unit, so (B) is U-1 again.

## Predictions
- P1. Every dynamical object in the list has a pole/response structure that is invariant under tau -> lambda*tau
  when energies are quoted in units of 1/tau. So (A) can be parameter-free and (B) cannot be supplied by dynamics.
- P2. The shell transfer matrix (eigenvalues q, -1/q, from `shell-eigenvalue-properties`) gives NO real-frequency
  resonance; it gives an evanescent pole at omega*tau = -i ln q and a damped Nyquist mode at omega*tau = pi + i ln q,
  so Gamma/E = ln q / pi, a pure number at the pinned q0.
- P3. None of the dimensionless dynamical numbers {ln q, ln q/pi, gamma(q), c_q, ...} equals e_E = q(q-1) to 1 %,
  so no dynamical reading selects U-1 (scope-(a) negative, for the listed candidates only).
- P4. The resolvent of the one-step channel at z = 1/q, sum_{k>=2} z^k, equals 1/(q(q-1)): this is the known T2 Reading
  (PR #11269), not a new derivation.

## Rules
- q0 = proton pin 1.1099785827513808 (mpmath, 50 dps). No measured resonance energy, width or branching ratio is read.
- Not compared to 20.21 MeV or any datum. Doing so after choosing among tau-identifications would be selection.
- Any outcome is labelled Reading or scope-(a) negative; nothing enters production rows or the scorecard.
- Rejection: if P1 fails (a law with a built-in absolute scale), that law is reported with its source for owner review.
