---
# qou-vhms
$schema: bean/1.0.0
title: 'Toffoli LP stability: derive the Gram matrix from the Markov trace, Hecke *-Gram positivity, exact q_c'
status: completed
type: task
priority: normal
tags:
    - lean
    - formalise-now
created_at: 2026-12-11T21:21:02Z
updated_at: 2026-12-14T23:39:26Z
parent: qou-10v9
---

Block prop:toffoli-lp-stability (information-theory). On 2026-12-11 the spectrum of the convention-D Gram matrix was formalised in the Lean sibling (toffGram_mul_eigP, toffEigQ_mul_eigP, toffGram_radical, toff_quotient_condition_number): explicit eigenbasis, eigenvalues 0, -a, a (x3), b, radical exactly one-dimensional, quotient condition number b/a. Remaining: (1) prove gramMatrixZH(z,h) i j = tr_M(b_i b_j) from an Ocneanu/Markov trace on H_3 (the matrix is currently given by its entries); (2) positivity of the Hecke *-Gram vector S t; (3) the numerical values lambda_min(G(q0)) and kappa_quot(q0) are evaluations at the aether value and belong in a computation remark, not the Lean.

## Fill-lean 2026-12-26 (qou PR #19951, W10)

Items 1-2 done: gramMatrixZH_eq_ocneanuTrace (Gram from the normalised Ocneanu trace on H3, any CommRing); Hecke *-pairing positive for q>1 in all 8 orderings; bundle toffoli_lp_stability_markov_statement. Item 3 (q0 values) stays in rem:toffoli-lp-stability-spectrum. Not proved: signature (5,0,1) of S. R14/R15 pass.
