---
# qou-sm3a
title: 'Define the Standard Model by three axioms: Strands, Matter, Generations'
status: in-progress
type: task
priority: high
tags:
    - standard-model
created_at: 2026-12-29T16:40:00Z
updated_at: 2026-12-29T17:50:00Z
parent: qou-x2v3
---

Owner taps 2026-12-29: "Yes, three axioms" (16:04Z), "Yes, and test it for W3" (16:06Z), "Keep W3 as it is" (16:31Z), "Say it in S0" (17:36Z, W has degree three as an open assumption), "Yes, use the short S1" (17:45Z). The first covers opening one PR once the axiom split has landed; the merge is a separate question.

**Branch:** `claude/standard-model-axioms-2026-12-29` (11b28e47d7), pushed, no PR. It contains PR #21557 and `claude/independent-strands-split-2026-12-29`.

**Done**
- [x] `def:standard-model` (S0 Strands, S1 Matter, S2 Generations), credits, references
- [x] `def:elementary-strand`, `prop:elementary-strand-force` in Volume I
- [x] `prop:sm-charge`, `prop:sm-anomalies`, `prop:sm-handedness`, `prop:sm-constituents-complete` with Lean
- [x] old definition and assumptions table retired to fsh-guts
- [x] S0 states degree three and "bigger than V"; the hypothesis behind the sixteen states is named
- [x] KG check PASS; independent agreement review of six results recorded

**In progress / next step**
- [ ] Short S1: "the left-handed matter of one generation is the even part of Λ(W ⊕ V), and the odd part is its antiparticles", with the list Λ^i W ⊗ Λ^j V as a result below it. Waits on the Volume I definition of Λ(X ⊕ Y) and its splitting, from the thread "Build a general theory of degree k strands". Ruling recorded, page not yet changed. With it: say that W* on the V ⊕ W* pages is the W of S1, and reconcile the scope of `prop:even-strand-generation` ("not the antiparticle map").
- [ ] Independent second review of `prop:sm-pair-terms` and `prop:sm-constituents-complete`: their last verdicts are the author's own.
- [ ] After #21557 lands (behind #21542, #21546): merge main, regenerate nodes, indices and references.bib, run `scripts/strangler-ratchet-diff.py --fast`, recompile the Lean cone of `QOU.StandardModel.StandardModelComplete` (not recompiled since the split was joined: `MathlibContrib` was not available), open the PR ready for review.
- [ ] Lean model with V, W and L together, so that `Axioms` is not vacuous. Idea: comodules of SU_q(2) and SU_q(3) with an integer-graded line. The weight-graded universe is not a model: its doublet has endomorphisms beyond the scalars.

**Waits on:** #21557 (behind #21542, #21546); #21559, the independent-strands PR (behind #21515, #21525). All six open at 17:49Z.
