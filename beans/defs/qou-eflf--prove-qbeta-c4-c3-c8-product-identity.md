---
# qou-eflf
$schema: bean/1.0.0
title: Prove or refute the product identity c_8 = c_3 c_4 for the Q_beta coefficients for all b (conj:qbeta-c4-from-c3-c8-product-identity)
status: todo
type: task
priority: normal
tags:
    - result-completeness
    - tracking
created_at: 2026-12-11T14:30:45Z
updated_at: 2026-12-14T23:39:05Z
parent: b9cj
---

Demoted from prop:qbeta-c4-from-c3-c8-product-identity by the result-completeness drain 2026-12-11 (owner standing rule, verbatim "Yes, standing rule (Recommended)", rule 1). The proof assumes the closed forms c_4 = c_3 b^4 (conj:qbeta-c-k-closed-forms, a conjecture) and c_8 = c_3^2 b^4, under which the identity is a tautology; the Lean c4_eq_c8_div_c3_at_silver only checks (-2)(-49/32) = 49/16 and does not define the coefficients.

## Done when

Lean definitions of c_3, c_4, c_8 as functions of b from the Q_beta expansion and a Lean proof of c_8 = c_3 c_4 for all b (this likely follows once conj:qbeta-c-k-closed-forms is proved); or a counterexample and retirement to fsh-guts with the owner consent.
