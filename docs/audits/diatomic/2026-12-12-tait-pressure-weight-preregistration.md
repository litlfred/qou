# Preregistration: Tait-network edges weighted by the Reeb pressure, strand-weighted average (issue #13867)

Stacked on PR 13851; uses the network of PR 13817 (`computations/probes/sm36_tait_pair_conductance/probe.py`, ruled 3A-strand word, letter-to-edge rule of that preregistration, terminals and bond average unchanged). Scope (a), nothing wired. Owner 2026-12-12: vertices carry operators, only some non-trivial, so average over strands with weights.

Arms (edge-weight multiplier by generator g; interface letters are g mod 3 = 2, intra-nucleon otherwise).
- E0: all multipliers 1 (reproduces the PR 13817 bond-average result; check).
- E1: interface letters multiplied by P = q + 1/q - 2, intra letters 1.
- E2: intra letters multiplied by P, interface 1.
- E3 (strand weighted average): multiplier w_g = 1/(1 + tanh(ln q))^k on interface letters, intra 1, k = 1 and 2 (the weak-vertex normalisation of the corpus), reported separately.
Modes: U (crossing count) and S (Goeritz signed), bond average over all A-1 bonds. A in {8, 12, 17, 24, 40, 56}.

Predictions, fixed now.
- P1. E0 reproduces the recorded bond-average values of PR 13817 to 1e-10 (consistency).
- P2. In every arm, G rises or saturates in A and G*A is NOT flat: max/min of G*A over A = 8..56 exceeds 2.0. Reason: the terminals are local to one bond, so a multiplier that does not depend on A rescales or reweights G near the terminals and leaves the A-scaling of G (saturation) intact; G ~ 1/A would need a global series path, which none of these multipliers create.
- P3. E1 and E2 change G by factors set by P (order 1e-2) in the regions they touch, not by a common factor.
Not tested: the jet/GS filtration weights of the audit, the relabelling average, cables. Free choices: arm list, k, threshold 2.0. Empirical input: none (the pairing target is not an input).
