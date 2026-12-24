---
# qou-am97
$schema: bean/1.0.0
title: 'Aiston-Morton: Theorem 4.7, Theorem 5.5, Lemma 5.6, Theorem 5.7, Proposition 6.2 (idempotents of Hecke algebras)'
status: completed
type: task
priority: normal
tags:
    - lean
    - cited-result
    - stabilization
created_at: 2026-12-24T03:05:00Z
updated_at: 2026-12-24T07:40:18Z
parent: qou-sfms
---

Claimed by the thread "Prove cited quantum-group results in Lean" (lane R5-N1). Claim ids
`hecidem#theorem:4.7`, `hecidem#theorem:5.5`, `hecidem#lemma:5.6`, `hecidem#theorem:5.7`,
`hecidem#proposition:6.2`. They are cited in `NucleonIdempotentModifiedTrace.lean` without proof for general n.

## Done when

- [x] 4.7: the Young symmetrisers of distinct diagrams are orthogonal, each is a quasi-idempotent
- [x] 5.5, 5.6, 5.7: eigenvalues of the full curl, of each Murphy element (sandwiched) and of their sum; the sum determines the diagram
- [x] 6.2: the image on the tensor power is a multiple of a projection onto one copy of V_lambda
- [x] No sorry, standard axioms only, ratchets clean, merged

2026-12-24: all five results proved in `HeckeTemperleyLieb/AistonMorton/`, standard axioms only. Waiting for the pull request after 18606.

2026-12-24: in PR https://github.com/litlfred/qou/pull/18707 (head 3ecee693cf), handed to the merge steward. Close when it merges.

## Closed

Merged in https://github.com/litlfred/qou/pull/18707 (head 3ecee693cf, 2026-12-24 07:35Z). On main a63cb6210b the Lean files of the pull request are the same blobs as at that head, where they compiled with the axioms propext, Classical.choice, Quot.sound only. `cited-result-audit.py` on that main gives the rung "proved" for each claim:

- `hecidem#theorem:4.7`: `aiston_morton_theorem_4_7`, `HeckeTemperleyLieb/AistonMorton/Idempotent.lean`
- `hecidem#theorem:5.5`: `aiston_morton_theorem_5_5`, `HeckeTemperleyLieb/AistonMorton/Central.lean`
- `hecidem#lemma:5.6`: `rowSum_murphy`, `HeckeTemperleyLieb/AistonMorton/MurphyValue.lean`
- `hecidem#theorem:5.7`: `aiston_morton_theorem_5_7`, `HeckeTemperleyLieb/AistonMorton/Central.lean`
- `hecidem#proposition:6.2`: `aiston_morton_proposition_6_2`, `HeckeTemperleyLieb/AistonMorton/Projection.lean`
