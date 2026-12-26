---
# qou-rm32
$schema: bean/1.0.0
title: 'Prove Ram 1997, Theorems 3.22 and 3.23 (seminormal representations of the Hecke algebra) in Lean over every commutative ring'
status: completed
type: task
priority: normal
created_at: 2026-12-23T23:07:48Z
updated_at: 2026-12-26T16:20:00Z
parent: qou-sfms
---

Lane R5-N1 (issue #17388). About twenty Lean files cite "Ram 1997, Theorem 4.1" for the eigenvalue q^{2c} of the Jucys-Murphy
elements on the seminormal basis. In the paper (arXiv math/9511223) (4.1) is a list of relations of the Weyl group of type B; the
statements are (3.20) and Theorems 3.22 and 3.23.

## Done when

- [x] Theorem 3.22 with the eigenvalues (3.20), and Theorem 3.23 with the seminormal basis
- [x] The wrong locator is corrected in the Lean comments
- [x] No sorry, standard axioms only, ratchets clean, merged

## Closed 2026-12-26

PR #18816 (locators; the theorems merged earlier) merged 2026-12-24T15:30:33Z. Checked on main 5eab06f5c2: `BraidKnotOctonion/WenzlPath/RamSeminormal.lean`; no Lean file cites "Ram ... Theorem 4.1" any more. The cited-result audit on that commit lists
`arxiv-math-9511223v1#theorem:3.22`, `arxiv-math-9511223v1#theorem:3.23` as proved.
