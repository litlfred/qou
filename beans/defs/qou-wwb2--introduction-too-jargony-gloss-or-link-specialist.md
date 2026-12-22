---
# qou-wwb2
$schema: bean/1.0.0
title: 'Introduction too jargony: gloss or link specialist terms (QA Q5)'
status: completed
type: task
priority: normal
tags:
    - content
    - needs-owner
created_at: 2026-12-03T13:45:00Z
updated_at: 2026-12-22T21:15:27Z
parent: qou-ufju
---

Owner, 2026-12-01, verbatim: "way tooo jargony for intro". Source: docs/coordination/owner-rulings.md, row 2026-12-01 "Site and paper presentation feedback (screenshots)".

QA class Q5: 364 hits (run 2026-12-03), most in notation/definition-index.md, which is a reference list rather than an introduction, so the scope of Q5 should be checked first (likely false positives there). For the introduction itself: gloss each term on first use or make it a :refterm. Wording goes to the owner.

2026-12-03 (session_0151ZZJy). Audit tuned in qou PR https://github.com/litlfred/qou/pull/10981 (issue #10980): blocks declaring indexType are no longer treated as introductions for Q5. Q5 goes 364 -> 347, and definition-index 17 -> 0. CORRECTION to the body above: the definition index was 17 of 364 hits, not most of them. The other 347 are in about 158 chapter and section intro blocks (e.g. transfer-matrix-mass-intro 9, mass-endomorphism-opener-intro 9). The baseline is not shrunk in that PR. Still open: the introduction wording is the owner's. Further audit scope is also an owner choice: limit Q5 to the Introduction chapter, or skip terms defined earlier in reading order.

## 2026-12-14
Owner card "Apply all as drafted": Introduction chapter done in qou PR #14381 (merged 21:02Z). Q5 in the Introduction 28 -> 9 (the 9 are glossed in words). Next round: chapter and section intro blocks (~450 hits), wording to the owner.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22T17:04Z thread "Drain the exposition backlog lane"

Claimed by thread "Drain the exposition backlog lane" (issue comments and drafts there). Wording goes to the owner on a card before any pull request.

## 2026-12-22T17:13Z thread "Drain the exposition backlog lane"

## 2026-12-22 drafts ready, waiting for the owner
Drafts are in /mnt/project-files/exposition-lane/intro-wording/ (`intro-wording.patch` against main 893b683db6, `intro-wording.md` before/after list, `draft-blocks.md`). One card in thread "Drain the exposition backlog lane" asks about both this bean and its pair (qou-wwb2 wording, qou-j0w1 three blocks). Q5 with the draft applied: 1 hit left, a person's name (Kashaev) in finite-fields-intro. No pull request before the answer.

## 2026-12-22T18:49Z thread "Drain the exposition backlog lane"

2026-12-22 18:50Z: PR #17492 (head cb0d5beca7) is open, draft. Main rewrote four of the introductions today; merged in, main's sentences kept. KG check passes on this head; preflight and ratchets are being re-run. Overlaps #17362, #17366 and #17370: only `predicted-spectra/chebyshev-intershell-torus-operators-intro.md` conflicts, with #17370, to resolve when that lands. The merge waits for an owner card.

## 2026-12-22T21:15Z thread "Drain the exposition backlog lane"

PR #17492 merged 2026-12-22 21:11Z (owner card tap "Merge both", 20:13Z). On main at 9dea23a107 the Q5 audit finds 1 hit, the surname Kashaev in `models-of-qous/finite-fields-intro.md`, which is not jargon. Issue #17478 is closed.
