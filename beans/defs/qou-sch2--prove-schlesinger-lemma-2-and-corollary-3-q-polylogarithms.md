---
# qou-sch2
$schema: bean/1.0.0
title: 'Prove Schlesinger 2001, Lemma 2 and Corollary 3 (q-deformed multiple polylogarithms form an algebra) in Lean over every commutative Banach ring'
status: completed
type: task
priority: normal
created_at: 2026-12-23T23:50:00Z
updated_at: 2026-12-26T16:20:00Z
parent: qou-sfms
---

Lane R5-N1 (issue #17388). The remark `rem:q-dilog-three-contexts` cites arXiv math/0111022v1, Lemma 2 and Corollary 3; the paper
says only "follows from the definition".

## Done when

- [x] Lemma 2: the linear span of the q-deformed multiple polylogarithms is a subalgebra
- [x] Corollary 3: the product of two Li_1
- [x] Wrong theorem numbers in Lean comments corrected (Mathas 3.43 -> Corollary 3.40; Vojta Lemma 1.4 -> Remark (b) after
      Definition 1.1; Isaev-Ogievetsky Prop. 2.1 -> equation (2.3))
- [x] No sorry, standard axioms only, ratchets clean, merged

## Closed 2026-12-26

PR #18816 (locators; the theorems merged earlier) merged 2026-12-24T15:30:33Z. Checked on main 5eab06f5c2: `QOU/Transcendental/SpecialFunctions/QPolylog/SchlesingerLemma2.lean` and `SchlesingerCorollary3.lean`; no Lean file cites "Mathas ... 3.43" any more. The cited-result audit on that commit lists
`arxiv-math-0111022v1#lemma:2`, `arxiv-math-0111022v1#corollary:3` as proved.
