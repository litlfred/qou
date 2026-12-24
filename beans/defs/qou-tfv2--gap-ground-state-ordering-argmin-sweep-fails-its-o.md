---
# qou-tfv2
$schema: bean/1.0.0
title: 'GAP: ground_state_ordering_argmin_sweep fails its own cross-check at 28% on main'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-24T11:05:30Z
updated_at: 2026-12-19T04:01:37Z
parent: qou-trd0
---

Found at BASELINE while converting `hecke_core_symbolic` to convention D
(`qou-cds1`, PR #5622). **Not caused by that conversion** — the run below is on
an unmodified tree, before any edit.

## The failure

    python3 computations/probes/ground_state_ordering_argmin_sweep.py
    -> exit 1, "CROSS-CHECK FAILED — aborting."

Its own closed-form-vs-corpus check, worst relative difference **0.283831**:

| word | closed | corpus | rel |
|---|--:|--:|--:|
| `pnnpn`   | -1.82504728389525016   | -2.54834668012442578 | 0.2838 |
| `pne`     | -0.0431071741710609166 | -0.0308107381956574123 | 0.0123 |
| `pnpnee`  | -2.60732294975677777   | -3.6013089037495837  | 0.2760 |
| `npnpnee` | -2.68461227788587562   | -3.65304265405844811 | 0.2651 |

## It is NOT the trace convention — checked, because that was the obvious guess

The corpus/closed ratios are **1.3963, 0.7150, 1.3812, 1.3610**. A convention
C→D discrepancy would show a uniform power of `z_D/z_C = 1.227044`: 1.227 at
length 1, 1.5056 at length 2, 1.8475 at length 3. None of the four match any of
those, and one ratio is *below* 1 while the others are above — a single z
substitution cannot change sign of the effect across words. So the two sides
disagree for some other reason.

Worth noting `pne` (rel 0.0123) is two orders of magnitude better than the other
three, which suggests the disagreement scales with word length or with the
number of `n`/`e` letters rather than being a flat factor.

## Why it matters

The probe is one of the witness-emitting consumers of
`computations/substrate/hecke_core_symbolic.py`, so it sits in the cone of the
`qou-cds1` migration and could not be measured through it — it aborts before
producing anything to compare. It is currently contributing nothing.

## Next honest step

Determine which side is wrong. The `corpus` side reads committed values; the
`closed` side evaluates the closed form in-file. Given `qou-5t68` (a committed
upstream 17–23% stale) the corpus side is not automatically the reference —
establish which is authoritative before "fixing" either to match the other.

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8407, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.


## 2026-11-28T18:55Z — claimed (Stability drain, thread 'Work unclaimed beans in the Stability epic')
Claimed by session https://claude.ai/code/session_01Qmmkt91SEt3Ws59KCeuxmR while the Stability manager is stalled. No open PR cited this bean at claim time.


## 2026-11-28 — re-measured (session_01Qmmkt91SEt3Ws59KCeuxmR); code side fixed, witness refresh needs the owner
Fixed on main: the cross-check passes, worst rel 2.355e-55. Cause: before a24fdac8a1 ('excise C in the symbolic Hecke core', 2026-08-24 11:04Z), computations/substrate/hecke_core_symbolic.py still used convention C for z, which sets the TR_M_SYM weights [1,z,z,z^2,z^2,z^3] read by _phi1_from_ordering_sym; the probe's closed form had already moved to D (ground_state_ordering_argmin_sweep.py:93). At a24fdac8a1~1 the probe reproduces this bean's table exactly (worst 0.283831 FAIL); at a24fdac8a1, 9934a13 and main it passes. This bean was filed 96 s after that commit, against the tree just before it. Its 'not the convention' conclusion was wrong: the weights depend on word length, not one flat power of z.
Still open: computations/ground-state-ordering-argmin-sweep.witness.json holds the old C-frame values (pn -0.92940 vs -0.67696 fresh), has no provenance stamp, and was run with max_A=16 (default 14). A fresh run moves every phi value and the A>=4 argmin/argmax tallies. Not committed; refreshing it is the owner's call. Claim released.


## 2026-12-03 — re-measured (session_0151ZZJy1AVkFZ7kVUxgipSw)

Unchanged since 2026-11-28. `computations/ground-state-ordering-argmin-sweep.witness.json` on main `7d3442341` still carries the C-frame `pn` closed_form `-0.92940083296317…`, `max_A 16` and no `scriptHash`. Its last commit (`de1c1558e`, 2026-12-02) was an unrelated bulk commit, not a refresh. Refreshing it moves every phi value, so it stays the owner's call. Stays `todo`.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: witness/producer hygiene. Verdict: open; needs producer re-runs or witness work. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.



## 2026-12-19 re-measured on main (thread Drain witness hygiene beans)
The cross-check failure is gone: ground_state_ordering_argmin_sweep.py now runs to completion and its closed form agrees with hecke_core_symbolic._phi1_from_ordering_sym to rel ~1e-55 on every word (pn, ppn, pnpn, ...). That closes this GAP.
Separate follow-up, NOT done here: the committed witness is stale. A re-run moves phi1 ~27% (e.g. pn -0.9294 -> -0.6770), changes the default max_A 16 -> 14 (cases 62 -> 47), and shifts the A>=4 verdict tally (e.g. prop_interleaved_tailpacked phi_nuc argmin 17 -> 19). That is the probe owner's result to regenerate, so the witness was left as committed.
