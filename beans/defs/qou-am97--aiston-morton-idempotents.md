---
# qou-am97
title: 'Aiston-Morton: Theorem 4.7, Theorem 5.5, Lemma 5.6, Theorem 5.7, Proposition 6.2 (idempotents of Hecke algebras)'
status: in-progress
type: task
priority: normal
tags:
    - lean
    - cited-result
    - stabilization
created_at: 2026-12-24T03:05:00Z
updated_at: 2026-12-24T03:05:00Z
parent: qou-sfms
---

Claimed by the thread "Prove cited quantum-group results in Lean" (lane R5-N1). Claim ids
`hecidem#theorem:4.7`, `hecidem#theorem:5.5`, `hecidem#lemma:5.6`, `hecidem#theorem:5.7`,
`hecidem#proposition:6.2`. They are cited in `NucleonIdempotentModifiedTrace.lean` without proof for general n.

## Done when

- [x] 4.7: the Young symmetrisers of distinct diagrams are orthogonal, each is a quasi-idempotent
- [x] 5.5, 5.6, 5.7: eigenvalues of the full curl, of each Murphy element (sandwiched) and of their sum; the sum determines the diagram
- [x] 6.2: the image on the tensor power is a multiple of a projection onto one copy of V_lambda
- [ ] No sorry, standard axioms only, ratchets clean, merged

2026-12-24: all five results proved in `HeckeTemperleyLieb/AistonMorton/`, standard axioms only. Waiting for the pull request after 18606.

2026-12-24: in PR https://github.com/litlfred/qou/pull/18707 (head 3ecee693cf), handed to the merge steward. Close when it merges.
