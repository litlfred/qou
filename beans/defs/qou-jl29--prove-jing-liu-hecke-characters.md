---
# qou-jl29
$schema: bean/1.0.0
title: 'Prove Jing-Liu 2021, Theorems 2.9 and 4.1 and Corollary 4.2 in Lean over every commutative ring'
status: completed
type: task
priority: normal
created_at: 2026-12-23T22:45:45Z
updated_at: 2026-12-24T07:40:18Z
parent: qou-sfms
---

Lane R5-N1 (issue #17388). The block `prop:q-hecke-seminormal-character-closure` cites arXiv 2104.06067v1: the
determinant form of the Murnaghan-Nakayama rule (Thm. 4.1), its combinatorial form (Cor. 4.2) and the closed form of the hook
characters (Thm. 2.9).

## Done when

- [x] Ring of symmetric functions with its Schur basis and Hall form, over a commutative ring
- [x] Theorem 4.1 and Corollary 4.2, for the adjoint of multiplication by q_k
- [x] Theorem 2.9, in the ring and for the characters of the Hecke algebra
- [x] No sorry, standard axioms only, ratchets clean, merged

## Closed

Merged in https://github.com/litlfred/qou/pull/18606 (head 0965a9efd2, 2026-12-24 07:24Z). On main a63cb6210b the Lean files of the pull request are the same blobs as at that head, where they compiled with the axioms propext, Classical.choice, Quot.sound only. `cited-result-audit.py` on that main gives the rung "proved" for each claim:

- `arxiv-2104.06067v1#theorem:4.1`: `jing_liu_theorem_4_1`, `BraidKnotOctonion/SymmetricFunctions/RibbonRule.lean`
- `arxiv-2104.06067v1#corollary:4.2`: `jing_liu_corollary_4_2`, `BraidKnotOctonion/SymmetricFunctions/RibbonRule.lean`
- `arxiv-2104.06067v1#theorem:2.9`: `jing_liu_theorem_2_9`, `BraidKnotOctonion/SymmetricFunctions/HookCharacters.lean`
