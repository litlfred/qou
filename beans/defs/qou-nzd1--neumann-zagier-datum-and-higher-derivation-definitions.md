---
# qou-nzd1
$schema: bean/1.0.0
title: 'Cited definitions: Dimofte-Garoufalidis 1.1, 1.2, 2.1 (Neumann-Zagier datum, one-loop invariant, flattening) and Vojta 1.1 (higher derivation)'
status: completed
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

2026-12-28: check of hypothesis (H1) in `QOU/Transcendental/MassTheory/StokesSingularCountAffineAnalytic.lean`
(main 70a89288a8, nothing changed). The constants it quotes (`a0 = 2m`, `a1 = 2 sum len Z_j`) fail for small kites; correct are
`a0 = 0`, `a1 = 3l`. (H1) also draws a lower bound on the bad-index count from an upper-bound constant, which does not follow:
`alpha = |x| dy` with kites meeting along `x = 0` has no bad index. `stokes_canonical_not_surfaceTerm` assumes `9A + 1 <= sing A`
for an arbitrary function, so it stays true; no other declaration uses it and no paper page states (H1). The corrected wording
is on a decision card for the owner; it touches comments in three Lean files and dated notes in three audits.

2026-12-28: PR #21120, head 02738992df, handed to the merge steward (DR-3409). The owner also approved the (H1) correction (card tap 01:26:00Z); it follows as its own PR.

2026-12-28: (H1) correction is PR #21127, head 0f2e5433ad (DR-3410), handed to the merge steward, to merge after #21120.

2026-12-28: closed. PR #21120 merged 01:51:43Z (084c6b2e2b): `exists_ncard_bad_le` (Yekutieli, Lemma 4.4.13) and the eight definitions are on main, listed as proved by the cited-result audit, standard axioms only. PR #21127 merged 02:14:08Z (934e1cacc0): (H1) corrected. Left open, not part of this bean: the reference key `biane2001` in about ten Lean files has no bibliography entry (the entry is `biane2000`).
