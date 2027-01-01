---
# qou-qfnb
$schema: bean/1.0.0
title: Prove the remaining H5/H6 characters are non-negative in the B10 reading-3 window, and the (3,1) failure of the reverse word exactly
status: completed
type: task
priority: normal
tags:
    - lean-formalisation
created_at: 2026-12-27T01:56:17Z
updated_at: 2026-12-27T04:52:03Z
parent: qou-5vkl
---

Follow-up to qou-prsx. Prove that every other character of B10 and its reverse is non-negative inside the window [threshold, first failure root], and turn the reverse word's (3,1)-character failure near q ≈ 1.4267, now numeric only, into an exact root with a rational bracket. Work over a commutative ring with q·qi = 1, using exact arithmetic only.

Claimed 2026-12-27 01:57Z by 'Derive shell closures and magic numbers'.



## 2026-12-27 03:35Z proved
On branch claude/project-thread-elq49c (head 1dcdd19965); not a PR yet. For q ≥ 1, over any strictly ordered commutative ring with q·qi = 1 and z(q²+1) = q³, all fifteen two-row characters are non-negative exactly on a window. For B10 it runs from the (3,3) root in (1.107134, 1.107135) to the (5) root in (1.587885, 1.587886). For the reverse it runs from the (3,2) root in (1.104127, 1.104128) to the (3,1) root in (1.426743, 1.426744). The theorems are b10_reading3_iff and b10rev_reading3_iff in QOU/Nuclear/BondWordB10Window.lean. The owner card for the PR and the admission of two files is pending.



## 2026-12-27 04:52Z closed
litlfred/qou#20409 merged at 04:29:59Z.
