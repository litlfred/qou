---
# qou-j4cz
$schema: bean/1.0.0
title: 'Prove or refute that the Molien-weighted residue functional extracts the high-tower (k >= 4) mass contribution (conj:plancherel-term-7-formulation)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - tracking
created_at: 2026-12-11T14:30:59Z
updated_at: 2026-12-27T00:50:00Z
parent: b9cj
---

Demoted from prop:plancherel-term-7-formulation by the result-completeness drain 2026-12-11 (owner standing rule, verbatim "Yes, standing rule (Recommended)", rule 1). The block defines the curvature-rank-k residue functional with the Molien weight and asserts that the high-tower mass contribution is alpha * sum_{k>=4} Phi_k with alpha = m_e 8G. No theorem states the claim: the lean.ref plancherel_term_7 is a def over abstract blocks with the dim_q^2/[n]! weight, not the Molien weight. Its checkable mathematical content (normalisation and positivity of the Molien weight) rests on the fake-degree identity (steinberg1964).

## Done when

Split the block: (a) a definition of Phi_k with the Molien weight; (b) a proposition, proved in Lean, that the Molien weights are positive for q > 1 and sum to 1 (fake-degree identity, citing steinberg1964 or proved); (c) the extraction claim kept as a conjecture with a precise statement of what "extracts the high-tower contribution" means, with no measured constant in the formal statement.

## Fill-lean 2026-12-11 (qou PR #13688, branch claude/fill-lean-B1-2026-12-11)

Parts (a)+(b) done: prop:molien-weight-probability, Lean QOU.MassTheory.MolienWeightProbability (positivity for q > 1, sum = 1 via molienSum_eq_qFactorial; molienPhi = Phi_k with the Molien weight). (c) restated with an unspecified constant alpha; open: a definition of the high-tower part m^{>=4} independent of Phi.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: mass, binding and molecule conjectures (card G2).

## Owner choice 2026-12-26 08:15Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQMLQXTwXHJDWuKY8jEgVdk8s, option "B: log of the deep-block trace")

Definition: m^{>=4}_tau(x) := log|tau(E_{>=4} x)|, E_{>=4} = sum of the cell-depth idempotents of depth >= 4 (prop:cell-depth-truncation). alpha is forced by rescaling to 1/W_{>=4}; the conjecture becomes deep-block flatness. Worker W12 (thread Fill in Lean for the Vol drain beans).

## 2026-12-26 (qou PR #20090, W12/W13)

Definition B added (def:deep-block-trace-mass, deepTrace_spec). prop:plancherel-term-7-rescaling proved: alpha forced to 1/W_{>=4}; identity fails for one-signed deep values with two deep blocks, so refuted for n>=5. conj:plancherel-term-7-formulation retired to fsh-guts (retired-blocks/mass-habiro-plancherel-2026-12-26) on owner card cmsg_01CLiYvjTLE97k3bqmy2GDQMBLuufrnV6C1jniNANF6p1Z ("Retire it and fix dependents"); dependents fixed. Open: table1 Term 7 prefactor cell (m_e 8G) awaiting owner card cmsg_01CLiYvjTLE97k3bqmy2GDQM4GCenG8gPQV9GfHFMM7spa.

## Completed 2026-12-27

Refuted: definition B and the rescaling proposition (qou PR #20090) show the deep-block identity fails for n >= 5; the conjecture is retired and its dependents fixed. Owner card "Mark it refuted, add caveats" (2026-12-26 21:09Z) applied in PR #20156: the Term 7 prefactor cell is marked refuted, with caveats on conj:gravity-spectral-prefactor (qou-yy58) and conj:binding-scale-catalan (qou-asae). Catalan constant defined by its series in PRs #20182, #20295.
