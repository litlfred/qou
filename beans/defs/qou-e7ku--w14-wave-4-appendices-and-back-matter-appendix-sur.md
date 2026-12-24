---
# qou-e7ku
$schema: bean/1.0.0
title: 'W14 wave 4: appendices and back matter (appendix-surreals, appendix-surreals-archimedean, appendix-knot-periodic-table, appendix-standard-model, appendix-qvalues, appendix-knot-operations, appendix-transfer-matrices, appendix-knot-operations-archimedean, notation, glossary, index-of-definitions)'
status: todo
type: task
priority: normal
tags:
    - voice-audit
    - fourth-wall-lean
created_at: 2026-11-20T17:30:00Z
updated_at: 2026-12-22T13:34:20Z
parent: qou-d4kh
---

Chapters and counts (L1/L2/L3): appendix-surreals 23/45/72; appendix-surreals-archimedean 4/14/15; appendix-knot-periodic-table 4/33/8; appendix-standard-model 13/15/4; appendix-qvalues 4/17/4; appendix-knot-operations 0/5/0; appendix-transfer-matrices 0/0/2; appendix-knot-operations-archimedean 0/0/1; notation 15/76/58; glossary 17/49/12; index-of-definitions 13/7/0. notation and glossary carry owner rulings verbatim: quote them as rulings, do not rewrite the quoted words; index-of-definitions may be generated, check its producer first.

How (house style, set by PRs #8577, #8584, #8588): restate every "the Lean sibling proves X" as X with its mathematical reason; move declaration names, file names and class names to the block's `.ts` `lean` / `authorNotes`; a sentence carrying a real scope caveat ("Lean checks this only through ...", "the class has no instance", "by rfl against the inline value") is RESTATED in mathematical terms (hypothesis not proved / holds by definition / conditional on), never deleted; "we" becomes impersonal without changing meaning; repository paths in prose become link text naming what the file holds. One PR per chapter or small group; run `bun run folio/pipeline/voice-leak-ratchet.ts --shrink` (step 5, PR #8585) and commit the smaller baseline with the drain. Render-QA every math-bearing block. Owner ruling 2026-11-20, #8526 comment 7041693067 (W14 options 3+4).

Counts (W14b stack; re-measure on W14 #8566/#8569 once merged, which already cover part of this) are failing hits of `voice-leak-audit.ts` measured 2026-11-20 on branch `claude/voice-leak-wave-mass-theory-2026-11-20` (main 423c7a0a7 + step-1 link-text fix + mass-theory waves A/B); re-measure before starting.

Created by W14b (https://claude.ai/code/session_01VQDpPc68uEsyxoN3soj6Ws).

Status 2026-12-14 (milestone drain qou-sfms, batch C): bun folio/pipeline/voice-leak-audit.ts on main @ba19585 (2026-12-14). Remaining L1-L3 in this wave's chapters: notation L1 1; every other appendix is at zero. Left todo until those reach zero.


## 2026-12-15 round-3 re-measure (milestone drain slice 03, session https://claude.ai/code/session_01Qmmkt79rT34hnuXQKJKy76)

Category: exposition. Verdict: open; card E (prose changes are owner-gated). Checked against origin/main 13a638a0c2. Ledger: /mnt/project-files/milestone-drain-2026-12-15/r3-slice-03-work/reconcile-new57.tsv.

## 2026-12-22T13:34Z thread "Drain the exposition backlog lane"

2026-12-22 re-measure (exposition lane), voice-leak-audit.ts on main b1a81f4928: the hits have come back since 2026-12-14. Corpus-wide L1 72, L2 254, L3 41 (L1 and L2 name Lean or its declarations in prose; L3 is first person). Largest: mass-theory 22/67/13, introduction 12/62/0, mass-endomorphism 6/27/1, braids-and-knots 9/20/2, appendix-standard-model 6/18/0, molecular-construction 2/17/2, quantum-observable-universes 9/11/5. New prose keeps adding them. Rewording is a content change, so it needs an owner card.
