---
# qou-1eiy
$schema: bean/1.0.0
title: Formalise bozejko-speicher1991 in Lean (prop:q-gaussian-obstruction-at-q0, provedIn)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - provedin-citation
created_at: 2026-12-11T14:40:00Z
updated_at: 2026-12-22T18:35:35Z
parent: qou-pcit
---

`prop:q-gaussian-obstruction-at-q0` (`folio/quantum-observable-universe/quantum-observable-universes/q-gaussian-obstruction-at-q0.ts`) is provedIn **bozejko-speicher1991**: Thm. 1–2 (Fock-space positivity of the q-commutation relations holds iff −1 ≤ q ≤ 1; Touchard crossing moments and q-Hermite three-term Jacobi coefficients [k]_q; Hamburger Hankel criterion in simon1998).

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `qou:QOU.MassTheory.qGaussianObstructionAtQ0`
- Block caveat: The Lean declaration qGaussianObstructionAtQ0 proves that for $q > 1$ a sequence bounded below by $q^{m(m-1)/2}$ is unbounded; the lower bound on the crossing moments, the positivity of the Hankel determinants and the non-existence of the $q$-Fock construction are not formalised.

## Done when

Lean proves the statement bozejko-speicher1991 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.


## 2026-12-22, backlog lane 2 (evening)

Claimed by backlog lane 2 (evening). Plan: the crossing moments expand in q-Hermite polynomials over any commutative ring; for q > 1 an explicit measure (hyperbolic sine of a Gaussian) has these moments, so no Hamburger theorem is needed; no such measure has a finite moment-generating function; no two-mode q-Fock representation exists.


## 2026-12-22, backlog lane 2 (evening)

Proved in Lean, whole statement, nothing cited any more: BraidKnotOctonion/QGaussianObstruction.lean, q_gaussian_obstruction (no two-mode q-Fock vacuum for q > 1; growth; Hankel determinants = prod [k]^(n-k); an explicit probability measure, 2 sinh(xi)/sqrt(q-1) with xi a symmetric mixture of two Gaussians; no exponential moment for any such measure). Combinatorics over any commutative ring in MathlibExt/CrossingMoments.lean and CrossingMomentHankel.lean. Axioms propext, Classical.choice, Quot.sound. New written proof. Statement corrected: two or more modes, since the one-mode q-Fock form is positive for q > 1. On branch lane2-markov-weights, stays in progress until merged.


## 2026-12-22, backlog lane 2 (evening)

Correction: the Lean style check (strangler) had failed on the first version (8 findings: analysis outside QOU/Transcendental, field class). Reorganised at e154687dcb: algebra over any commutative ring in MathlibExt/CrossingMomentAlgebra.lean, one analytic statement per file under QOU/Transcendental/BraidKnotOctonion/QGaussianObstruction/. Same theorem name and statement; axioms propext, Classical.choice, Quot.sound.


## 2026-12-22, backlog lane 2 (evening)

PR 17382 merged into main at 2026-12-22T18:32:48Z (54dfa23a97). On main, `lean.ref` of prop:q-gaussian-obstruction-at-q0 is `BraidKnotOctonion.QGaussian.q_gaussian_obstruction`, validation leanok: sorry-free, axioms propext, Classical.choice, Quot.sound. Closed.
