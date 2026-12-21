---
# qou-cuur
$schema: bean/1.0.0
title: 'Task-0 audit: no inverted-CODATA value is wired to production; 3 labelling defects + AGENTS.md lambda_A wording'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-16T13:40:48Z
updated_at: 2026-12-21T11:35:00Z
parent: qou-2002
---

Owner directive 2026-08-16: "Delta_lambda from inverted CODATA = NOT ALLOWED",
"it should be excise from production". Audit run on PR #5241. Full writeup:
docs/audits/2026-08-16-colour-level-and-tln-compute.md (TASK 0).

RESULT: **nothing to excise.** No experiment-inverted value is wired to
production as canonical. Traced by CONSUMPTION from the production set (the
definition in .claude/skills/local/production-vs-exploratory-discipline.md),
not by name-matching. Did NOT use the circ-anchor-inverted-roundtrip detector
(bean qou-yfsp measured it ~83% false positive).

The two sites that looked like production wirings and are not:

  1. qbeta-ck-cache.witness.json -> per_observable_100x_status.py (the 100x
     dashboard, genuinely production). The cache IS CODATA-inverted:
     qbeta_utils.c3_target_at is literally (q_codata/Q_N2 - 1)/u**3. But the
     dashboard breaks at the first non-derived tier
     (per_observable_100x_status.py:463-475). Verified the witness rows rather
     than trusting the code: k=2 tier=derived/lean-proved, k=3
     tier=cal-anchored. The inverted c_3 is never read. FIREWALLED.
  2. The fitted Habiro tower (1+46u^4)(1+4u^5)(1-29u^6) still has a live
     definition in m_p_substrate_identity_50dps.py:194-205 (a *_50dps.py file,
     i.e. the production family) with 4 and 29 still hardcoded. But
     habiro_ratio_s5bb has NO call site — dead code, and its docstring says
     "callers must not multiply it into a production mass".

The production Delta_lambda VALUE path (delta_lambda_value_witness.py) is pure
hook-length integer combinatorics, value_only, with an explicit consumer
warning. Clean.

The owner's named shape DOES exist — delta_lambda_empirical_tabulation.py
solves Sigma c_lambda . Delta_lambda = (M_codata - constituent)/m_e. It claims
"NOT consumed by any production prediction pipeline"; I VERIFIED that claim
rather than accepting it, and it holds.

FOLLOW-UP WORK (this is what the bean is for):

  a. AGENTS.md calls linking_weight_family_a a "CODATA-implied FIT". The code
     is 5/2 + (3/4)h^2 — exact, closed-form, parameter-free, no CODATA. It
     does not even hit CODATA (2.533 vs the 2.46 that round-trips m_p, the
     2.89% gap). What is CODATA-implied is the H_4 Wedderburn-count
     INTERPRETATION — a selection-time fit, a real numerology exposure, but a
     DIFFERENT defect from an inverted value and not fixed by excision. As
     written the wording invites a future agent to excise an algebraic
     identity across ~13 consumers incl. qou-mass. NEEDS OWNER RULING on
     whether the directive covers selection-time fitting; the wording should
     be corrected either way.
  b. delta_lambda_two_factor_phase2.py consumes the CODATA-inverted
     Delta_lambda table and carries NONE of its upstream's CLASS-A banner. An
     agent opening it cold cannot tell its inputs are fitted. Add a banner.
  c. delta_lambda_empirical_tabulation's "auditOnly" tag is a STRING FIELD
     POINTING AT A DOC PATH, not a boolean any tool enforces. The protection
     is documentation, not machinery. Consider making it enforceable.

COVERAGE LIMIT worth recording: a fit that was once obtained by inversion and
then HARDCODED as a bare numeric literal is invisible to this audit's method
(name-shape + consumption tracing). The 4 and 29 in the Habiro tower are
exactly that class and were findable only because the audit trail named them.

## 2026-11-16 — Algebraic Purity & Strict Lower Bound of linking_weight_family_a Formalized (PR #8169)

- **Lean 4 formalization** (`folio/quantum-observable-universe/lean/QOU/MassTheory/PlancherelNormalisationAndScaleBounds.lean`, `0` `sorry`):
  - `linkingWeightFamilyA_properties`: proves `λ_A(q) = 5/2 + (3/4)(q - 2 + q⁻¹)` is bar-symmetric (`λ_A(q⁻¹) = λ_A(q)`), has classical limit `λ_A(1) = 5/2`, satisfies `λ_A(q) - 5/2 = 3(q - 1)²/(4q) > 0`, and obeys `λ_A(q) > 5/2 > 2.461` for all `q > 0, q ≠ 1`, proving algebraically that `linking_weight_family_a` is a closed-form parameter-free expression and not an inverted-CODATA fit.
