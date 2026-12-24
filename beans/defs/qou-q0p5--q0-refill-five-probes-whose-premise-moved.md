---
# qou-q0p5
$schema: bean/1.0.0
title: 'q0-anchor refill: five probes whose premise has moved — re-run as failing record, update, or retire?'
status: completed
type: task
priority: normal
created_at: 2026-11-21T07:30:00Z
updated_at: 2026-12-19T11:20:55Z
parent: qou-k3er
---

Found while draining the q0-anchor refill ratchet (PR #8751, owner request
2026-11-21). These five witnesses have no top-level `q0Anchor`, so they stay
on the ratchet. Each producer runs, but its re-run records assertion FAILURES
because what the probe measured has since changed upstream. Re-running was
therefore NOT committed; the decision is the owner's.

| witness | what fails on re-run | why |
|---|---|---|
| `probes/the_character_closure_block_and_a_lean_file_publish_convention_c_probe` | 2 of 5 checks (was 1 of 5) | the block's table no longer matches the C-frame gap it was written to expose |
| `probes/the_em_coupling_projection_block_cites_a_producer_that_leaves_no_witness_probe` | check 4 | the producer the table names now emits a witness: the finding was fixed |
| `qbeta/qbeta-zd-rescore-price` | "dashboard Q_beta row is the priced z_D figure" (5.84e8 vs 4.3157e8 ppb) | the dashboard moved to the tower-summed E0 and the nuc11 element after the probe |
| `probe-k3-selfnormalized-recheck` | crashes: `fr_pullback_k3_test.dim_q` no longer exists | the k3 module was rewritten (`dim_q_mp`, self-normalised denominators); the probe's monkeypatch premise is gone |
| `qbeta/d1b-published-41-quiver-confirms-node-count` | path fixed by hand -> runs, then C5/C6 fail | library refresh #8515 re-sectioned physrevd108106023; the C61/C81 matrices are now OCR'd as bracket glyphs, so the width scan finds no rows |

## Options (same for each)
1. **Re-run and commit the failing witness** as the current record, with the
   producer stamped. Cost: minutes. Risk: five witnesses with `allPassed:
   false` that record "this defect has since been fixed"; the
   failed-assertion audits will report them.
2. **Update the probe to the current state** (new assertions, or read the
   old OCR from git history for d1b-41). Cost: ~30-60 min each. Commits to
   maintaining probes whose question is answered.
3. **Retire the probe** (move it under `fsh-guts/deprecated/`, keep the
   witness as a dated record). Needs an explicit retirement rule for the
   ratchet, since a baseline must not be widened.

Default if nothing is decided: nothing changes; the ratchet keeps reporting
these five.

## 2026-12-03 — reparented qou-c20n -> qou-k3er (Stability migration sweep)
Session: https://claude.ai/code/session_0151ZZJy1AVkFZ7kVUxgipSw
Session epic `qou-c20n` is being closed. This item is an open owner decision on five probes (options 1/2/3; the default no-op is safe), so it moves to the computations/witnesses migration epic unchanged.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: witness/producer hygiene. Verdict: open; needs producer re-runs or witness work. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.


## 2026-12-15 check on origin/main 7523c7bfb9 (thread Reconcile the compute and accuracy backlog)
All five witnesses now carry a top-level q0Anchor and none is in computations/q0-anchor-missing-baseline.json, so the ratchet part of this bean is settled:
- probes/em-coupling-projection-probe.witness.json: proton, allPassed true
- probes/q-hecke-seminormal-character-closure-probe.witness.json: proton, allPassed true
- qbeta/qbeta-zd-rescore-price.witness.json: independent, allPassed false (option 1 in effect)
- probe-k3-selfnormalized-recheck.witness.json: proton, allPassed false (option 1 in effect)
- qbeta/d1b-published-41-quiver-confirms-node-count.witness.json: independent, allPassed true
What remains is only whether the two allPassed-false probes should be updated or retired (options 2/3); the default (keep the failing record) is already what main holds. Suggest closing unless the owner wants 2 or 3. No card posted.


## 2026-12-19 settled (thread Drain witness hygiene beans, PR 15771 commit 77305bedd1)
- probe_k3_selfnormalized_recheck + witness retired to fsh-guts deprecated/probes (bin 8df9543e96) under the 2026-12-06 ruling: it patched fr_pullback_k3_test.qfac, which is gone; the k3 module now carries Molien (canonical) and dimq2_selfnorm arms itself, so the question is answered there. Stem removed from q0_anchor_manifest.json.
- qbeta-zd-rescore-price kept as the failing record (option 1): per_observable_100x_status.py and qbeta_zd_gap_anatomy_probe.py read it, so it is potentially useful.
- The other three were already passing with anchors (2026-12-15 check). Nothing left.
