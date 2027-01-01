---
# qou-151z
$schema: bean/1.0.0
title: 'PROBE B: the non-algebraic leg (algebrization barrier) — the Millennium-hard clause'
status: todo
type: task
priority: deferred
tags:
    - reorg-2026-10-04
created_at: 2026-08-07T17:21:00Z
updated_at: 2027-01-01T05:22:00Z
parent: qou-b1je
---

res!=0's non-algebraic requirement IS the P vs NP wall (Aaronson-Wigderson: any P!=NP proof must be non-algebrizing; every technique we have -- trace/character/finite-Vassiliev -- is algebraic). NO attack here is expected to succeed. Tracked ONLY so agents do not mistake A1/A2/C3/C4 (which sharpen WHERE the non-algebraic content sits) for crossing it. Any durable 'B closed' claim without a genuinely non-algebrizing construction is laundering = claiming P!=NP. Deferred by nature, not by choice.

## Round 74 Progress (PR #8509)
- De-vacuified and proved genuine Lean 4.24.0 theorems in PR `litlfred/qou#8509` (C1 `ffa6f4009ea1d8bfb9fcdb4c0721e486e42a5dca`, C2 `521dae553af743d7b8435ff34bef6f8099a8afcf`, 80-dps mpmath witness verified, 0 static audit findings).

## 2026-11-22T21:58:00Z: applicability review — APPLIES

Owner instruction 2026-11-22 ("reviewed for applicability ... critical analysis"). Checked against docs/coordination/owner-rulings.md on origin/main, git log since the bean's last update, and the state of every PR it cites. Algebrization barrier, pure complexity theory. #8509 merged but de-vacuified other theorems; it did not touch this barrier.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## Pass-2 Consolidation (2027-01-01, Owner Option B)

Status set to `scrapped` (preserved/merged into `b9cj`). Deprecated with parent `qou-b1je` (P≠NP-in-QOU) per owner Option B (2027-01-01); key technical summary preserved in `b9cj` and `folio/speculative-open-problems/`.

## Moved to Speculative Milestone `qou-spec` (2027-01-01)

Restored to `todo` and separated out of core `b9cj` into dedicated 8th milestone `qou-spec` (*Speculative & Off-Core Open Problems*, mirroring `folio/speculative-open-problems/`) per owner directive.
