---
# qou-gq09
$schema: bean/1.0.0
title: 'Witness sweep shard-02: 9 producers write a witness but fail their own assertions'
status: completed
type: task
priority: normal
tags:
    - stabilization
    - witness-sweep
created_at: 2026-12-22T17:20:00Z
updated_at: 2026-12-25T18:45:00Z
parent: qou-5glq
---

Witness sweep shard-02, main 8e2a805994. Each exits 1 after writing a witness with failing assertions. Their value diffs are in the shard-02 moved list (/mnt/project-files/milestone-drain-2026-12-22/witness-sweep/shard-02-result.md); none of these witnesses was committed unless identical. Done when each failing assertion is read: fix the producer, or record that the assertion is now correctly false and update the block that cites it.

- `computations/probes/qbeta_modular_resurgence_stokes_probe.py`: ` assertions: 3/4 passed`
- `computations/probes/qbeta_phib_saddle_fluctuation_transseries_probe.py`: `witness -> /tmp/ws02/computations/probes/qbeta-phib-saddle-fluctuation-transseries.witness.json`
- `computations/probes/toffoli_published_vs_construction_audit.py`: `✓ Witness: toffoli-published-vs-construction.witness.json  (6 assertions, FAILURES)`
- `computations/probes/uic_float64_excision_probe.py`: `  10/12 checks passed`
- `computations/probes/z_resolved_b3_mirror_split_probe.py`: `✓ Witness: z-resolved-b3-mirror-split-probe.witness.json  (4 assertions, FAILURES)`
- `computations/qbeta/qbeta_bond_factors_derived_probe.py`: `  witness -> computations/qbeta/qbeta-bond-factors-derived.witness.json`
- `computations/qbeta/qbeta_c3_measurement_proposal_budget.py`: `witness -> /tmp/ws02/computations/qbeta/qbeta-c3-measurement-proposal-budget.witness.json`
- `computations/qbeta/qbeta_c4qz_fourone_operator_q1_shadow_probe.py`: `witness -> /tmp/ws02/computations/qbeta/qbeta-c4qz-fourone-operator-q1-shadow.witness.json`
- `computations/qbeta/qbeta_chain_closed_form_probe.py`: `  witness -> computations/qbeta/qbeta-chain-closed-form.witness.json`

_2026-12-22T18:37:17Z_ — Claimed by Antigravity swarm (Wave 2, Worker 2 — branch antigravity/fix-gq09-witness-assertions-2026-12-22).

_2026-12-22T19:01:57Z_ — READY PR #17556 (Part of #17555, head `33403fdb701e`, KG-UPDATE PASS): fixed & regenerated 4 mechanical/obsolete-defect probes (`qbeta_phib_saddle_fluctuation_transseries_probe`, `toffoli_published_vs_construction_audit`, `uic_float64_excision_probe`, `qbeta_chain_closed_form_probe`, allPassed=true); left 5 genuine refutations/owner-ruling shifts untouched (0 assertions weakened).

- **2026-12-23T06:52:00Z (antigravity swarm):** PR `#17556` (4 mechanical/obsolete-defect probes) **MERGED** onto `origin/main`. Releasing claim (`in-progress -> todo`) for the remaining 5 genuine refutations/owner-ruling shifts (`qbeta_modular_resurgence_stokes_probe`, `z_resolved_b3_mirror_split_probe`, `qbeta_bond_factors_derived_probe`, `qbeta_c3_measurement_proposal_budget`, `qbeta_c4qz_fourone_operator_q1_shadow_probe`) which require reading & monograph block updates.

- **2026-12-25T18:45:00Z:** **Completed** on owner card "Record false, fix stale prose" (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMPaXhBjGkQddfa7H4mEPzeu). Branch `claude/gq09-record-false-2026-12-25` (litlfred/qou, head 1a009882067; PR opened by the coordinating thread): `z_resolved_b3_mirror_split_probe` (tower-summed E₀ moves the split to +1.20 %), `qbeta_bond_factors_derived_probe` (grouped-word closed form misses the Borromean atom traces by 12–43 %) and `qbeta_c3_measurement_proposal_budget` (CODATA-2022 Q_β: σ(c₃)/|c₃| = 45 %) are recorded false in `computations/witness-failed-assertion-baseline.json`, assertions unchanged; stale prose fixed with dated notes (two producers, two audit docs, `BindingExtensivity.lean` docstring). The other two, `qbeta_modular_resurgence_stokes_probe` and `qbeta_c4qz_fourone_operator_q1_shadow_probe`, are deliberate negatives failing since they were written and were already in the baseline; no change. The other four were fixed by #17556. Analysis: /mnt/project-files/restale-2026-12-18/gq09-remaining-2026-12-25.md.
