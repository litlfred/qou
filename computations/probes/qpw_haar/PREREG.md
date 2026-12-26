# Preregistration: quantum Peter-Weyl Haar values beyond SU(2) (beans qou-gq26, qou-kdh5, qou-9obv)

Written before first run, 2026-12-12. Scope (a), Conditional; nothing wired. Exact rational arithmetic only (Fraction, truncated series in hbar, q = e^hbar). No float64.

Question. Audit 13853 s16 states the O_q(SU(2)) Haar weights 1/[2j+1] have only even hbar jets. Does the same hold for O_q(SU(3)), where the Haar state on the lambda block is K_lambda / dim_q(lambda), K_lambda = diag q^{2(mu_1 - mu_3)} over GT weights mu?

Predictions (falsifiable).
P1. sum over weights of q^{2(mu1-mu3)} equals the q-Weyl dimension [a+1][b+1][a+b+2]/[2] as jet series, all (a,b) with a+b <= 6, jets 0..8.
P2. dim_q(lambda) is bar-even: all odd jets are exactly 0.
P3. 1/dim_q(lambda) is therefore bar-even; jet 0 is 1/dim, jet 2 is fixed by (a,b) with no free datum.
P4. Individual diagonal Haar weights q^{2(mu1-mu3)}/dim_q have NONZERO odd jets whenever mu1-mu3 != 0 (the Woronowicz modular twist); only the trace over the block is bar-even.
P5. SU(2) control: [2j+1] jets match qint_two_jet ([2]=2+h^2) and qint_three_jet ([3]=3+4h^2).
Falsified if any of P1-P5 fails. Not tested: Haar invariance order by order, measurability, volume constraint (still open rows).
