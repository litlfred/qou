---
# qou-8nrb
$schema: bean/1.0.0
title: 'Prove transfer-matrix level independence (conj:transfer-matrix-level-independence)'
status: todo
type: task
parent: b9cj
priority: normal
tags:
    - result-completeness
    - tracking
created_at: 2026-12-11T14:32:11Z
updated_at: 2026-12-15T16:00:00Z
---

Restated from prop:transfer-matrix-level-independence under the result-completeness standing rule (1) (owner 2026-12-11). The Lean transfer_matrix_level_independence_of_derived only rewrites a structure field (equal constituent lists give equal folds). Open: part 1, the product of constituent traced volumes equals tr_M of the composite for generator-monotone words (compare thm:markov-trace-factorization, Lean tr_chainWord); part 2, path independence of the writhe-normalised trace; part 3, well-definedness on isotopy classes via Markov's theorem. Argument: rem:transfer-matrix-level-independence-argument.

## Done when

Part 1 proved in Lean from tr_chainWord plus trace cyclicity; parts 2–3 proved in Lean (normalised Ocneanu trace invariant under both Markov moves) or cited with provedIn and a formalisation bean; then restate as a proposition.

## Filed 2026-12-15

Filed under milestone b9cj (Open conjectures (formal mathematics) (a prove-or-refute item)) in the round-3 unfiled sweep (thread "Drain figure and chore backlogs").
