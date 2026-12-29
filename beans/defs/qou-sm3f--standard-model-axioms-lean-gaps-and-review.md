---
# qou-sm3f
title: 'Standard Model axioms: what is not in Lean, and two results without independent review'
status: todo
type: task
priority: normal
tags:
    - standard-model
created_at: 2026-12-29T20:20:00Z
updated_at: 2026-12-29T20:20:00Z
parent: qou-x2v3
---

Left open by qou-sm3a. The definition (`def:standard-model`, axioms S0, S1, S2) is in `main` with [PR #21578](https://github.com/litlfred/qou/pull/21578). Nobody is working on these items.

- [ ] Independent review of `prop:sm-pair-terms` and `prop:sm-constituents-complete` against their Lean. The last agreement verdicts are the authoring agent's own.
- [ ] The Lean `Axioms` structure (`QOU/StandardModel/StandardModelComplete.lean`) states one generation and the split list. It does not state the two-eigenvalue clause of S0, nor S2 (three generations).
- [ ] A Lean model with V, W and L together, so that `Axioms` is known not to be vacuous. Idea: comodules of SU_q(2) and SU_q(3) with an integer-graded line. The weight-graded universe is not a model of S0: its doublet has endomorphisms beyond the scalars.
- [ ] By hand, not in Lean: three letters follow from degree three under N0 and N2.
- [ ] That W is not elliptic over the complex numbers uses Ohn, arXiv math/0210244, Theorem B. Its first step is marked on the page as not proved.

Not an open item: an axiom S3 for hadrons. The owner chose "Keep it in N26, not an axiom" (2026-12-29 19:36Z). In row N26 (#21562) it is still to be said which strands the full turns act on: on W alone the baryon commutator is the identity on the third exterior power of W.
