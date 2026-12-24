---
# qou-iicg
$schema: bean/1.0.0
title: Formalise in Lean D_{w0}(lambda) = s_lambda and its tableau expansion at the principal specialisation (prop:demazure-fiber-markov-trace, cited fulton-harris1991/macdonald1995)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-11T17:00:00Z
updated_at: 2026-12-22T22:28:55Z
parent: qou-rtxm
---

prop:demazure-fiber-markov-trace (folio/quantum-observable-universe/mass-theory/demazure-fiber-markov-trace.ts) asserts that D_{w0}(lambda) is non-zero for q > 0. The current lean.ref is QOU.BraidsAndKnots.demazure_trace_at_w0_eq_y_of_ssyt_sum (fix round 3, commit 8d83aeb8c; it replaced demazure_at_w0_equals_y_lambda_of_tableau_sum and demazure_at_w0_equals_y_lambda_of_ssyt_sum, which worked under the DemazureModel class). It takes D, w0 and y_lambda as explicit arguments with no class, proves the non-emptiness of the tableau set from l(lambda) <= n (Mathlib highestWeight), and derives the non-vanishing (and the saturation T^Dem(lambda; w0) = y_lambda) from the hypothesis hD that D_{w0}(lambda), at x_i -> q^{i-1}, is a sum of powers of q over a finite set containing every semistandard tableau of the shape with entries < n. That hypothesis is the cited classical input: the Demazure character at the longest element is the character of V(lambda) (argued in Step 1 of the proof), which is the Schur polynomial (fulton-harris1991 Thm. 6.3 for the character of S_lambda C^n; the identification of S_lambda C^n as the irreducible of highest weight lambda is cited to fulton-harris1991 with no theorem number) and s_lambda is the sum over semistandard tableaux of shape lambda with entries in {1..n} (macdonald1995, I (5.12)); the set is non-empty when l(lambda) <= n. Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Found in the fix round of the Vol III-VI result-completeness drain (PR #13507).

## Locators to check

The fulton-harris1991 locators have not been checked against the book (it is not in library/, and its reference record lists no contents). Check that Thm. 6.3 gives the character of S_lambda C^n as s_lambda, and find the locator for S_lambda C^n being the irreducible GL_n-module of highest weight lambda (reviewer recollection, unverified: Lecture 15, around Prop. 15.15), then add it to demazure-fiber-markov-trace-proof.md and the .lean header. macdonald1995 I (5.12) and I.3 Ex. 1 are likewise unverified against the book. Noted by independent review r4-vol4a, 2026-12-11.

## Done when

A Lean definition of the Demazure character D_w(lambda) by Demazure operators on MvPolynomial (Fin n) Z, a theorem that D_{w0}(lambda) equals the tableau generating function over SSYT(lambda, n), so that the hypothesis hD of demazure_trace_at_w0_eq_y_of_ssyt_sum is discharged (with D the Lean Demazure character and e the entry sum), optionally also an instance of DemazureModel; lean.ref repointed to the unconditional theorem. The fulton-harris1991 locators above are checked against the book.

## Fill-lean 2026-12-11 (qou PR #13687, branch claude/fill-lean-A-2026-12-11)

RESEARCH: Mathlib has no Schur polynomials, Demazure or divided-difference operators. Route: D_w on MvPolynomial (Fin n) Z, bialternant a_{lambda+delta}/a_delta matched to the tableau sum (LGV or Jacobi-Trudi). Multi-week. Locator lead for Fulton-Harris Prop 15.15: Grinberg note FH1515 (secondary support only).


## 2026-12-22, backlog lane 2 (evening)

Claimed by backlog lane 2. First step: isobaric divided differences on MvPolynomial and the tableau sum at w0.


## 2026-12-22, backlog lane 2 (evening)

Proved: Demazure.fiber_trace (HeckeTemperleyLieb/DemazureFiberTrace.lean) on DemazureCharacter.lean and MathlibExt/DemazureOperator.lean. Demazure operators on MvPolynomial (Fin (n+1)) Z, braid relations, independence of the reduced word (Matsumoto), Weyl character formula at w0, and the sum over semistandard tableaux; axioms propext, Classical.choice, Quot.sound. Text of prop:demazure-fiber-markov-trace updated; fulton-harris1991 is no longer cited there, so its locators need no check. Local branch lane2-demazure (31c0a93ee7), waiting for the owner card.


## 2026-12-22, backlog lane 2 (evening)

PR 17536 merged into main 2026-12-22T22:18Z (b2f27ad6ce). `Demazure.fiber_trace` (HeckeTemperleyLieb/DemazureFiberTrace.lean:54) is on main: Demazure operators on MvPolynomial (Fin (n+1)) Z, the Weyl character formula at w0 and the sum over semistandard tableaux. This is the bean's "Done when"; prop:demazure-fiber-markov-trace points to it. Closed.
