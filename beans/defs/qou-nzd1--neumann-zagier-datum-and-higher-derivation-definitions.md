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

2026-12-28: the batch also has Yekutieli (arXiv:1007.1250) Definition 4.4.12 and Lemma 4.4.13 (`exists_ncard_bad_le`, `QOU/Transcendental/MathlibExt/PiecewiseSmooth/BadIndices.lean`), Geck-Lambropoulou Definition 4.1, Biane Definition 1.3 and Futer-Gueritaud Definition 2.4. Local commit 3d94017d4c, patch in the project files under `cited-results/neumann-zagier-datum`.

Finding: the constants in Yekutieli's proof of Lemma 4.4.13 (a_0 = 2m, a_1 = twice the total length) are too small for small kites; row added to the errata table. `StokesSingularCountAffineAnalytic.lean` quotes a_0 = 2m in its hypothesis (H1). With the corrected constants a_0 = 0 is possible, so the reading of a_0 as a count of segments in that file needs a look by its owner. Not changed here.

The reference key `biane2001` in about ten Lean files has no entry in `folio/references`; the entry is `biane2000`. Not changed here.

2026-12-28: commit 3d94017d4c on local branch `claude/cited-results-neumann-zagier-datum`: 16 ratchets clean against de0ef255ff, paper-preflight pass, KG check pass, nine claims proved in the audit. Decision card open; the pull request waits for the answer.
