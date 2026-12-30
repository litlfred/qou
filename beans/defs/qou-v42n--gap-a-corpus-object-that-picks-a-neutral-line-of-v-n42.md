---
# qou-v42n
$schema: bean/1.0.0
title: 'GAP: a corpus object that picks a neutral line of V (derive N42)'
status: todo
type: task
priority: normal
tags:
    - hypercharge
created_at: 2026-12-05T10:50:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-8lxd
---

Named choice N42 (owner card 2026-12-05 10:45Z): electric charge vanishes on one line of V, which is equivalent to 6 y_Q = ±1 and to the level-one Z/6 glue (`neutral_lepton_iff_six_yQ`, PR #11831; `HyperchargeWittClass.glue_iff`, #11648). The volume forms of V and W fix Y only up to its scale against T3, and every scale is consistent; #11648 fixes the U(1) level only mod 12.

Task: find, or rule out, a corpus object that singles out a line of V. That would derive N42. Candidates: the Reeb/weight grading (N29), the pivotal element on V_1, the Higgs blocks (HiggsSelfConjugacyTest, HiggsSplitLinkBond), the neutrino = unknot (N8). Literature first. A negative must be stated with its (a)/(b) scope.

## 2026-12-05 search result (PR 11837)
Negative, scope (a): HiggsVacuumResidual, ReebWeightGrading and Furey's minimal left ideal do not pick a neutral line of V. Reformulations proved in NeutralVLineSearch.lean: N42 ⇔ Λ⁰ is the charge conjugate of an L member ⇔ Λ²V is. Counterexample: integrality on colour singlets does not imply N42 (yV = 3/2). Still open: what forces the lepton pairing.

## 2026-12-05 Higgs route (scope (a) negative)
Reading: a Higgs doublet that is a copy of V with a vev on one line leaves a photon massless iff that line is neutral, which is N42 again (neutral_lepton_iff_neutral_vLine). The corpus (categorical-higgs-mechanism.md, sm-params-higgs.md) takes the Higgs doublet and its breaking as given; no block derives that the doublet is V or that a vev exists. So this restates N42 as "an unbroken U(1)_em exists with Higgs in V" and does not derive it.

## 2026-12-29 tracker hygiene (qou-w3yy)
Re-pointed `parent` from task `qou-h0zz` to nearest legal ancestor `qou-8lxd` (`task` cannot have a `task` parent).
