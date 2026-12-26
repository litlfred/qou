---
# qou-nm25
$schema: bean/1.0.0
title: 'Neumann 2004 Proposition 2.5: the Rogers dilogarithm on the extended pre-Bloch group'
status: completed
type: task
priority: normal
tags:
    - lean
    - cited-result
    - stabilization
created_at: 2026-12-24T06:35:00Z
updated_at: 2026-12-26T16:20:00Z
parent: qou-sfms
---

Claimed by the thread "Prove cited quantum-group results in Lean" (lane R5-N1). Claim id
`0307092v2#proposition:2.5`, cited in six Lean files of the 5_2 lane. Statement: R(z;p,q) is well defined on the
Z x Z cover of C minus {0,1} with values in C modulo pi^2; the lifted five-term relation and the transfer relation are
functional equations for it; the lifted five-term relation is the most general lift with this property; so R descends to
the extended pre-Bloch group. Pure mathematics: no paper text, no scored value, no computation changes.

## Done when

- [x] The cover, the lifted five-term relation (with the component in the source's definition) and the group are defined
- [x] Well-definedness, both functional equations, the most-general-lift clause and the homomorphism are proved
- [x] No sorry, standard axioms only, ratchets clean, merged

## Progress 2026-12-24 07:30Z

Proved on branch `claude/neumann-extended-bloch-rogers`. The per-theorem ratchet wants one analytic statement per module, so the
proof is a chain of 70 small files under `QOU/Transcendental/QCalculus/ExtendedBloch/`, and the algebra of the five arguments is in
`BraidKnotOctonion/FiveTermArguments.lean`. 14 ratchets clean.

PR: https://github.com/litlfred/qou/pull/18784 (head 2a69887c60), handed to the merge steward 2026-12-24. Close when merged.

## Closed 2026-12-26

PR #18784 merged 2026-12-24T15:30:38Z. Checked on main 5eab06f5c2: `QOU/Transcendental/QCalculus/ExtendedBloch/NeumannProposition25.lean`. The cited-result audit on that commit lists
`0307092v2#proposition:2.5` as proved.
