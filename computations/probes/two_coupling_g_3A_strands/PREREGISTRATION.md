# Preregistration: redo of the g / pair-Schur tests on the full 3A-strand network

Written before any run. Scope (a); comparison only; nothing wired. Owner standing note: all strands (3 per nucleon, 3A total).

## Audit of the earlier tests (answer to the coordinator)
- PR 13825 (pair-Schur) and PR 13819 (R1 Kron/series, R3 Coulomb): one node per nucleon (A nodes); this is level (a) "single strand" in `2026-12-03-strand-level-audit.md`. PR 13819 R1 used the closed-form path laws (nucleon-level). PR 13724 and its addenda used no network: g_needed is a demand computed from the model's own kappa and the measured asymmetry curvature, so it is not a strand-count shortcut, but its A-laws (finite-range weight f1, volume, surface) were also nucleon-level.
- Redo here: PR 13825 on the strand network. The A-law tests of 13724 are redone only through this network (the demand g_needed is unchanged).

## Network
Nodes (v, s), s in {0,1,2}, v the fcc shell sites of the production graph (`build_fcc_shell_ordering`). Intra-nucleon edges: complete graph on the 3 strands, weight w_in. Bond edges: corpus weight c_uv = sqrt(cap_u cap_v), cap = min(1, 3/deg) (budget audit 2026-12-05); a bond uses ONE strand at each end (corpus `BondPortNeutrality`); the strand of u that carries the bond to v is the index of v among u's neighbours sorted by displacement vector, mod 3 (a fixed deterministic rule, no data used; the corpus fixes the one-strand-per-end rule but not which strand, so the rule is a stated assumption and w_in is varied over {1, 3, 10}; w_in -> infinity reproduces the collapsed network of PR 13825 as a control).
Arithmetic: ball arithmetic (python-flint arb_mat, 200 bits), no float64.

## Test
Mean over bonds of the effective conductance between the two bond-endpoint strands, C_eff(A, w_in) for A = 28, 65, 120, 200 (3A = 84, 195, 360, 600 nodes). Pass bar (as before): spread of g_needed/E0 divided by C_eff over the four bands <= 1.3.

## Failure
Spread > 1.3 for every w_in: scope-(a) negative that holds on the full strand network under this strand-assignment rule; the earlier negatives are amended from "nucleon-level" to "nucleon-level and strand-level". A pass for some w_in is reported with the selection hazard (w_in varied) and not claimed as a derivation.
