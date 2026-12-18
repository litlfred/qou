# Preregistration: the corpus's q-momentum translational inertia (written before running)

Corpus (found by grep after the fact, climax-volume-mass): p_q(beta) = sum [eps_j]_q = exponent sum (an integer);
q-energy translational term hbar_q p_q^2 / (2 [n]_q), hbar_q = 1 - 1/q, so the corpus inertia is m_n = [n]_q / hbar_q.
`kinematic-inertia-dispersion-equivalence` already defines m_kin = d^2E/dv^2 at rest.

Questions and predictions (mpmath, 50 dps, q in {1.01, q0=1.1099785956427390466817, 1.5, 2}):
- Q1 (q -> 1): m_1 = [1]/hbar_q = q/(q-1) diverges as q -> 1, while the chain mass m* = sqrt(g) -> 0. Prediction: opposite limits, m_1 * m* -> finite? m_1*m* = q/(q-1) * (q-1)/sqrt(q) = sqrt(q) -> 1. Expected: m_1 * m*_chain = sqrt(q) exactly.
- Q2 (additivity): is m_{n1+n2} = m_{n1} + m_{n2}? Prediction: NO; the defect D = ([n1+n2]-[n1]-[n2])/hbar_q is nonzero for q != 1; for n1=n2=1, D = q-1 exactly.
- Q3 (series law): the CM/relative split requires M = m1 + m2 (additive total). Prediction: with m_n = [n]/hbar_q the composite mass differs from m1+m2 by D, so the exact two-body split of ReducedMassFromNetwork does not apply with M = m_{n1+n2}.
Falsifier: Q1 product differs from sqrt(q), or D(1,1) differs from q-1, by more than 1e-45 (exact algebra at 50 dps, no differentiation).
No claim is made about L*W = 1/(2 q^2): no derivation is attempted and none is tested here.

## Outcome (run after writing the above; 50 dps, exact algebra, no differentiation)
Q1 held: |m_1 m*_chain - sqrt(q)| <= 7.5e-49 at all four q. Q2 held: |D(1,1) - (q-1)| <= 4.4e-48. Q3 follows from Q2.
D(1,1) at q0 = 0.109978595643; D(2,1) = 0.331134209293; D(2,2) = 0.887032358380. Falsifier not triggered.
Note these are algebraic identities in q-numbers; passing them checks the algebra, not any physics.
