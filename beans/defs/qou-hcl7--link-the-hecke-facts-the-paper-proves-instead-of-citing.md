---
# qou-hcl7
$schema: bean/1.0.0
title: 'Link the Hecke-algebra facts the paper proves instead of citing them (#17937)'
status: completed
type: task
priority: normal
created_at: 2026-12-23T02:40:16Z
updated_at: 2026-12-23T08:55:00Z
parent: qou-59vq
---

Issue #17937. Branch `claude/hecke-citations-linked`, on top of `claude/hecke-semisimple-criterion` (qou-w9sc). Thread "Drain the exposition backlog lane".

Whole statements in one Lean theorem: `centre_cocentre_descent`, `row_cap_arithmetic`, `twist_block_constraints`, `baryon_octet_decomposition`; `shell_schur_weyl_self_duality` without the assumed step.

## Done when

- the pull request is merged.

## Left over, for whoever is next

- `mass-theory/crystal-r-matrix-sub-lemma`: statement and proof say that each (mu, nu)-block of the Littlewood-Richardson decomposition is spanned by seminormal vectors v_T. False when the second factor has two or more strands: for n1 = 1, n2 = 2, lambda = (2,1), sigma_2 is not diagonal in the basis v_T.
- `observations/diagrammatic-double-magic-lr-fusion-context.md`: it says the content sum is additive along Littlewood-Richardson fusion and that the product of self-conjugate partitions has only self-conjugate terms. Both are false: (1)(1) = (2) + (1,1), with content sums 1 and -1. The conjecture that it explains needs a second look.
- `mass-endomorphism/categorical-neutrality-saturated-shells`: no partition of 2 has content sum zero, so at n = 2 the conjecture forces Phi_2 = 0. Whether 2 stays in its range is the owner's decision. The interpretation also says that checks at k = 3, ..., 10 confirm n = 2 and n = 20.
- Still cited as steps: the branching rule in `knot-factor-spectral-derivation-proof` Step 3 (it stands before the seminormal block; `thm:jones-markov-trace` could serve), the per-cell weight formula for every z in `wedderburn-bratteli-recursion-full-proof`, the T_w basis theorem in `mass-element-nf-proof`, the hook-content formula in `schur-weyl-eightfold`, and infinitely many torus links in `knot-particle-correspondence` (linking numbers of T(2,2m) suffice).

Merged in PR #18064 (8c1b1f821e), 2026-12-23.
