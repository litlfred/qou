---
title: 'Cited definitions: Dimofte-Garoufalidis 1.1, 1.2, 2.1 (Neumann-Zagier datum, one-loop invariant, flattening) and Vojta 1.1 (higher derivation)'
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T01:00:00Z
updated_at: 2026-12-28T01:00:00Z
---

Lane R5-N1 (stabilization milestone), thread "Prove cited quantum-group results in Lean". Issue #17388.

Sources: arXiv:1202.6268v2 and arXiv:math/0407113v3.

## Done when
- [ ] each definition in Lean in the form of the source, with the theorem that its two forms agree (equations 2.11 and 2.12; Remark (b) of Vojta), over a commutative ring, without sorry
- [ ] claim records and tags; the audit shows the four claims as proved

2026-12-28: all four compile (`BraidKnotOctonion/OneLoop/Datum.lean`, `MathlibExt/HigherDerivation.lean`); axioms propext, Classical.choice, Quot.sound. Local branch `claude/cited-results-neumann-zagier-datum`, not pushed (a card comes first).
