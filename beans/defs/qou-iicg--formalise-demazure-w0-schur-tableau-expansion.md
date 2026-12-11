---
# qou-iicg
$schema: bean/1.0.0
title: 'Formalise in Lean D_{w0}(lambda) = s_lambda and its tableau expansion at the principal specialisation (prop:demazure-fiber-markov-trace, cited macdonald1995/kashiwara1991)'
status: todo
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-11T17:00:00Z
updated_at: 2026-12-11T17:00:00Z
---

prop:demazure-fiber-markov-trace (folio/quantum-observable-universe/mass-theory/demazure-fiber-markov-trace.ts) asserts that D_{w0}(lambda) is non-zero for q > 0. The Lean QOU.BraidsAndKnots.demazure_at_w0_equals_y_lambda_of_tableau_sum derives the non-vanishing (and the saturation T^Dem(lambda; w0) = y_lambda) from the hypothesis hD that D_{w0}(lambda), at x_i -> q^{i-1}, is a sum of powers of q over a non-empty finite set. That hypothesis is the cited classical input: the Demazure character at the longest element is the Schur polynomial (kashiwara1991; Demazure character formula) and s_lambda is the sum over semistandard tableaux of shape lambda with entries in {1..n} (macdonald1995, I (5.12)); the set is non-empty when l(lambda) <= n. Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Found in the fix round of the Vol III-VI result-completeness drain (PR #13507).

## Done when

A Lean definition of the Demazure character D_w(lambda) by Demazure operators on MvPolynomial (Fin n) Z, a theorem that D_{w0}(lambda) equals the tableau generating function over SSYT(lambda, n), and an instance of DemazureModel built from it, so that schur_nonzero and hD are discharged; lean.ref repointed.
