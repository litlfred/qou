---
# qou-sm3a
title: 'Define the Standard Model by three axioms: Strands, Matter, Generations'
status: in-progress
type: task
priority: high
tags:
    - standard-model
created_at: 2026-12-29T16:40:00Z
updated_at: 2026-12-29T18:20:00Z
parent: qou-x2v3
---

Owner taps 2026-12-29: "Yes, three axioms" (16:04Z), "Yes, and test it for W3" (16:06Z), "Keep W3 as it is" (16:31Z), "Say it in S0" (17:36Z, W has degree three as an open assumption), "Yes, use the short S1" (17:45Z). The first covers opening one PR once the axiom split has landed; the merge is a separate question.

**Branch:** `claude/standard-model-axioms-2026-12-29` (299bc99066), pushed, no PR. It also contains `claude/strands-of-degree-k-2026-12-29` (818ee29c4a). It contains PR #21557 and `claude/independent-strands-split-2026-12-29`.

**Done**
- [x] `def:standard-model` (S0 Strands, S1 Matter, S2 Generations), credits, references
- [x] `def:elementary-strand`, `prop:elementary-strand-force` in Volume I
- [x] `prop:sm-charge`, `prop:sm-anomalies`, `prop:sm-handedness`, `prop:sm-constituents-complete` with Lean
- [x] old definition and assumptions table retired to fsh-guts
- [x] S0 states degree three and "bigger than V"; the hypothesis behind the sixteen states is named
- [x] KG check PASS; independent agreement review of six results recorded

**In progress / next step**
- [x] Short S1 on the page, "bigger than V" gone from S0, S0 says "The crossing of W with itself has two eigenvalues" (owner, 18:11Z, not elliptic). By hand, no Lean: the splitting of the exterior states of a sum, and W* = Λ²W.
- [x] Lean cone of `StandardModelComplete`, `StandardModelCharges`, `TermAddresses`, `StrandsSplitSimple` recompiled on the joined branch.
- [ ] Independent second review of `prop:sm-pair-terms` and `prop:sm-constituents-complete`: their last verdicts are the author's own.
- [ ] After #21557 lands (behind #21542, #21546): merge main, regenerate nodes, indices and references.bib, run `scripts/strangler-ratchet-diff.py --fast`, recompile the Lean cone of `QOU.StandardModel.StandardModelComplete` (not recompiled since the split was joined: `MathlibContrib` was not available), open the PR ready for review.
- [ ] (moved to the thread "Build a model with V, W and L") Lean model with V, W and L together, so that `Axioms` is not vacuous. Idea: comodules of SU_q(2) and SU_q(3) with an integer-graded line. The weight-graded universe is not a model: its doublet has endomorphisms beyond the scalars.

**Waits on:** the PR of `claude/strands-of-degree-k-2026-12-29`; #21557 (behind #21542, #21546); #21559, the independent-strands PR (behind #21515, #21525). All six open at 17:49Z.
