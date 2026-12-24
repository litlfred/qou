# Preregistration: required N=1 phase of the Q_beta ladder on the per-state scored base

Beans qou-cds1, qou-pdix, qou-iagg. The 2026-09-14 note (formb adjudication audit 5.1) said no alpha unblocks
the ladder on the ruled base because F_required = Q_codata/Q_base was 1.20 (>1) while F_N2(alpha) =
cos(alpha - u/2)(1 - u^2) <= 1 - u^2. Since then the per-state normalisation (owner card "Per-state, divide by 3",
PR 11828) moved the scored base to 0.948344 MeV, so F_required = 0.7823334/0.948344 should be < 1.
Predictions made before running:
P1: F_required < 1 - u^2 (the cap obstruction is lifted on the per-state base).
P2: the phase the ladder then requires, alpha_req = u/2 - arccos(F_required/(1 - u^2)) (negative branch, as in
    qbeta_ladder_required_phase_probe.py), is of order 0.5-0.7 rad, i.e. more than 10x the largest derived candidate
    (z-1)h/2 for z in {z_D, q, 1} (all below 0.05 rad in magnitude).
P3: no u-power rung can supply the missing factor: the ratio needed per rung |c_k| u^k = |F_required - 1| gives
    |c_2| >= 2000 and |c_3| >= 3e5, against the registry values |c_k| <= 3.
Nothing is fitted or chosen: candidates for alpha are the three fixed formulas above only. Scope (a): about this ladder
with this phase ansatz. Nothing wired. CODATA Q_beta is a comparison only. Arithmetic: mpmath, proton pin.
