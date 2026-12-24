---
# qou-pp6c
$schema: bean/1.0.0
title: 'Pimsner-Popa 1986 Theorem 6.1 in full: one theorem, for complex algebras'
status: completed
type: task
priority: normal
tags:
    - lean
    - cited-result
    - stabilization
created_at: 2026-12-24T04:40:00Z
updated_at: 2026-12-24T07:40:18Z
parent: qou-sfms
---

Claimed by the thread "Prove cited quantum-group results in Lean" (lane R5-N1). Claim id `asens-1986-4-19-1-57-0#theorem:6.1`. The two halves are in `MathlibExt/PimsnerPopa/` for real symmetric matrices only (qou-pp61). The source is about complex von Neumann algebras.

## Done when

- [x] The inequality for Hermitian matrices over R[i], R any ordered commutative ring
- [x] One theorem with the value of the constant, tagged with the claim id
- [x] No sorry, standard axioms only, ratchets clean, merged

## Closed

Merged in https://github.com/litlfred/qou/pull/18714 (head 8f827b858d, 2026-12-24 07:35Z). On main a63cb6210b the Lean files of the pull request are the same blobs as at that head, where they compiled with the axioms propext, Classical.choice, Quot.sound only. `cited-result-audit.py` on that main gives the rung "proved" for each claim:

- `asens-1986-4-19-1-57-0#theorem:6.1`: `pimsner_popa_theorem_6_1`, `MathlibExt/PimsnerPopa/Theorem61.lean`
