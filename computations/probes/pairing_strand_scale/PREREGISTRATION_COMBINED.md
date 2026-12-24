# Preregistration 11: combined test, corpus pair bonus P plus the Omega/A seniority gap (qou-r6r0; coordinator 2026-12-12 01:25Z)

Committed before running. Conditional only; nothing wired; the two routes stay recorded separately in the audit.
Inputs (no staggering fitting): P = -U1 ln mu_plus = 1.2785 MeV (computations/pauli_ladder_conditional.py, Reading, conj:t1-interface-pairing, recomputed at q0);
T1 band values from pairing-scale.witness.json (eps*Omega_F/(2A), eps = 0.4489 MeV); dim_q(27) = 29.4297 (rep.witness.json).
Target: Delta3 band medians 1.0511 / 0.94303 / 0.72129 MeV (A 17-56, 57-150, 151-400), the same filter as probes 1-6.
Disclosure: the other thread's 0.64 = P/2 uses its own normalisation (AME 1.51/1.15/0.85); the filter conversion is not verified, so both are scored.
Trials (exactly 3):
 C1: P/2 + dim_q(27)*T1      (P enters as the per-pair half-bonus)
 C2: P   + dim_q(27)*T1      (Delta3 of one lost pair equals P)
 C3: P/2 alone               (the other thread's route, as control, same filter)
Pass = ratio model/target in [0.8, 1.25] in all three bands AND log-slope over the band medians (A = 38, 107, 191) in [-0.40, -0.15].
Predictions: the two terms both describe closing a like pair, so adding them double counts; C1 and C2 overshoot (C2 ratio about 2); C3 undershoots and is flat
(slope 0) so fails the slope. Expected: none passes. Failure is scope-(a). Conditional status would need the Lean class PairClosure27 plus a Lean class for P and an owner call.
