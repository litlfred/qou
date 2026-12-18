---
# qou-fl4r
$schema: bean/1.0.0
title: Formalise in Lean the corrected Foth–Leitner Lemma 3.6 (rank 0, 4 or ≥ 6; 4 iff decomposable)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-15T17:45:00Z
updated_at: 2026-12-15T18:40:00Z
---

Block `prop:fl-rank-corrected` (folio/fothleitner2003-quaternionic-flags/quatrisson-structures/fl-rank-corrected.ts) is proved in the narrative but has no Lean; PR litlfred/qou#14933 is held until it does (owner card 2026-12-15, "Hold 14933 for the Lean"). The examples' Lean `ranks_four_six_seven_occur` moved to `prop:fl-rank-examples` (owner card 2026-12-15, "Do both").

## Done when

A Lean theorem in `FothLeitner2003/RankCorrected.lean` (any field, no sorry, lean-direct exit 0 with `-DautoImplicit=false`) proves for a nonzero 4-vector ξ: the contraction image W is the smallest subspace carrying ξ, rank 4 iff ξ is decomposable, otherwise rank ≥ 6; `prop:fl-rank-corrected` points its lean.ref at it and an agent `proof-narrative-lean-equiv` pass is recorded.

2026-12-15: claimed by thread "Review the corrected Foth–Leitner rank lemma" on branch claude/project-thread-gbitdp.

2026-12-15: done on branch claude/project-thread-gbitdp: `RankClassification.lemma_3_6_corrected` (no sorry; axioms propext, Classical.choice, Quot.sound); prop:fl-rank-corrected points at it; agreement pass recorded.
