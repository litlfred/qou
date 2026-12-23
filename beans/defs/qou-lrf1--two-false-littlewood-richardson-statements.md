---
# qou-lrf1
$schema: bean/1.0.0
title: Correct two false Littlewood-Richardson statements, and settle n = 2 in the neutrality conjecture
status: todo
type: task
priority: normal
parent: qou-59vq
created_at: 2026-12-23T08:55:00Z
updated_at: 2026-12-23T08:55:00Z
---

Left over from qou-hcl7.

- `crystal-r-matrix-sub-lemma`: statement and proof say that each (mu, nu)-block of the Littlewood-Richardson decomposition is spanned by seminormal vectors v_T. False when the second factor has two or more strands: for n1 = 1, n2 = 2, lambda = (2,1), sigma_2 is not diagonal in the basis v_T.
- `observations/diagrammatic-double-magic-lr-fusion-context.md`: content sums are not additive along fusion, and a product of self-conjugate partitions has other terms too: (1)(1) = (2) + (1,1), content sums 1 and -1.
- `mass-endomorphism/categorical-neutrality-saturated-shells`: no partition of 2 has content sum zero, so at n = 2 the conjecture forces Phi_2 = 0. Whether 2 stays in its range is the owner's decision.

## Done when

The statements are corrected on main (needs the owner's card).
