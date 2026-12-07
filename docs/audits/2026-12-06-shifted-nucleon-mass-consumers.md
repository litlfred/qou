# Consumers of the nucleon mass with the vertex-factor-shifted neutron (Conditional comparison, scope a)

Scored rows are unchanged; nothing here is Derived. Shift: Q to Q (1+o)^-2 with o = tanh(ln q0), so Q 0.948344 to 0.778138 MeV,
dm_n = -0.170207 MeV (m_n offset +176.7 ppm to -4.5 ppm), m_p unchanged, (m_p+m_n)/2 down by 0.085103 MeV (-9.07e-5 relative).
The factor (1+o)^-2 is the conditional class `OneSidedVertexNormalised` of PR 12524; its exponent 2 is not derived.
Probe directory `computations/probes/shifted_nucleon_mass/` (`make_shifted_witness.py`, `beta_mass_columns.py`, outputs beside them).
Method: scratch worktrees at HEAD ff303581a, one with the committed witnesses and one with the shift; the same producers run in both.

## What moves
| consumer | scored | shifted | note |
|---|---|---|---|
| Mass, m_symbolic, 2542 measured nuclei, mean / median error | 0.06224 % / 0.05798 % | 0.05224 % / 0.04754 % | improves by 0.010 pt; mean signed +60.8 to +47.6 MeV (N dm) |
| Mass, m_ruled (no EM), 2542 | 0.6078 % / 0.6188 % | 0.5973 % / 0.6083 % | |
| Binding B_pred, 2542 rows | 6.107 % mean | 6.107 % | byte-identical: B does not use m_n |
| Pauli ladder eps_F (1/m_N) | 35.01964 MeV | 35.02281 MeV | +9.1e-5 relative |
| Pauli-ladder binding, conditional mean / median | 11.1730 % / 9.4428 % | 11.1736 % / 9.4432 % | +0.0005 pt |
| Ladder plus edge share (LE), mean / weighted | 3.432 % / 1.975 % | 3.432 % / 1.975 % | median signed -1.464 to -1.465 |
| One-cell edge share plus ladder (L1E), mean | 5.842 % | 5.843 % | |
| One-cell edge share, no ladder (L1), mean | 2.906 % | 2.906 % | does not read m_N at all |
| Composite beta- (1009 AME transitions), ruled law, median / mean | 81.99 % / 109.44 % | 84.64 % / 103.43 % | Q falls by 0.1702 MeV on every transition; median worse, mean better |
| same, 3D production m_symbolic, median / mean; exothermic | 119.87 % / 371.6 %; 467 | 121.47 % / 380.7 %; 456 | worse |
| same, m_ruled_em_twist, median / mean; exothermic | 125.86 % / 1221.9 %; 965 | 124.11 % / 1211.1 %; 959 | |
| Pauli-ladder witness composite Q row (production / conditional) | 129.46 % / 69.24 % | 129.46 % / 69.27 % | that row uses Q_n(model) = 0.349879 MeV, a different cell, so it ignores the shifted neutron |

Reading: because B does not depend on m_n, the shift is a pure rest-mass bookkeeping change. It helps every absolute mass (the scored m_n is
+177 ppm high and every neutron carries it) and it moves binding only through the 1/m_N Fermi spacing, by under 0.001 pt. It does not help
beta: the composite Q error is 91 % binding difference (2026-12-05 audit), so a uniform -0.17 MeV on the single-nucleon baseline trades
a better free neutron for a worse median on the composite transitions, whose Q already sits above AME in the median.

## Findings on stale checks
1. `composite_beta_writhe_coulomb_accuracy_probe.py` failed two of its six self-checks on main. (a) `derived_c1_reproduces_mass_table_m_ruled_em`
   compared the production `m_ruled_em` (Coulomb cell c = q0^2, default since 2026-12-04) with the derived step at the pre-2026-12-04 cell
   "one", so every row was off by the factor 1/q0^2 (max 3.608 MeV); fixed by using the default cell (Arms A and B stay on "one"). (b) the
   baseline check pinned the Table 3.4b median at 92.685 %, the value with the old neutron Q 0.3254 MeV; the scored Q is 0.9483 MeV and the
   scorecard already states 82.0 %. Reproduced: the same code with Q_n = 0.325434 gives 92.69 %. Check now pins 81.985 % (ACCURACY.md figure). 6/6 pass.
2. `computations/pauli-ladder-conditional.witness.json` is self-current (scriptHash 36d15bcbd878 matches) but its inputs predate the
   mass-table regeneration of 2026-12-05: it records m_N 938.6903 MeV (current 939.0018), production binding mean 30.006 % (current 6.107 %),
   conditional 35.004 % / 35.403 % (current 11.173 % / 9.443 %), composite conditional median 46.43 % (current 69.24 %). ACCURACY.md rows 290
   still quote the stale 35.00 % / 35.40 %. No warning fires because the witness declares no upstream hashes. I did not regenerate it
   (it would change a scorecard figure; ask-owner rule). Regenerating at HEAD gives the current-input values above; this thread's baseline
   column uses that regeneration. Neither `witness_dependency_drift` nor `check_consumed_witness_staleness` reported it at HEAD.
