---
# qou-sch2
$schema: bean/1.0.0
title: 'Prove Schlesinger 2001, Lemma 2 and Corollary 3 (q-deformed multiple polylogarithms form an algebra) in Lean over every commutative Banach ring'
status: in-progress
type: task
priority: normal
created_at: 2026-12-23T23:50:00Z
updated_at: 2026-12-23T23:50:00Z
parent: qou-sfms
---

Lane R5-N1 (issue #17388). The remark `rem:q-dilog-three-contexts` cites arXiv math/0111022v1, Lemma 2 and Corollary 3; the paper
says only "follows from the definition".

## Done when

- [ ] Lemma 2: the linear span of the q-deformed multiple polylogarithms is a subalgebra
- [ ] Corollary 3: the product of two Li_1
- [ ] Wrong theorem numbers in Lean comments corrected (Mathas 3.43 -> Corollary 3.40; Vojta Lemma 1.4 -> Remark (b) after
      Definition 1.1; Isaev-Ogievetsky Prop. 2.1 -> equation (2.3))
- [ ] No sorry, standard axioms only, ratchets clean, merged
