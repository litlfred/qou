---
# qou-5qgy
title: Prove the Hecke representation premises PanelRankDecomposition and CrystalBasisCorrespondence
status: in-progress
type: task
priority: normal
created_at: 2026-12-28T13:15:30Z
updated_at: 2026-12-28T16:17:15Z
parent: qou-5vkl
---

From scripts/lean-external-input-inventory.py on main (2026-12-28), these are open Prop premises, each with 1 user:
- QOU.BraidKnot.PanelRankDecomposition (geckpfeiffer2000, hu-mathas2012graded, mathas2004mackey).
- QOU.Archimedean.CrystalBasisCorrespondence (brundankleshchev2009, lecouvey2007).
Prove each one in Lean over a commutative ring and discharge it in its user, or correct the statement.

## 2026-12-28 13:15Z claimed
Claimed by 'Prove so(N) and sp(N) braid relations' (session_01Qmmkt6dpvByZmfxNxuzADw).



# qou-5qgy: two assumed representation-theory premises

2026-12-28, owner card tap 15:52:36Z "Correct the docstring, note crystal".
- PanelRankDecomposition: within-mu nesting is false on a spanning panel (Lean counterexample `no_panelImageStructure_trivial_sign`, lambda = (2,1)); a property of the probe's test panel only. Docstring corrected in PR https://github.com/litlfred/qou/pull/21319 (issue #21318).
- CrystalBasisCorrespondence: conjecture over undefined model quantities (chirality factor, Term 7, z-Habiro); nothing to prove until those are defined. Left as is.
Close the bean when PR 21319 merges.

## 2026-12-28 16:17Z
In litlfred/qou#21319, approved by the owner and with the merge manager. The panel-rank nesting is false on a spanning panel: a Lean counterexample is proved and the docstring corrected. The crystal-basis class relates undefined model quantities, so it stays a conjecture. Close this bean when the PR merges.
