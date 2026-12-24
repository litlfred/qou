---
# qou-rv14
$schema: bean/1.0.0
title: 'Rivin 2003, Lemma 1.2 and Theorem 1.4 for triangulated surfaces'
status: completed
type: task
priority: normal
tags:
    - lean
    - cited-result
    - stabilization
created_at: 2026-12-24T02:15:00Z
updated_at: 2026-12-24T07:40:18Z
parent: qou-sfms
---

Claimed by the thread "Prove cited quantum-group results in Lean" (lane R5-N1). Claim ids
`arxiv-math-9907032v1#lemma:1.2` and `arxiv-math-9907032v1#theorem:1.4`. The repository has the sum identity
at one abstract vertex star, and the uniqueness of a maximiser of a strictly concave function; neither is stated
for a triangulated surface.

## Done when

- [x] A triangulated oriented surface with boundary: faces and an involution on the sides
- [x] Lemma 1.2 for interior and boundary vertices
- [x] Theorem 1.4: equal dihedral angles and equal dilatational holonomy give equal structures; Euclidean structures up to scale
- [x] No sorry, standard axioms only, ratchets clean, merged

2026-12-24: in PR https://github.com/litlfred/qou/pull/18707 (head 3ecee693cf), handed to the merge steward. Close when it merges.

## Closed

Merged in https://github.com/litlfred/qou/pull/18707 (head 3ecee693cf, 2026-12-24 07:35Z). On main a63cb6210b the Lean files of the pull request are the same blobs as at that head, where they compiled with the axioms propext, Classical.choice, Quot.sound only. `cited-result-audit.py` on that main gives the rung "proved" for each claim:

- `arxiv-math-9907032v1#lemma:1.2`: `rivin_lemma_1_2`, `MathlibExt/AngleStructure/Triangulation.lean`
- `arxiv-math-9907032v1#theorem:1.4`: `rivin_theorem_1_4`, `QOU/Transcendental/BraidKnotOctonion/RivinUniqueness.lean`
