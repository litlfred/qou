---
# qou-whlc
$schema: bean/1.0.0
title: Backfill KG nodes for Lean topic QOU.Core (120 modules)
status: in-progress
type: task
created_at: 2026-11-28T20:58:27Z
updated_at: 2026-11-28T20:58:27Z
parent: qou-qm2d
---

Library modules in topic `QOU.Core` with no block in the paper: 120 need a block, 47 already covered (measured 2026-11-28). List them with `python3 -I scripts/lean-kg-coverage.py --topic QOU.Core`. Definition of done and conventions: parent epic qou-qm2d.

## 2026-12-26 16:10Z — claimed
Thread "Drain work items on epics". Triage first (helpers vs blocks), then blocks drafted on a branch, card before PR.

## 2026-12-26 17:30Z
QOU.Core is ~880 uncovered modules (not 120). Sharded: S1 = HyperbolicVolume/Cech/MilnorK/TripleLinking/GW/PL/Braid (99 modules), triage /mnt/project-files/kg-backfill-2026-12-25/core-shard1-triage.md (B70 W27->3 blocks H1 I1). Shard plan S2-S6 at the top of that file. S1 drafted+reviewed on claude/core-kg-backfill-2026-12-26 (fae0e2f54a): six-j-growth-truncated-tetrahedron-volume, pontryagin-invariant-twice-milnor, garoufalidis-wheeler-theorem-1-4, relinks R1 (euler doubling edge; qou-e4fb reviewable for closure) and R2. PR card pending. Follow-ups: Li-Wang Thm 3.3 backed only by a remark (owner may promote); prop:connected-sum-links lean.ref names a structure; missing bib Murakami-Yano, Ushijima, Milnor 1994 Schläfli, Pontryagin 1941.

## 2026-12-26 shards 2-3
S1 strangler clean after half-power fix (c3b305de18); card cmsg_01CLiYvjTLE97k3bqmy2GDQMTozfx7waukW9Fy1NVd98xX.
S2 (164 hyperbolic modules, triage core-shard2-triage.md): 5 blocks on claude/core-kg-backfill-s2-2026-12-26 (ff862c0e94), strangler clean; card cmsg_01CLiYvjTLE97k3bqmy2GDQM44sC36hvS2zkDWGx1jWEQp. Held: W6 Riley Bianchi index 12 (flag N). Lean docstring follow-ups: AngledGluingTangent cites Prop 4.3 (should be Lemma 4.5); volume_quadratic_bound docstring claims V(0)=Vol(W) (unproved).
S3 (163 dilog/q-special modules, triage core-shard3-triage.md): 4 blocks on claude/core-kg-backfill-s3-2026-12-26 (19fb0fee1c). Relinks R1-R7 in the triage left for siblings. S4-S6 not started.
