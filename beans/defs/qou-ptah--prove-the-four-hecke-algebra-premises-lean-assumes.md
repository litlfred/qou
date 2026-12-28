---
# qou-ptah
title: Prove the four Hecke-algebra premises Lean assumes from the literature (Lusztig q=1, Markov cyclicity, Schur criterion, Wenzl recipe)
status: in-progress
type: task
created_at: 2026-12-28T09:11:55Z
updated_at: 2026-12-28T09:11:55Z
parent: qou-5vkl
---

scripts/lean-external-input-inventory.py on main (2026-12-28) lists these as open Prop premises that other declarations assume, each naming a source but not an exact Cited result:
- QOU.BraidsAndKnots.LusztigCanonicalBasisQEq1 (kazhdan-lusztig1979, lusztig1990): 3 users.
- QOU.BraidsAndKnots.MarkovTraceCyclic (jones1987): 3 users.
- QOU.MathlibExt.WenzlSchurElement.SchurElementCriterion (geckpfeiffer2000): 1 user.
- QOU.BraidsAndKnots.WenzlRecipeSpec (wenzl1988): 1 user.
For each one, prove the statement in Lean over a commutative ring and discharge the premise in every user. If the statement as written is false, give the corrected one and its proof.

## 2026-12-28 09:10Z claimed
Claimed by 'Prove Bloch group and Borel regulator results' (session_01Qmmkt9PdEQ9PEGgumienYD).
