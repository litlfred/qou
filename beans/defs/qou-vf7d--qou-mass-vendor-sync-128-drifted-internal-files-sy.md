---
# qou-vf7d
$schema: bean/1.0.0
title: 'qou-mass vendor sync: 128 drifted _internal files (sync-qou-mass-vendor.py --apply, own PR)'
status: in-progress
type: task
created_at: 2026-11-30T18:23:22Z
updated_at: 2026-12-07T14:20:00Z
parent: qou-mfx2
---

Found by F9 on 2026-11-30. python3 scripts/sync-qou-mass-vendor.py --check reports 128 files drifted from source (modules and witnesses, e.g. habiro-coefficients-atomic.witness.json, mass-endomorphism.witness.json, data/isotopes/canonical-isotope-witness-Z*.witness.json). The drift predates #10489; F9 reverted its own label edits under qou-mass/src/qou_mass/_internal (generated, never hand-edited). Run --apply in its own PR, re-run --check, and run the qou-mass tests. That will also carry the conj:* relabels (conj:mass-endomorphism-tower etc.) into the mirror. Keep it out of #10489 (lead, 2026-11-30).

## 2026-12-07 — claimed (thread "Fix the mass formula", milestone sibling qou-mfx1)

Claimed by https://claude.ai/code/session_01Qmmkt68amx48GFd2QTgNiV. Branch claude/project-thread-8p0ex6.

## 2026-12-07 — in review: draft PR #12881 (issue #12880), branch claude/project-thread-8p0ex6 (https://claude.ai/code/session_01Qmmkt68amx48GFd2QTgNiV)
