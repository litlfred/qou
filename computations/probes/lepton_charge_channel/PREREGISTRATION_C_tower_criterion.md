# Pre-registration C: a tower-stable charge criterion for the electron vertex

Written 2026-12-13 before `lepton_charge_channel_tower_probe.py` was written or run.
Follows FINDINGS (2026-12-03): the centre of H_n(q) gives a split that moves with n
(electron vertex a_V(1) = 0 at n=3, +3/5 and -3/5 at n=4). No measured value is used.

## Criterion C2 (fixed now)
The electron word e lives in H_3 = <s0,s1>. Define the charge part of a photon channel X in
H_n by the Markov conditional expectation E: H_n -> H_3 (tr_n(X h) = tr_3(E(X) h), h in H_3),
then the centre projection of H_3: Z(E X) = sum_mu [tr_n(X p_mu)/tr_3(p_mu)] p_mu, p_mu the
central idempotents of H_3 (diagonal in the seminormal tableau basis, shape of entries 1..3).
F1 = tr_3(e Z(E X)) , F2 = tr_n(eX) - F1 , a = F2/F1. Convention-D trace, exact in Q(q).

## Predictions
P1. For photon on (0,1) F2 = 0 at n = 3, 4, 5 (X in H_3, so E X = X).
P2. For photon on (1,2) at n = 4 and 5, F1, F2 are identical (Markov: tr_5 = tr_4 on H_4).
P3. Under C2 the (1,2) vertex at n=4 has F2 != 0 (X leaves H_3), recorded with a(q=1).
P4. n = 3 reproduces the centre-of-H_3 table of FINDINGS.
Scope: one word, n <= 5; a stable value is a property of the criterion, not a derivation of g.
