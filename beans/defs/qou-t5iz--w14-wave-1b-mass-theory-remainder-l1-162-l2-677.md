---
# qou-t5iz
$schema: bean/1.0.0
title: 'W14 wave 1b: mass-theory remainder (L1 162, L2 677)'
status: todo
type: task
priority: normal
tags:
    - compute-accuracy
    - voice-audit
    - fourth-wall-lean
created_at: 2026-11-20T17:30:00Z
updated_at: 2026-12-22T13:34:20Z
parent: qou-d4kh
---

Remaining `mass-theory` hits after waves A/B (PR #8588): L1 162 (mostly "the Lean sibling proves ..." sentences), L2 677 (declaration names 377-ish, FQNs, repository paths, block-ids whose link text step 1 skipped). Heaviest blocks: algebraic-geometric-dilog-equivalence, hecke-monodromy-step-two (prose outside the restated section), h3-frobenius-casimir-markov-trace-proof, order-of-magnitude-screen-proof, typed-b3-sub-braid-extraction, isospin-mass-split-em-localisation, hecke-radical-is-temperley-lieb, cellular-depth-filtration-proof, plancherel-term-7-formulation, canonical-trace-factorises-over-chain.

How (house style, set by PRs #8577, #8584, #8588): restate every "the Lean sibling proves X" as X with its mathematical reason; move declaration names, file names and class names to the block's `.ts` `lean` / `authorNotes`; a sentence carrying a real scope caveat ("Lean checks this only through ...", "the class has no instance", "by rfl against the inline value") is RESTATED in mathematical terms (hypothesis not proved / holds by definition / conditional on), never deleted; "we" becomes impersonal without changing meaning; repository paths in prose become link text naming what the file holds. One PR per chapter or small group; run `bun run folio/pipeline/voice-leak-ratchet.ts --shrink` (step 5, PR #8585) and commit the smaller baseline with the drain. Render-QA every math-bearing block. Owner ruling 2026-11-20, #8526 comment 7041693067 (W14 options 3+4).

Counts (W14b stack; re-measure on W14 #8566/#8569 once merged, which already cover part of this) are failing hits of `voice-leak-audit.ts` measured 2026-11-20 on branch `claude/voice-leak-wave-mass-theory-2026-11-20` (main 423c7a0a7 + step-1 link-text fix + mass-theory waves A/B); re-measure before starting.

Created by W14b (https://claude.ai/code/session_01VQDpPc68uEsyxoN3soj6Ws).

Status 2026-12-14 (milestone drain qou-sfms, batch C): bun folio/pipeline/voice-leak-audit.ts on main @ba19585 (2026-12-14). Remaining L1-L3 in mass-theory: L1 1 (from 162/677 at filing). Left todo until those reach zero.

## 2026-12-22T13:34Z thread "Drain the exposition backlog lane"

2026-12-22 re-measure (exposition lane), voice-leak-audit.ts on main b1a81f4928: the hits have come back since 2026-12-14. Corpus-wide L1 72, L2 254, L3 41 (L1 and L2 name Lean or its declarations in prose; L3 is first person). Largest: mass-theory 22/67/13, introduction 12/62/0, mass-endomorphism 6/27/1, braids-and-knots 9/20/2, appendix-standard-model 6/18/0, molecular-construction 2/17/2, quantum-observable-universes 9/11/5. New prose keeps adding them. Rewording is a content change, so it needs an owner card.
