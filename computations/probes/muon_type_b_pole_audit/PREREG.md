# Preregistration: proving ident:type-b-higgs-pole-split, clause 2 (muon pin counterterm)

Written 2026-12-14 ~17:45Z, before the probes below first ran. Thread "Prove the muon Higgs pole split".
No measured value enters any formal statement; CODATA 2022 appears only in the comparison step of T2.

## What was run before this file (disclosed)

A sympy reconstruction of H_4(q) (T_s^2 = 1 + h T_s, h = q - 1/q, Ocneanu trace, z = q^3/(q^2+1))
reproduced the witness value tr_M(P1)(q0) = -1.8417062838812e-4 and gave closed forms for tr(V^3),
tr(D1), tr(V^3 D1). Seen in that output: tr_M(V^3 D1) = tr_M(V^3) * tr_M(D1), hence
tr_M(P1) = (tr_M V^3 - 1)(tr_M D1 - 1). Also checked: F_Bor = |tr_M V^3| q^-3 [2]_q [3]_q (balanced).

## Provenance fact (from git, not a probe)

The additive target w = +4.4776e-4 m_e (offset 11.99955224) was published 2026-12-07
(docs/audits/2026-12-07-muon-relation-quantum-volume.md, two_pin_offset_target). The Type-B
counterterm delta_k = -(1/3) tr_M(P1) (8G) first appears 2026-12-08 (PR 13260, commit 92b6ded3d5),
with no preregistration. Its three factors (operator P1, 1/3 per quark, scale 8G = Vol(Borromean))
were therefore chosen with the target known.

## T1 (algebra, exact): is the Markov trace of the pole operator disconnected in general?

Claim to test: for every x in the subalgebra <T_0> and every basis element T_w of the parabolic
subalgebra <T_1, T_2> of H_4(q), tr_M(x T_w) = tr_M(x) tr_M(T_w) at canonical z (and at generic z).
Prediction T1: holds at canonical z for all 6 x 2 cases; at generic z it also holds.
(Reason expected: s_0 and <s_1,s_2> generate a parabolic of type A1 x A2 only if they commute; they
do not, so this is a genuine test, and a failure at some w is possible.)
Consequence if T1 holds: no Markov-trace readout of P1 carries a connected Type-B coupling; the
clause-2 counterterm is a product of two one-body excesses, and any derivation of clause 2 must
explain why a disconnected product enters the pin.

## T2 (look-elsewhere null for clause 2)

Family (fixed now, 6 x 8 x 9 = 432 members, sign chosen to have the needed sign, which halves nothing
since a wrong sign is a miss either way; each member counted once):
- X in {tr_M(P1), chi_4(P1)... skipped as 0, chi_31, chi_22, chi_211, chi_211 - chi_31, flagpole n-p}
  (the six nonzero readouts the witness already reports)
- c in {1, 1/2, 1/3, 1/4, 1/6, 1/8, 1/12, 2, 3, 4}  -> use 8 of them: {1, 1/2, 1/3, 1/4, 1/6, 1/12, 2, 3}
- S in {1, 2, 3, 4, 6, 12, Vol(4_1), 8G, F_Bor(q0), 2F_Bor(q0)} -> 9 of them: drop 4.
delta_k = c * S * |X(q0)| at the proton pin q0, scored by the muon pull with the pin re-solved
(two-pin, Vol(4_1)/hbar_q^2 muon relation), CODATA 2022 m_mu sigma.
Prediction T2: at least 3 members other than the published one land within 1 sigma.
If T2 holds, the published match carries little evidential weight on its own.

## Not run

No new counterterm is proposed or scored as a candidate. A hit in T2 is not a result.
Second lead (quantum volume with vanishing first-order term): not probed here; the 2026-12-07
audit already tested Q_S, E_1..E_5 (all first-order-vanishing or higher); see the report.
