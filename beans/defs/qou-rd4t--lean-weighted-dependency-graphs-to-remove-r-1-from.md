---
# qou-rd4t
$schema: bean/1.0.0
title: 'Lean: weighted dependency graphs to remove (r-1)! from QClt cumulant bound (Markov lens R4)'
status: completed
type: task
priority: normal
created_at: 2026-12-04T08:55:31Z
updated_at: 2026-12-04T09:16:55Z
---

Survey /mnt/project-files/markov-integrability-lens/survey.md §R4. Gap qou-alds. QCltMarkovCumulantBound.lean has an extra (r-1)! so FMN Cor. 30 stays cited. Feray, Weighted dependency graphs, EJP 23 (2018), arXiv:1605.03836: spanning-tree sum gives the FMN shape. Formalise it to make the QClt Berry-Esseen chain unconditional. Does not by itself bound the Q_beta c_k ladder. Tier: Derived-tool.

2026-12-04: already done on main by 970d06ba8 (QCltMarkovTreeBound + QCltMarkovTreeGraph, abs_kap_mom_le_fmn, D=12, no (r−1)!), re-verified lean-direct sorry-free. The survey missed it. Remaining open piece is gap (a) of QCltBerryEsseenCited (probability measure), tracked elsewhere.
