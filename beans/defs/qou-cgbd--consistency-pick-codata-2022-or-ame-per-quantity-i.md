---
# qou-cgbd
$schema: bean/1.0.0
title: 'CONSISTENCY: pick CODATA-2022 or AME per quantity in compute and stop mixing'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-30T06:53:56Z
updated_at: 2026-12-23T07:54:02Z
parent: qou-2002
---

## Why this matters, measured 2026-08-30

Owner instruction: *"be consistent in use of CODATA 2022 vs AME data in
compute. don't mix."*

The corpus carries BOTH, deliberately and documented:

  codata_2022_source.py lists  (1) CODATA-2022 direct  m_n = 939.56542194(48)
                               (2) AME-derived         m_n = 939.56542179
  qou_substrate.constants.M_N_MEV carries (2), with the comment
      "# noqa: P31 - AME-derived, NOT CODATA"
  computations/codata-2022-validation-masses.witness.json carries (1)

Neither is wrong. The defect is MIXING, and there is a live instance:

  computations/probe_q_beta_operator_valued_N3.py builds
      Q_AME = M_N_MEV_VALIDATION - M_P_MEV_VALIDATION - m_e
  from codata_constants — i.e. the variable is NAMED Q_AME and is built from
  the CODATA-2022 table.

### The cost, measured

The two neutron masses differ by 1.5e-7 MeV = 191.7 ppb of Q_beta. The c_3
extraction has gain 1/(b^3 hbar_q^6) = 1.618e6, so that choice alone moves the
extracted c_3 by 0.310 — 17.6 % of it. See
computations/qbeta/qbeta_c3_experimental_uncertainty_probe.py (PR #6111).

### Scope note so this is not over-read

The same probe shows the EXPERIMENTAL error already gives sigma(c_3) = 1.16
(66 % relative), so the 17.6 % mixing error is 0.27 sigma — real, and worth
fixing for hygiene, but NOT the dominant uncertainty. Fix the mixing because
consistency is cheap and auditable, not because it would rescue the c_3
near-match; nothing rescues that.

## Resolution & Audit Record (2026-11-16, PR [`litlfred/qou#8158`](https://github.com/litlfred/qou/pull/8158), commit `75b6b451ceab7004d7b1dbd5350d3c71eff04c1c`)

- Quantified side-by-side at 50 dps in `computations/probes/substrate_parameter_locality_varying_constants_probe.py` (+ witness `computations/probes/substrate-parameter-locality-varying-constants-probe.witness.json`):
  - Pure CODATA-2022 direct: $Q_\beta^{\mathrm{CODATA}} = m_n^{\mathrm{CODATA}} - m_p^{\mathrm{CODATA}} - m_e = 0.782332925808\dots\text{ MeV}$.
  - AME-derived $m_n$: $Q_\beta^{\mathrm{AME}} = m_n^{\mathrm{AME}} - m_p^{\mathrm{CODATA}} - m_e = 0.782332775808\dots\text{ MeV}$.
  - Split: $\Delta Q_\beta = 1.5\times 10^{-7}\text{ MeV}$ ($191.7\text{ ppb}$), shifting extracted $c_3$ by $\Delta c_3 = 0.310316$ vs $\sigma(c_3) = 1.16017$ ($0.2675\sigma$).
  - Note: the `"Q_AME"` JSON key in `q-beta-operator-valued-N3.witness.json` is retained for schema compatibility with `computations/sweeps/binding_q_target_sweep.py:135`.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-20 — live mixing instance fixed in PR #16098 (accuracy lane, https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg)
probe_q_beta_operator_valued_N3.py: Q_AME (built from the CODATA-2022 table) renamed Q_BETA_CODATA; witness gains Q_beta_CODATA2022_MeV, legacy key Q_AME kept as alias for its four readers. Values unchanged. Issue #16097.
Remaining: no other variable-name/dataset mismatch was searched for corpus-wide; the per-quantity CODATA-vs-AME choice for m_n (constants.M_N_MEV is AME-derived) waits on the c1fz dataset decision.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 corpus scan done (session_01Qmmkt8g4fxNdSNvS5gDFek)
Searched computations/ and tools/ for both m_n literals and for variables named AME or CODATA bound to the other dataset. No m_n mismatch is left: every CODATA-named neutron mass is 939.56542194 and 939.56542179 appears only under AME-derived names or with that comment. Remaining: the choice of default for constants.M_N_MEV, which waits on qou-c1fz.

2026-12-22: the last item (the default for M_N_MEV) is decided: CODATA 2022, owner tap 22:06Z. Branch claude/neutron-mass-codata-2026-12-22.

2026-12-22: PR #17731 (issue #17730) switches the default. Six stored results were already out of date on main before it, for other reasons: delta-lambda-energy-scale-extensivity and qbeta-delta-element-fork-pricing (now fail their own assertion when re-run), derive-binding-bond-type, markov-free-energy-qvalues, probe-9b-gate-interface-algebra, vol-density-per-block-wiring.

2026-12-23: PR #18034 refreshes the triplet, quartet and Q_beta interface witnesses to CODATA 2022. Complete when the PR merges. Note from the runs: the predicted bindings are almost log-linear in T3, so the quadratic and cubic IMME terms come mainly from the measured energies and do not test the model.

2026-12-23: PR #18034 merged. One dataset, CODATA 2022, is used for the default neutron mass and Q_beta, and no witness from the older default is left among the long runs. Done.
