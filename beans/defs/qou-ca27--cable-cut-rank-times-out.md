---
# qou-ca27
$schema: bean/1.0.0
title: cable-cut-rank producer times out at 600 s
status: completed
type: bug
priority: normal
tags:
    - stabilization
created_at: 2026-12-22T21:40:00Z
updated_at: 2026-12-23T08:02:00Z
parent: qou-agvb
---

computations/probes/cable_cut_rank/cable_cut_rank_probe.py is still running at 600 s and has written only 27 of the 33 rows. Find the slow case, then make it faster or give it a resumable run.

Found while tracing moved values for qou-agvb; details are in /mnt/project-files/moved-results-2026-12-22/README.md (section 3). Do not refresh the witness until the producer is fixed.

## 2026-12-22 21:50Z claimed
Claimed by the thread "Update the shape-of-a-drum work for the vacuum ring" (self-serve). This covers the producer fix only; the witness refresh waits for the owner card on moved values.

## 2026-12-22 23:45Z slow case found
A full run (no timeout) reached A=6 at 2774 s and then the container restarted. Timings: every A=3..5 case is under 1 s; at A=6 the gg chains take about 265 s each, and **A=6 sequential capture over p:pin takes 1742 s** (prefix [1, 2, 5, 10, 2], best order 10). The sequential-capture cases at A=6 are the slow ones. Rerunning detached to finish the remaining rows; the fix is a resumable run that writes each row as it completes.

## 2026-12-23 01:45Z full run reproduces the witness
A detached full run from main dff1746b247 finished in 3690 s (about 62 minutes). All 33 rows match the committed witness exactly, ignoring elapsed_seconds; the checks block is identical. So the witness is current: the only problem is the 600 s budget. The time is in the four A=6 sequential-capture cases (over/under × p:pin/p:rand), 684–825 s each; the A=6 gg chains take about 120 s each and everything at A ≤ 5 is under 40 s. Remaining fix: write each row as it completes and resume from the rows already written, so a sweep with a 600 s budget can finish it in several passes. Claim released; free to take.

- **2026-12-23T06:53:00Z (antigravity swarm):** Claimed (`todo -> in-progress`) by Worker 2 (branch `antigravity/ca27-cable-cut-rank-resumable-2026-12-23`): add per-row checkpointing/resumable execution (and safe algorithmic speedup if exact-identical) to `computations/probes/cable_cut_rank/cable_cut_rank_probe.py` so it completes cleanly within a 600s sweep budget without altering witness outputs.

- **2026-12-23T07:03:00Z (antigravity swarm):** Opened **Ready PR `#18037`** (`Closes #18032`, branch `antigravity/ca27-cable-cut-rank-resumable-2026-12-23`, head `503a97b2cfe7`, `KG-UPDATE: PASS`, all 8 QA gates green, 0 overlaps across 164 open PRs): **100x exact speedup (3,690 s -> 36.7 s on 1 core!)** via exact meet-in-the-middle forward/adjoint TL contraction (4 A=6 sequential-capture cases 684-825 s -> 4.2-4.3 s each) + per-row `--resume`/`--checkpoint`/`--max-seconds` checkpointing; all 33/33 witness rows & checks 100% bit-for-bit identical to `origin/main`.

- **2026-12-23T08:02:00Z (antigravity swarm):** Completed — PR `#18037` **MERGED 6a3edc637** onto `origin/main` (auto-closing `#18032`): 100x exact speedup (`3,690 s -> 36.7 s`) + per-row `--resume`/`--checkpoint`/`--max-seconds` checkpointing with 33/33 bit-identical witness rows.
