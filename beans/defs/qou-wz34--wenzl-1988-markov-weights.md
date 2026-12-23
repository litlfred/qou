---
# qou-wz34
title: 'Wenzl 1988, Proposition 3.3(a), Lemma 3.4 and the weights of Theorem 3.6(a) over commutative rings'
status: in-progress
type: task
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T21:20:00Z
updated_at: 2026-12-23T22:30:38Z
parent: qou-5vkl
---

Claimed by R5-N1 (thread "Prove cited quantum-group results in Lean"), 2026-12-23.

What main already has: `ocneanuWeight`, its corner identity over a ring (`ocneanuWeight_markov_corner_ring`), and uniqueness of the Markov trace at every z over a field.

## Done when
- [ ] Proposition 3.3(a): a trace is a Markov trace with tr(e_n) = eta if and only if its weights satisfy the sum over the extensions of each tableau.
- [ ] Lemma 3.4 for the two-parameter weights s(a, b, q), with its claim id.
- [ ] Theorem 3.6(a), first statement: a trace is Markov with parameter eta if and only if its weights are s(eta, q).
- [ ] The positivity statements of Theorem 3.6 and the root-of-unity case are proved or listed as open here.

2026-12-23T22:30Z, branch `w36` (not yet a pull request; it follows #18541 and the root-of-unity 6j pull request):
- Theorem 3.6 in full: `QOU.WenzlPath.wenzl_theorem_3_6` (`BraidKnotOctonion/WenzlPath/Theorem36.lean`), parts (a) and (b).
- Proposition 3.3 in full: `QOU.WenzlPath.wenzl_proposition_3_3` (`MarkovCriterion.lean`). Part (b) is over every commutative ring in which `q` is a primitive e-th root of unity in the sense that `q^x - 1` is a unit for `0 < |x| < e`. The projections to the paths are polynomials in the Jucys-Murphy elements (`exists_pathProj`).
- Axioms: propext, Classical.choice, Quot.sound.
