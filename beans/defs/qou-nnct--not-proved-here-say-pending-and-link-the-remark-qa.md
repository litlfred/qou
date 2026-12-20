---
# qou-nnct
$schema: bean/1.0.0
title: '"Not proved here" → say pending and link the remark (QA Q2): 42 hits'
status: completed
type: task
priority: normal
tags:
    - content
    - needs-owner
created_at: 2026-12-03T13:45:00Z
updated_at: 2026-12-20T16:35:00Z
parent: qou-ufju
---

Owner, 2026-12-01, verbatim: "\"not proved here\" ---> we need to lean formalize all we rest upon, so its more that lean is pending/sorry" and "just say pending and link to rmk/section with explanation". Source: docs/coordination/owner-rulings.md, row 2026-12-01 "Site and paper presentation feedback (screenshots)".

QA class Q2 in folio/pipeline/qa-content-audit.ts: 42 hits (run 2026-12-03). Each becomes "pending" plus a link to the remark or section that explains it, with a Lean statement (sorry + -- Ref:) where one is missing.

## 2026-12-07 — UI milestone thread (session_01Qmmkt8jubMAbobwUnGD4eY)

44 Q2 hits on main e38f299, read line by line and split: (a) 5 cited results → Lean-pending link; (b) 7 inputs (CAL-1, measured, Sargent, AME) → labelled as inputs, no Lean; (c) 32 open hypotheses → "pending" + remark link + Lean sorry. Rules in /mnt/project-files/ui-milestone-2026-12-07/content-proposals.md §D; owner card posted. Not applied.

Owner card 2026-12-07 13:39Z: "Use all three rules" (ruling row in docs/coordination/owner-rulings.md). Wording applied in qou PR #12874 commit d9f6ecf: Q2 44 → 0. One (b) line was reclassified to (c): skein-binding-lagrangian's AME comparison now reads "not compared". Still open here: for each (c) line, a link to the remark that explains it, and a Lean `sorry` carrier (with `-- Ref:`) where the pending statement has none; for (a), Lean carriers for Worpitzky/hook-content (schur-weyl-eightfold), the Kashiwara correction (tau-M-asymptotic-rep-theory-proof) and closure(V²) = 4₁ (rem-vol41-from-connector).

Wording for the original 44 merged with qou PR #12874 (2026-12-07 19:25Z). main's narrative-proof merges added 43 new Q2 hits; those, the remark links and the Lean sorry carriers remain.

## 2026-12-14 — sweep 2
80 new Q2 lines on main (from proof threads since 12-07) rewritten by the owner's three rules in qou PR #14284 (head 7ed7dec); Q2 audit is 0 on that head. Still open: remark links and Lean sorry carriers for the lines that now say "pending".

## 2026-12-20 — done (session_01Qmmkt8jubMAbobwUnGD4eY)
Inventory of 69 unlinked "pending" lines: 41 sit in the explaining remark/conjecture (no change); 7 now link their explaining block (qou PR #15147, merged); 16 have no explaining block and stay "pending" until a proof thread takes each (owner card 2026-12-20 "Merge the 7 links only", owner-rulings row); 3 belong elsewhere (named-choices table, two audit notes). Table: /mnt/project-files/ui-milestone-2026-12-07/nnct-pending-links.md.
