---
# qou-zm9b
$schema: bean/1.0.0
title: 'Prove or refute: clean integer-u ladder iff kernel is bar-even (Q_beta)'
status: completed
type: task
priority: normal
tags:
    - narrative-proof
created_at: 2026-11-29T16:33:48Z
updated_at: 2026-12-27T05:59:37Z
parent: qou-uisz
---

prop:q-beta-bar-even-kernel-invariant was restated to proved facts only (alpha_EM kernel bar-even; N=2 factor 1-u^2 is neither q->q^-1 invariant nor even in t=q-1). The former criterion -- the ladder prod(1+c_k u^k), u = b hbar_q^2, admits a clean integer-u Taylor representation iff R is bar-even -- is unproved and had conflated two notions of bar-evenness. Formulate it precisely (which bar-evenness, what 'clean' means) and prove or refute it; the gates in appendix-formalisation-notes and q-beta-*-gate blocks that cite this prop should be rechecked against the restated content.

From the narrative-proof owner-items pass, 2026-11-29.



## 2026-12-27 04:26Z claimed
Claimed by 'Derive shell closures and magic numbers'.



## 2026-12-27 04:52Z settled in Lean
A clean ladder in u together with bar-evenness forces a constant kernel, so the claim is false in both readings. A kernel is bar-even exactly when its ladder is clean in q·u. The gates that cite it keep their content. KC7 and KC10 in the kernel constraints list conflict for a q-independent ladder in u. An owner card for the PR and the paper wording is pending; keep this bean open.



## 2026-12-27 05:03Z
Approved on its owner card. The PR opens after litlfred/qou#20448 merges, because both use one branch.



## 2026-12-27 05:25Z
The owner approved it ('Open it, merge when green'); issue 20465. It goes in one PR after litlfred/qou#20448 lands.



## 2026-12-27 06:00Z closed
litlfred/qou#20473 is merged.
