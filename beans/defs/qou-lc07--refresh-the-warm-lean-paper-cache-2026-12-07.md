---
# qou-lc07
$schema: bean/1.0.0
title: 'Refresh the warm Lean paper cache (newest seed is 2026-11-25)'
status: completed
type: task
priority: high
tags:
    - lean
    - cache
created_at: 2026-12-07T21:15:00Z
updated_at: 2026-12-08T06:45:00Z
parent: qou-8h7w
---

**Claimed** by session_01Qmmkt5JSL8XN7vNxhvt1L4 (thread "constructive strata round 2") at 2026-12-07T21:12Z.

The newest qou paper cache is `cat/folio-assistant-sci/lake-cache/qou-v4-24-0-lean-direct-refresh` (2026-11-25, 3,961 lean-direct oleans). Main has moved 12 days since, so heavy modules (e.g. QOU.MassTheory.CyclotomicBoundaryCertified, 24 min alone) are rebuilt by every thread that touches them.

Running: `scripts/lean-direct-cone.sh --all -k -j4` on main 81793729054 (7,078 modules). **ETA: done by about 2026-12-08T02:30Z** (tool estimate 3.5 to 5 h on 4 cores). Then publish the refreshed oleans to the cache branch and record the branch here.

**If this note is not updated by 2026-12-08T04:00Z, treat the claim as failed** and take it over: restore the 11-25 refresh branch, rerun the command above, publish.

## 2026-12-07T22:25Z progress

581 of 7,078 modules done (the build resumes where it stopped; detached runs are stopped when the cloud session idles, so it now runs attended). ETA unchanged: about 2026-12-08T02:30Z. Failure deadline unchanged: 04:00Z.

## 2026-12-07T23:45Z progress

2,243 of 7,078 modules done; the later modules are heavier, so the rate has dropped. **New ETA: about 2026-12-08T05:30Z. New failure deadline: 07:30Z** (replaces 02:30Z / 04:00Z).

## 2026-12-08T00:20Z progress

The build hit this session's 2-hour background limit at 2,791 of 7,078 modules (29 errors, 74 blocked on them). Everything built so far stays on disk, and a rerun of the same command resumes from there. Next: publish what is built as a partial refresh, then resume. ETA and failure deadline unchanged (05:30Z / 07:30Z).

## 2026-12-08T02:55Z partial publish

Piece 2 ended at 4,588 of 7,078. **Published**: `cat/folio-assistant-sci/lake-cache/qou-v4-24-0-lean-direct-refresh` is now at 2790eb4 (6,644 stamped oleans from main 81793729054, 2.6 GB in 28 parts). Restore it with `scripts/lean-restore-refresh-oleans.sh --force`; lean-direct-cone decides per module from the .srcsha stamps what is still stale. Publisher: `scripts/lean-publish-refresh-oleans.sh` (PR #13148). Piece 3 is running. New ETA for the full build: about 06:00Z; failure deadline 08:00Z.

## 2026-12-08T06:45Z done

Whole cone rebuilt lean-direct on main 81793729054 in four 2-hour pieces: 6,805 modules fresh, 69 fail to compile on main, 204 blocked by those (report: /mnt/project-files/constructive-strata-2026-12-07/lean-direct-all-2026-12-08.tsv). **Published**: `cat/folio-assistant-sci/lake-cache/qou-v4-24-0-lean-direct-refresh` at d382db7, 7,507 stamped oleans, 3.0 GB in 32 parts, via the staging branch. Restore with `scripts/lean-restore-refresh-oleans.sh --force`. Measured benefit: noncomputable batch 3 then ran 24 files in 12 minutes, against 24 minutes per compile for one file on the old cache. The 69 red modules are a separate problem on main and are not part of this bean.
