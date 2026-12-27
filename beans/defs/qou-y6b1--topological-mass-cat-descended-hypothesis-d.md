---
# qou-y6b1
title: Derive hypothesis (D) of lem:topological-mass-cat-descended and the mass reading of the descended trace
status: in-progress
type: task
priority: normal
tags:
    - result-completeness
    - mass-endomorphism
    - descent
created_at: 2026-12-11T21:00:00Z
updated_at: 2026-12-27T08:03:56Z
parent: qou-mfx1
---

Result-completeness drain (other chapters, round two, worker oth4), 2026-12-11 (owner standing rule 2026-12-11, rules 2 and 3). lem:topological-mass-cat-descended is narrowed to the trace identity tr(tau_n(alpha)) = tr_n(d_{n+1}(alpha)) (Lean cat_descended_trace_eq) and, under the stated hypothesis (D) d_{n+1}(alpha) = alpha_0, tr(tau_n(alpha)) = tr_n(alpha_0) (cat_descended_trace_eq_of_descent). The old claim ||tr(tau_n(alpha))|| = m(rho_0) moved to rem:topological-mass-cat-descended-mass-reading. Open: (D) needs compression by r_n, l_n to commute with (int_A tensor id) o Delta; and def:mass-identity defines m(rho_0) = int_A o Psi o rho_0 in R with no trace or norm.

## Done when

A proof of (D) from the definition of the base-level descent, and a precise statement relating int_A o Psi o rho_0 to tr_n(alpha_0) (after a transcription into a normed ring), with Lean; or a counterexample.



2026-12-11: the content block now cites this work item as its tracking work item (owner card "Apply all", worker R1).



## 2026-12-27 08:04Z claimed
Claimed by 'Derive shell closures and magic numbers'.
