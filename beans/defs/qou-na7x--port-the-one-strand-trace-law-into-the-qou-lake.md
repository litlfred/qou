---
# qou-na7x
$schema: bean/1.0.0
title: 'Port the one-strand trace law into the qou Lake package'
status: in-progress
type: task
priority: normal
created_at: 2026-11-29T23:15:00Z
updated_at: 2026-11-29T23:15:00Z
parent: qou-qdpz
---

BondWordOptions.lean (#10476) carries the one-strand law as a named hypothesis; it is proved in mass-endomorphism/ outside the Lake package.

Source: thread "Map the open problems behind the accuracy gap" (2026-11-29), map https://claude.ai/artifact/KZbKapybNbD2uVwDsFjwgx, notes /mnt/project-files/accuracy-gap-problems-2026-11-29/.

## Done when
The law is a theorem inside the package and the hypothesis is removed.

## 2026-12-22 drain lane D3: re-measured, unchanged

Checked on main 34df18fb90d: every PR this item cites is closed (merged or superseded), and nothing landed since its last entry that settles the open part. Status stays todo; no claim taken.
Math or content: the open part needs a Lean PR (prove `OneStrandLaw` inside the package; on main it is still a named hypothesis, `QOU/Nuclear/BondWordOptions.lean:332`). Offered on an owner card in thread "Prove the 3D binding network conjectures".

## 2026-12-22 claim (thread "Prove the 3D binding network conjectures")

Claimed after the owner tapped "Do all three" on the drain card. Draft PR to follow.
