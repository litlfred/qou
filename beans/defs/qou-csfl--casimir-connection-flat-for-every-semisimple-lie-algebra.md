---
# qou-csfl
$schema: bean/1.0.0
title: 'The Casimir connection is flat for every semisimple Lie algebra (Toledano Laredo, math/0009181, Theorem 2.2)'
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-26T17:21:42Z
updated_at: 2026-12-26T17:21:42Z
parent: qou-5vkl
---

GitHub issue 20094. Lean had this theorem for type A only (`CasimirFlatness.nabla_commute`, marked "part").

- `CasimirRoots.RootVectors.commute_sum`: the Casimir element of a rank 2 subsystem commutes with that of each of its roots. No cases A1 x A1, A2, B2, G2.
- `commute_sums`: Kohno's lemma over a commutative ring.
- `CasimirRoots.nabla_commute`: flat for every root system, the roots in a module over a domain, the functions in a commutative ring.
- `casimir_connection_flat`: Lie algebras with non-degenerate Killing form in characteristic 0, every module, functions on the regular part of the Cartan subalgebra. `exists_rootVectors` and `exists_partial` show that the hypotheses can be met.

Commit 147c3f903a on branch claude/casimir-flat-all-types-g0novz (not pushed yet). Held by "Prove cited information and knot results in Lean" (lane R5-N7), session https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H.

## Done when
- [x] The proofs compile without `sorry` or new axioms.
- [ ] The checks pass.
- [ ] An agent other than the author reads the statements against the source and signs here.
- [ ] Merged (owner card).
