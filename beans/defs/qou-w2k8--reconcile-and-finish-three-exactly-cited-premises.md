---
# qou-w2k8
$schema: bean/1.0.0
title: Reconcile and finish three exactly-cited premises that the inventory still lists as open (KOYGammaEqPhi, McSpiritRolenCor16, ButruilleThm1)
status: completed
type: task
priority: normal
created_at: 2026-12-28T16:45:30Z
updated_at: 2026-12-28T20:02:16Z
parent: qou-5vkl
---

scripts/lean-external-input-inventory.py on main (2026-12-28) still lists these as open, although their beans (qou-9edb, qou-dewl, qou-2ilf) are completed or stale:
- MathlibExt.Tetrahedron.KunibaOkado.KOYGammaEqPhi (arXiv 1302.6298v3, Thm 5).
- QOU.MassTheory.McSpiritRolenModularResurgence.McSpiritRolenCor16 (arXiv 2505.00799v2, Cor 1.6).
- QOU.Eightfold.ButruilleNK.ButruilleThm1 (arXiv math/0612655v1, Thm 1).
For each, find the concluding theorem and link it so that the script sees it, or prove what is missing.

## 2026-12-28 16:45Z claimed
Claimed by 'Prove volume additivity over blocks' (session_01Qmmkt96R8sZagXRxRgRnJo).



## 2026-12-28 16:55Z
In litlfred/qou#21332, which changes links and tooling only. mcSpirit_rolen_corollary_1_6 and butruilleThm1_fourModels are proved on main. KOY Theorem 5 is proved only in type A2 (koy_gamma_eq_phi). The script read fun … => as an equation. With that fixed, WenzlCriterion, PanelRankDecomposition, MISWAbelianisation and HabiroLadderRecursion also move to concluded, at least in a special case. The general type of KOY is split off into its own bean. Close this bean when the PR merges.



## 2026-12-28 20:02Z: litlfred/qou#21332 merged
Closed.
