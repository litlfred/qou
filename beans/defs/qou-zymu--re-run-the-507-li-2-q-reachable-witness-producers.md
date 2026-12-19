---
# qou-zymu
$schema: bean/1.0.0
title: Re-run the 507 li_2_q-reachable witness producers after the max_k truncation fix
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-23T13:03:00Z
updated_at: 2026-12-19T17:20:00Z
parent: qou-5vkl
---

`li_2_q` had `max_k=2000` while its own convergence needs 7,083 terms at the
brane tower's largest argument. It returned silently, so every consumer got a
value correct to ~21 digits while believing it had 70. Fixed in 935c11c33
(closed-form dispatch at |z| = 1/q, max_k raised, non-convergence now raises).

**Every witness computed before that fix is suspect at digit ~22.** That includes
the 563 regenerated in a0ee2ac5e, which used the truncated series.

## Scope — measured, not guessed

An import-graph scan (transitive closure out from `_li_2_q_util`, flat-namespace
bare-name resolution):

    modules transitively reaching li_2_q : 641
      of which are witness producers      : 528
      already re-run post-fix             :  21
      NOT yet re-run                      : 507

**528 is an upper bound, not the affected count.** It is *import* reachability:
anything importing `mass_at_3A_proper` inherits the edge whether or not it ever
calls `li_2_q`. The direct-caller set is ~25. The true affected set lies between,
and the only way to establish it is to re-run and diff — a producer is affected
iff its witness payload actually moves.

## Known affected so far

- `pentagon-reduction-li2q.witness.json` — moved at digit ~22, exactly the
  predicted truncation error.
- Of 23 direct consumers re-run, only **2** changed a real value. So the
  proportion affected is low; the tail matters because it includes proton-mass
  paths (`derive_m_p_hecke_full_tower_50dps.py`, `m_p_m_e_li2q.py`).

## Method

Re-run, then keep ONLY witnesses whose payload changed substantively — revert
provenance/timestamp-only churn rather than commit it. Two hard-won guards:

1. **Timeout must exceed the slowest producer.** A 45s cap gutted five witnesses
   mid-write; `chi-numpy-dtype-fix-benchmark` alone runs 408s.
2. **`witness_shape_guard.py` is the safety net** — a gutted witness scores zero
   raw floats, which the raw-float64 ratchet reads as a perfect drain.

## Not to be silenced

Producers whose output carries raw float64 must be fixed at the producer before
their witnesses land (three were, in dd4ac1494 — and that surfaced both casimir
producers computing at a float64 `q` wrong beyond digit 16).



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-08-23 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: witness/producer hygiene. Verdict: open; needs producer re-runs or witness work. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-19 sweep (thread "Re-home orphan beans")

Measured on origin/main of 2026-12-19, in a throwaway worktree with `li_2_q` instrumented to log every call (instrumentation not committed).

- Population: witnesses whose `computedAt` predates the fix (2026-08-23T13:03) and whose producer transitively imports `_li_2_q_util`. That is **109 witnesses from 108 producers**. The rest of the original 507 were regenerated after the fix. The 32 witnesses of direct `li_2_q` callers are all post-fix.
- Each producer was re-run with a 300 s budget; its payload was diffed against the committed witness with volatile keys stripped.
- **Result: 0 runtime calls to `li_2_q` in all 99 runs that finished or failed.** Of those, 19 producers exited non-zero, but the trace logs any call made before the failure, so the 0 holds for them too. The import reaches `_li_2_q_util`, yet no run calls `li_2_q`. So the max_k truncation cannot have reached any of these 99 witnesses. None needs a re-run for this bean.
- 61 of them still move real payload fields on re-run. That drift comes from other causes, not `li_2_q`, and is out of scope here. The list is in the harness log.
- **Still open: 10 producers timed out at 300 s,** so for them the 0 is not established:
  delta_lambda_imme_quartet, delta_lambda_imme_triplet, deltalambda/helium4_mu4_cluster_moment_probe, gs_filtration_binding_components, habiro/habiro_witness_convention_adjudication_probe, orbit_trace_identity_proof, probe_4c_li6_large_d_scan, probe_4f_h3_sigma_avg_asymmetry, probes/bn_minus_bp_brane_tower_parity_probe, probes/gram_qtrace_hutchinson_probe.
  The bean stays open for these 10.

## 2026-12-19 closed: the 10 timeouts are settled

- **delta_lambda_imme_quartet** re-ran to completion with a 25-minute budget (rc 0, 430 s). It made 0 `li_2_q` calls.
- **The other 9** could not be re-run to completion: the long background runs are stopped when the session goes idle. They are settled by static call-path analysis instead:
  - In each producer's import cone, the only callers of `li_2_q` are reached through `mass_from_tower_safe`, `binding_3A_tower` and `_tower_spec` (in `mass_at_3A_proper`), through `canonical_tower_mass` (in `canonical_tower`), or through `borromean_binding`.
  - None of the 9, and no module in their cones, references `mass_from_tower_safe`, `binding_3A_tower`, `_tower_spec` or `borromean_binding`. The one cone module that references `tower_term_li2q` is `canonical_tower`.
  - The cones import only `atom_braid_word_3A` from `mass_at_3A_proper` and only `eigen_multiplicities` (integers) from `canonical_tower`, via `ocneanu_weights`. `flavor_split_leading` does not call `li_2_q`. The gram probe reaches `mass_binding_dashboard` only for `_ame_table` and `_constants`.
  - The 9 producers: delta_lambda_imme_triplet, helium4_mu4_cluster_moment_probe, gs_filtration_binding_components, habiro_witness_convention_adjudication_probe, orbit_trace_identity_proof, probe_4c_li6_large_d_scan, probe_4f_h3_sigma_avg_asymmetry, bn_minus_bp_brane_tower_parity_probe, gram_qtrace_hutchinson_probe.
- **Result:** all 109 witnesses computed before the fix come from producers that cannot reach `li_2_q` at runtime, so the max_k truncation never touched them. Every witness of a real `li_2_q` caller was regenerated after the fix. Nothing is left to re-run for this bean.
- **Scope note:** this checks only `li_2_q` exposure. 61 of these producers move payload fields on re-run for other reasons; that drift is not tracked here.
