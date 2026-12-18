# Bond-order and valence-deficit forms: findings (issue 13844)

Prereg 2026-12-12-bond-order-depth-preregistration.md (committed before scoring). Probe computations/probes/diatomic_bond_order_depth_probe.py; output 2026-12-12-bond-order-depth-output.json. Scope (a), Conditional. No new molecule was available, so nothing is held-out; the 15 are all used.

| form | pass (15) | rms over 13 (%) | notes |
|---|---|---|---|
| D0 period (baseline) | 13/15 | 8.63 | N2 +14.0, CO +10.9, Li2 -53.2, Na2 -42.7 |
| F1 contraction 1/(1 + hbar_q (n-1)) | 13/15 | 7.34 | N2 -4.8, CO -7.4; alkali unchanged |
| F2 valence-deficit depth p(1 + d) | 4/15 | 28.4 | Li2 -18.3, Na2 +10.2, but H2 +36.9, N2 +48.6, CO +44.5, I2 +27.2 |

All preregistered predictions held. F1: the corpus constant hbar_q alone (no fit) pulls the triple bonds from +14/+11 to -5/-7 and lowers the rms from 8.63 to 7.34; it cannot touch the alkali dimers because n = 1 for them. F2: the deficit integer moves Na2 into the pass window (+10.2) and Li2 to -18.3 (still outside 15), but it destroys the p-block and the H2 reference (4/15). So no single integer rescue exists: what repairs the alkali breaks the rest.

## Reading
- F1 is a candidate for the bond-order factor c(n) of BondLengthIsPressure with c(n) = 1/(1 + hbar_q (n - 1)); it is in-sample and chosen from a short list of corpus constants after seeing the N2/CO residuals in earlier probes, so treat the improvement as a lead. Held-out n = 2 molecules (O2 and NO are already in-sample; need e.g. C2, S2, CS, SiO) are required.
- The alkali dimers remain unexplained. Their needed depth (4.55 and 5.17) is not given by shell count, bond order, or a closure-deficit integer.
