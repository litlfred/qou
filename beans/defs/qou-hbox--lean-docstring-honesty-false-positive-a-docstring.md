---
# qou-hbox
$schema: bean/1.0.0
title: 'lean-docstring-honesty false positive: a docstring that DENIES carrying a sorry is flagged as claiming one (descent-lemma.lean:103, not_descentSurjective_diagonal)'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-09-16T02:43:56Z
updated_at: 2026-12-15T15:48:11Z
parent: qou-6qbv
---

Found by the 2026-09-16 merge pass (#7429's sidecar refresh ran the criterion on descent-lemma for the first time). folio/quantum-observable-universe/lifting-and-descent/descent-lemma.qa.json now carries lean-docstring-honesty: fail (severity major, script qa-checkers-extended.ts) with evidence 'descent-lemma.lean:109 not_descentSurjective_diagonal: the docstring says it carries a sorry or is axiomatised, but the body contains neither'. Measured 2026-09-16: the docstring (lines 103-108) reads '**The claim is refutable at a concrete algebra map**, which is why it is named rather than carried as a sorry' — a NEGATION — and the body is a complete proof (intro/obtain/omega; grep finds no sorry or axiom in the file). So the verdict is wrong: the checker keys on the token 'sorry' in a docstring without reading the negation. Fix belongs at the checker (folio-assistant, qa-checkers-extended.ts: require an affirmative 'carries a sorry' / 'sorry-free' grammar, or exempt negated mentions), not at the docstring; rewording the docstring to dodge the token would be making a red run green by changing the evidence. Until then the sidecar carries a false fail on main. Not fixed here (ask-first; other repo). Reported by the merge-coordinator agent, verified by hand this session.

## Round 68 Progress
- Addressed in PR litlfred/qou#8436 (`2d8b265bb4efb67d3e22c86c7d7605f3f1bb60ad`): de-vacuified with non-tautological substantive theorems, 0 sorry/axiom, 0 static audit findings, and 80-dps 2-commit witness.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.



## 2026-12-15 — fix at the checker (milestone drain round 2)
Still failing on main 129211883: the docstring reads 'named rather than carried as a `sorry`', and NEGATED_HONESTY_CLAIM matched 'rather than a sorry' only. Fixed in folio-assistant-sci PR #305 (issue #304): the negation now also covers 'rather than carried/kept/left/stated as a sorry', with a regression test; the real file goes from fail to pass. Close when #305 merges and qou re-pins sci.


## 2026-12-15 re-measure on main 088284e8f4 (T3-honesty drain, manager call; thread 'Pinpoint outstanding decay, binding and mass errors')
Held: waits on folio-assistant-sci PR #305 (per the lattice-CLT thread); close when that merges.

Corpus-wide on that commit (comments stripped, .lake excluded): 0 `axiom` declarations, 0 `sorry` in folio/quantum-observable-universe (real-sorry-scan: 7, all in the FothLeitner2003/Leitner2005 library folios); lean-self-assuming-audit 39 candidates (6 class-field, 1 conjunction, 32 rewrite-by-own-hypotheses); lean-vacuous-theorem-scan 0; lean-vacuous-existential-audit 0.

- 2026-12-15 15:47Z (round 3 slice 04, carriers thread, relayed by manager):
- qou-hbox: Can be completed. On main, checkDocstringHonesty (folio-assistant-sci/pipeline/qa-checkers-vacuity.ts, using NEGATED_HONESTY_CLAIM) returns {result: n/a, hits: []} on lifting-and-descent/descent-lemma.lean.
