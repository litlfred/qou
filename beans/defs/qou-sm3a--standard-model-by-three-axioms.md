---
# qou-sm3a
title: 'Define the Standard Model by three axioms: Strands, Matter, Generations'
status: in-progress
type: task
priority: high
tags:
    - standard-model
created_at: 2026-12-29T16:40:00Z
updated_at: 2026-12-29T16:40:00Z
parent: qou-x2v3
---

Owner taps 2026-12-29: "Yes, three axioms" (16:04Z), "Yes, and test it for W3" (16:06Z), "Keep W3 as it is" (16:31Z). The first covers opening one PR once the axiom split has landed; the merge is a separate question.

**Branch:** `claude/standard-model-axioms-2026-12-29` (8a5c81a04c), pushed, no PR. It contains PR #21557 and `claude/independent-strands-split-2026-12-29`.

**Done**
- [x] `def:standard-model` (S0 Strands, S1 Matter, S2 Generations), credits, references
- [x] `def:elementary-strand`, `prop:elementary-strand-force` in Volume I
- [x] `prop:sm-charge`, `prop:sm-anomalies`, `prop:sm-handedness`, `prop:sm-constituents-complete` with Lean
- [x] old definition and assumptions table retired to fsh-guts
- [x] KG check PASS; independent agreement review of six results recorded

**In progress / next step**
- [ ] After #21557 lands (behind #21542, #21546): merge main, regenerate nodes, indices and references.bib, run `scripts/strangler-ratchet-diff.py --fast`, recompile the Lean cone of `QOU.StandardModel.StandardModelComplete` (not recompiled since the split was joined: `MathlibContrib` was not available), open the PR ready for review.
- [ ] Lean model with V, W and L together, so that `Axioms` is not vacuous. Idea: comodules of SU_q(2) and SU_q(3) with an integer-graded line. The weight-graded universe is not a model: its doublet has endomorphisms beyond the scalars.

**Waits on:** #21557; the PR of the independent-strands branch.
