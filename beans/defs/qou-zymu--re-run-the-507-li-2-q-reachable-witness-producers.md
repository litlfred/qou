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
updated_at: 2026-12-22T21:44:54Z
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

## 2026-12-22 — thread "Clear the stabilization platform chores", lane R5-N4
354 witnesses made before the li_2_q fix re-run: 175 unchanged, about 20 more differ only in noise; refreshed in the third PR. 105 moved in the raw comparison; the 87 that stay after noise is removed are in witness-sweep/zymu-moved.txt, and 72 failed, timed out or wrote nothing (zymu-failed-timeout.tsv). The moves read so far come from later changes (convention D, the 2022 pins), not from the series. 48 older ones had already been re-run under qou-w3dm.

## 2026-12-22 — PR #17535 merged (85ab5dc3e1; thread "Clear the stabilization platform chores", lane R5-N4)
Done. 354 witnesses made before the li_2_q fix were re-run and 195 refreshed on main. The 87 that moved for other reasons, and the 72 that failed or timed out, are tracked by qou-5glq (witness-sweep/zymu-moved.txt, zymu-failed-timeout.tsv).
