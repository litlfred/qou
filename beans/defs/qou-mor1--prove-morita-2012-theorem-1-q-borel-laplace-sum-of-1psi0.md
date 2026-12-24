---
# qou-mor1
$schema: bean/1.0.0
title: 'Prove Morita 2012, Theorem 1 (q-Borel-Laplace sum of the divergent bilateral series 1psi0) in Lean over every commutative Banach ring'
status: completed
type: task
priority: normal
created_at: 2026-12-23T23:45:00Z
updated_at: 2026-12-24T07:40:18Z
parent: qou-sfms
---

Lane R5-N1 (issue #17388). `QBorelKernel.lean` cites arXiv 1205.1453v2, Theorem 1.

## Done when

- [x] The q-Borel transform of 1psi0 is summed by Ramanujan's sum (b = 0)
- [x] Its q-Laplace transform along a spiral has the closed form of the paper
- [x] No sorry, standard axioms only, ratchets clean, merged

## Closed

Merged in https://github.com/litlfred/qou/pull/18606 (head 0965a9efd2, 2026-12-24 07:24Z). On main a63cb6210b the Lean files of the pull request are the same blobs as at that head, where they compiled with the axioms propext, Classical.choice, Quot.sound only. `cited-result-audit.py` on that main gives the rung "proved" for each claim:

- `arxiv-1205.1453v2#theorem:1`: `morita_theorem_1`, `QOU/Transcendental/SpecialFunctions/QBorelLaplace/MoritaTheorem1.lean`