- **50-dps verification probe**: `computations/probes/plancherel_normalisation_and_scale_bounds_probe.py` (`λ_A(q_0) = 2.5081726500303417248143689835688971119169305613631`, PR `litlfred/qou#8169`, head `32d6039de208cfa3dab898932c88023a55ef3267`).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.



## 2026-12-15 — item (b) done in PR (milestone drain round 2, qou-sfms, batch compute-binding)
Item (b): inherited Class-A audit-only banner added to computations/delta_lambda_two_factor_phase2.py in https://github.com/litlfred/qou/pull/14611 (issue #14610), handed to the merge steward. Items (a) (λ_A 'CODATA-implied FIT' wording, needs owner ruling) and (c) (make auditOnly enforceable) stay open. Leave this bean open after the merge for (a) and (c).



## 2026-12-15 — PR merged (milestone drain qou-sfms, round 2)
https://github.com/litlfred/qou/pull/14611 merged: item (b) done. Items (a) and (c) remain.


## 2026-12-15 — round 3 slice 01 triage (thread "Probe lattice stiffness and anisotropy")
Status unchanged. Math or content, not a chore. Precision/witness-hygiene group: card "Drain the mechanical precision beans now as non-math PRs?" posted in the thread (rec. A; ep6t, fiiz, cd2y stay owner-gated).

## 2026-12-20 — (b) done in PR #16096 (accuracy lane, https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg)
- (b) DONE, widened: the CLASS-A audit-only banner now sits on all six readers of delta-lambda-empirical-tabulation.witness.json (two_factor_phase2, jsj_phase3, alexander_phase4, z4N_phase4, option-E phase-2 probe, bar-invariance probe). The option-E header's "no fit" claim was corrected. Issue #16095.
- FINDING for the owner: on re-run against current upstream, delta-lambda-z4N-phase4 FAILS all four of its assertions; the Z^-4-per-N closure of docs/audits/2026-05-19-delta-lambda-phase4-z4N-closure.md no longer holds. No paper block cites it.
- (a) NARROWED: "λ_A is a CODATA-implied fit" is the owner's own ruling of 2026-06-24 (docs/coordination/2026-06-24-lambda-a-fit-excised-per-knot-density.md). The wording stays unless the owner revisits it.
- (c) OPEN: auditOnly is still a doc-path string; no tool refuses a production consumer of an auditOnly witness.

## 2026-12-20 — (c) measured: `auditOnly` cannot be made the enforcement tag (https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg)
`WitnessBuilder.set_audit_only` (tools/qou-substrate/python/qou_substrate/witness.py:241) defines auditOnly as "not expected to wire to a content block; excluded from the orphan tally of scripts/audit-wiring.ts". It says nothing about fitted inputs. On main d50adb012f, 786 witnesses carry it (154 as `true`, the rest as a doc path), and production scripts read 9 of them, e.g. canonical_mass.py and m_p_borromean_verification_50dps.py read m-p-substrate-identity-50dps.witness.json, which is auditOnly. So a "no production consumer of an auditOnly witness" gate would flag the production chain itself.
What (c) actually needs is a NEW, separate field for CODATA-inverted targets (for example `fitTarget: "<what was inverted>"`). Set it on delta-lambda-empirical-tabulation and its six readers, and gate the production set (the skill production-vs-exploratory-discipline §PRODUCTION) against reading any fitTarget witness. That is a tooling design choice; nothing else is open on this bean.

## 2026-12-21 — (c) done in PR #16840 (backlog lane 3, https://claude.ai/code/session_01Qmmkt4tZdcEsisxzAn9VKN)
Built the design recorded above: `WitnessBuilder.set_fit_target` (field `fitTarget`), `computations/fit-targets.json` for the pre-existing Δ_λ tabulation witness, and `scripts/check-fit-target-consumers.py`, which taints every witness built from a fitted one and refuses any production script (skill PRODUCTION families + their computations/ imports) that reads one. On main 0017a91afe: 1 fit, 7 tainted (six named readers + delta-lambda-2row-stratum, and constit-factor-and-volhyp one step removed), 98 production scripts, 0 violations. Issue #16839. Handed to the merge steward. Item (a) stays with the owner's 2026-06-24 ruling; close this work item when #16840 merges.

## 2026-12-21 — closed: PR #16840 merged
Item (c) is on main. Item (a) rests on the owner ruling of 2026-06-24; nothing else is open.
