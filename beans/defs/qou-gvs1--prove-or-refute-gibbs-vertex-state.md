---
# qou-gvs1
$schema: bean/1.0.0
title: 'Prove or refute that the vertex state is the Gibbs state of K on two doublet legs (conj:gibbs-vertex-state)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - tracking
created_at: 2026-12-11T19:40:00Z
updated_at: 2027-01-02T12:06:00Z
parent: b9cj
targets:
    - 'conj:gibbs-vertex-state'
---

Tracking bean for conj:gibbs-vertex-state (PR #12543, Conditional only, nothing wired). Claim: with K = diag(q, q^{-1}) on the doublet, (i) the vertex state is the Gibbs state omega(x) = tr(Kx)/[2], and (ii) the weak vertex is a two-dimensional representation sitting on two doublet legs; the vertex factor is then the uniform-state weight over the Gibbs weight of the occupied leg states. Lean: classes VertexOnExtremalLegs, TwoDoubletLegs, SymmetricBlockVertex, FlatDoubletPremise in QOU/Nuclear/GibbsVertexState.lean (no instance); the surrounding identities (Gibbs weights, KMS forces Gibbs, Haar = Gibbs at q^{-1}, Markov scalar z_D, Hecke relation, extremal ratio (1+o)^{-N}) are proved there, ring-first.

## Done when

The physical dictionary (which leg states the weak vertex occupies, and that its state is the Gibbs state of K) is derived from the categorical axioms, an instance of VertexOnExtremalLegs is given and the conjecture promoted; or a reading of the vertex that contradicts it is proved and the conjecture retired to fsh-guts with the owner's consent. The flat-limit premise (fibre dimension 2) is part of the same question.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: structural carriers and constructions (card G2).

## 2027-01-02 — PR 22809
Owner card tap 09:58Z, "Yes, all nine pages". In https://github.com/litlfred/qou/pull/22809: relabelled as a definition that records two choices of the model. Close this bean when the PR merges.

PR 22809 merged 2027-01-02 12:05Z (b668d77fda). Done.
