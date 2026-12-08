---
# qou-a2q5
$schema: bean/1.0.0
title: 'Witness staleness blind spot: imported-module drift (neither SELF nor UPSTREAM catches it)'
status: completed
type: task
priority: normal
created_at: 2026-08-10T17:48:14Z
updated_at: 2026-08-10T18:17:30Z
parent: qou-1nvh
---

Found by hitting it THREE TIMES in one session (PR #4939). witness_dependency_drift.py checks exactly two directions: SELF (producer scriptHash) and UPSTREAM (recorded upstream_witness_hashes, i.e. other WITNESS files). Neither hashes the producer's IMPORTED-MODULE cone. So a change to an upstream .py module leaves the producer byte-identical (SELF passes) with no upstream witness changed (UPSTREAM passes or is undeclared) while the committed numbers no longer reproduce. Worked cases: (1) bsym-residual-shell-structure - _bond_type_L/tr_m_atom_via_transfer changed 2026-08-08, H2 flipped true->FALSE on refresh; (2) gap2-borromean-triple-count - coulomb_energy.py changed 2026-08-09 (qou-usft), triple/binding ratios 1.132/1.197/1.240 -> 1.148/1.210/1.250 on refresh; (3) coulomb-mirror-killswitch - same qou-usft change, plus stale verdict prose. Neither (1) nor (2) declares upstream_witness_hashes at all. Measured adoption of that mechanism repo-wide: 222 witnesses = 7.7%. So the declared-edge path cannot cover this even in principle at current adoption. Proposed fix: hash the producer's first-party import cone (resolve local imports transitively, skip stdlib/third-party) into a new witness field, and add it as a third direction in the validator. Cheaper interim: have WitnessBuilder auto-record hashes of first-party modules already in sys.modules at save() time.

Built computations/witness_import_cone_staleness_audit.py (the retroactive detector; the recorded-cone-hash schema fix remains a separate follow-up). MEASURED on a 2773-commit window: 2874 witnesses scanned, 666 SELF-stale excluded, 1431 import-cone stale = the class SELF+UPSTREAM cannot see. CRITICAL: the raw count is NOT a backlog size - the by-module rollup collapses 1431 witness-level questions to 8 module-level ones, and two diffs resolve 1098 (77%): precision.py is +54/-0 (new json_safe_float helper, no existing path touched) => 1090 FALSE POSITIVES; mass_binding_dashboard.py is the display-only _disp fix => 8 FALSE POSITIVES. markov_trace_recursive.py (+158/-30, convention fix) => 289 PLAUSIBLE, needs a real look. Also found and handled: in a SHALLOW clone (CI + agent sandboxes) the graft commit presents as '31,823 files changed' dated today, so naive git-date reading reports the whole corpus as fresh - the first draft did exactly that and printed a confident meaningless 1481. Graft-dated files are now reported as unknown-age and the count is labelled a lower bound. Uses author date not committer date, since rebase-merge (AGENTS.md rule 8) rewrites committer dates.
