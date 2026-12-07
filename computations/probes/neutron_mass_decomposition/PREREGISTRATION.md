# Preregistration: where does the neutron-mass offset (+0.166 MeV) come from? (2026-12-06)

Written and committed BEFORE the probe is run. Scope (a), diagnostic. Nothing wired, nothing Derived, no Lean class
(no conjecture is being proposed; a class would only restate a numerical gap).

Literature and corpus read first: `2026-12-06-binding-to-mass-propagation.md` (PR 12414: m_pred = Z m_p + N m_n - B, d_n = +0.166 MeV),
`2026-12-05-qbeta-excess-e0-form-cannot-carry.md`, `2026-12-06-qbeta-sqrt5-premise-test.md`, `2026-12-05-yE-dynamics-and-U1.md`,
`2026-12-05-time-step-average-and-the-half.md`, `2026-12-03-closed-loop-self-energy` (PR 10978), `2026-12-03-bound-neutron-qbeta-error-budget.md`,
`q-step` block (forward D+ = q-1, backward D- = 1-1/q, two-sided h). Not new: the offset is the Q_beta excess (+21.2 %).

Interpretation of the owner's words (disclosed): "balance time vs forward-step time" = the choice of q-step in the scale E0 (D+ forward, D- backward / Planck tick,
h two-sided, harmonic and geometric balances). "internal Carl energy / self-energy" = electromagnetic (Coulomb) self-energy and the closed-loop
(quark/neutrino) self-energy; "Carl" is read as "Coulomb" (may be "colour"; colour self-energy is covered by the same size comparison).
"capacitance and impedance" = the gyrator / RLC reading (`suq2-kirchhoff-gyrator-right-hand-rule`: gamma = (1+1/q)/2, L_eff = gamma^2 C, Z = gamma).

Target: Q_target = m_n - m_p - m_e from the CODATA table in qou_substrate (a comparison number only; it enters no formula).
F_req = Q_target / Q_scored. All arithmetic mpmath, 40 digits, q0 = proton pin.

## Predictions and bars (fixed now)
- P0 all of d_n sits in Q: |(m_n,pred - m_n,exp) - (Q_scored - Q_target)| < 1e-5 MeV (m_p is a round trip at the pin).
- P1 log decomposition: ln(Q/m_e) = ln|eps| + ln(per-state) + ln(order-zero E0/m_e) + ln(tower) + ln(1/u); the five terms sum to ln(Q/m_e) within 1e-30.
- P2 (a, step choice): grid = 4 E0 forms (order-zero, tower-summed, class-unit, canonical) x 5 steps s in {D+, D-, h, harmonic D+D-/h, geometric sqrt(D+D-)},
  E0(s) = E0 * D+/s. Hit = resulting Q within 1 % of Q_target. Expect: no hit. Null rate: same grid at 20000 random q in [1.02, 1.5], mean hits per q.
- P3 (b, self-energy): required shift dQ = Q_target - Q_scored. Corpus candidates: raw charge insertion all-pairs (-0.0565 MeV), adjacent (-0.0375),
  the n-p EM cells recorded in PRs 11052/11085 (these use the MEASURED split, flagged EMPIRICAL, listed as comparison only).
  Hit = |Q_scored + dQ_cand - Q_target| < 1 % Q_target. Expect: no derived candidate hits. Closed-loop self-energy is reported as UNQUANTIFIED (needs a core, PR 10978).
- P4 (c, network): multipliers gamma^k (k = -4..4), L_eff/C = gamma^2 ... , ln q/pi, tanh(ln q/2), tanh(ln q), 1/[2]_q-type; hit window 1 % of F_req;
  null rate as in P2. Expect: any hit is within the null rate.
- P5 pin test: q* solving Q(q) = Q_target with m_e fixed; m_p at q* from the identity 2(m_mu F_Bor - 6 m_e). If |m_p(q*) - m_p(q0)| > 1 ppm the pin cannot absorb it.
Chance discipline: a grid hit is reported with its null rate; a hit at or below the null rate is a coincidence, not a derivation.
