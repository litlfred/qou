# One-sided vertex factor and its backups: full impact on mass, binding and beta- Q (Conditional comparison, scope a)

Nothing is wired and nothing is Derived. Scored rows are unchanged. The factor is the conditional class `OneSidedVertexNormalised`
(`QOU/Nuclear/OneSidedVertexNormalisation.lean`, on main, no instance); its exponent is not derived. This note puts all variants side by side
and says what each does to every consumer. Probe: `computations/probes/vertex_variants_impact/variants_impact.py`, output beside it
(exact mpmath, committed mass table `mass-table-comprehensive.witness.json`, AME2020 `computations/data/ame2020.json`, CODATA nucleon masses).
Method: every m column is Z m_p + N m_n - B(K) with B independent of m_n, so a neutron shift dm = Q (f-1) moves each m column by N dm,
every B column by 0, and a beta- transition Q by dm. The primary row reproduces the committed PR 12556 figures (0.05224 / 0.04754 %, 84.644 %).

## Results (o = tanh ln q0 = 0.1039637; scored free-neutron Q = 0.948344 MeV)
| variant | factor f | Q (MeV) | m_n vs CODATA | Q vs CODATA Q | mass m_symbolic mean / median | mass m_ruled mean / median | composite beta- Q, production, mean / median | composite beta- Q, ruled, mean / median | binding B |
|---|---:|---:|---:|---:|---|---|---|---|---|
| scored | 1 | 0.948344 | +176.7 ppm | +21.22 % | 0.06224 / 0.05798 % | 0.60781 / 0.61881 % | 371.56 / 119.87 % | 109.44 / 81.99 % | 6.107 % |
| (1+o)^-2 (primary) | 0.82052 | 0.778138 | -4.5 ppm | -0.54 % | 0.05224 / 0.04754 % | 0.59729 / 0.60826 % | 380.70 / 121.47 % | 103.43 / 84.64 % | unchanged |
| 1/(1+2o) (backup) | 0.82786 | 0.785100 | +2.9 ppm | +0.35 % | 0.05263 / 0.04791 % | 0.59772 / 0.60870 % | 380.32 / 121.37 % | 103.67 / 84.51 % | unchanged |
| (1-o)^2 (backup) | 0.80288 | 0.761408 | -22.3 ppm | -2.67 % | 0.05131 / 0.04651 % | 0.59626 / 0.60720 % | 381.60 / 121.84 % | 102.86 / 84.94 % | unchanged |
| (1+o)^-1 (rule, k=1) | 0.90583 | 0.859036 | +81.6 ppm | +9.80 % | 0.05690 / 0.05245 % | 0.60229 / 0.61335 % | 376.33 / 121.01 % | 106.23 / 83.22 % | unchanged |
| (1+o)^-3 (rule, k=3) | 0.74325 | 0.704858 | -82.5 ppm | -9.90 % | 0.04827 / 0.04306 % | 0.59276 / 0.60366 % | 384.68 / 122.80 % | 100.98 / 85.81 % | unchanged |
| (1+o)^-4 (rule, k=4) | 0.67326 | 0.638479 | -153.1 ppm | -18.39 % | 0.04482 / 0.03898 % | 0.58866 / 0.59959 % | 388.38 / 123.85 % | 99.02 / 86.90 % | unchanged |

(The "Q vs CODATA Q" column is the free-neutron Q_beta against CODATA m_n - m_p - m_e; the 212199 ppm in the probe output is this +21.22 %.)

## Findings
1. **Binding does not move in any variant.** B_pred (6.107 % mean) is byte-identical, because no binding column reads m_n. The factor is a rest-mass bookkeeping change only. The Pauli-ladder and edge-share consumers move by under 0.001 point (PR 12556).
2. **Absolute masses improve in every variant, and monotonically with how negative dm is, including past the neutron.** k = 3 and 4 make m_n 82 and 153 ppm too low, yet the nuclear mass error keeps falling. The reason is that the nuclear mass error is dominated by a positive-signed binding deficit (mean signed +60.8 MeV scored); lowering every neutron by dm offsets it. So the mass-table improvement is not evidence for the factor and does not discriminate its exponent. The free-neutron cell does: only k = 2 (-4.5 ppm) and 1/(1+2o) (+2.9 ppm) land near CODATA m_n.
3. **Composite beta- Q gets worse in the median in every variant** (ruled law 81.99 to 84.5-86.9 %; production law 119.87 to 121.0-123.9 %), while the ruled mean improves (109.4 to 99-106 %). A uniform dm on every transition cannot fix a composite Q error that is 91 % a binding difference (2026-12-05 audit).
4. **Rows that get worse:** composite beta- Q median, all variants, both laws. **Rows that improve:** free-neutron m_n and Q, and all absolute masses. **Unchanged:** binding, free-neutron-independent edge-share rows.
5. **Selection caveat stands.** Exponent 2 was chosen after a first null (2 hits against decoy expectation 0.41; PR 12419). The backups are within 8 ppm of it on m_n and give the same pattern on every consumer, so no consumer separates the three.
6. **Per-vertex all-vertices rule** (1/(1+tanh(w ln q)) per vertex of writhe w; PR 12534): strong V and V^3 (w=0) have factor exactly 1, so the rule reduces to the weak factor for the one-sided charged-current vertex; k is the vertex or line count and is not derived (PR 12534, 12546: exponent 2 read as dimension-2 doublet legs, not a proof). The k scan above is the full impact of that open parameter.

## Not done, and why
- No mass-table regeneration (the analytic shift is exact; a full rerun of the table takes over 50 minutes, PR 12556).
- No new Lean (no new row wired; the existing class is the required one). No ACCURACY.md edit: section 1c already carries the primary variant; this note adds the backups and the k scan. Folding them into the generator is an owner call.
- No new literature pass in this thread. Held and read in earlier threads: Carey-Rennie-Tong, de Boer-Goeree, Kaad-Senior, Neshveyev-Tuset (see PR 12546); none fixes the exponent.
- `precision-gates.sh` not run: the probe adds no witness and uses mpmath end to end (no float arithmetic; float() only on display and medians of already-computed percentages).
