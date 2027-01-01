---
# qou-ptah
$schema: bean/1.0.0
title: Prove the four Hecke-algebra premises Lean assumes from the literature (Lusztig q=1, Markov cyclicity, Schur criterion, Wenzl recipe)
status: completed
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

## 2026-12-28: all four proved; waiting for the owner's card (session_01Qmmkt9PdEQ9PEGgumienYD)
- LusztigCanonicalBasisQEq1: false for free data. Replaced by QOU.SchurWeyl.KazhdanLusztigSn.kazhdanLusztig_basis (every commutative ring; new prop:lusztig-canonical-basis-q-eq-1 with proof block).
- SchurElementCriterion: replaced by isSemisimpleRing_hecke_iff_schur (commutative ring, q^2 - 1 zero or a unit).
- MarkovTraceCyclic: replaced by cyclicity of OcneanuTraceAnyRing.tr, every commutative ring.
- WenzlRecipeSpec: false as written (coefficient was the constant 0). Replaced by y_lambda_recipe_correct, over a field because the recipe divides; the ring version is markov_trace_blocks.
- Inventory script no longer lists the four. Review PASS after corrections, ratchet clean, KG check pass; paper preflight passed two commits earlier, rerun after merging main.
- Not on GitHub yet. Patch: project files hecke-premises/hecke-premises.patch.
- On approval: copy WenzlSchurElementInstances.lean and lusztig-canonical-basis-q-eq-1.{lean,md,ts} of main to fsh-guts with --no-remove, owner-rulings row, issue, PR.
- Same kind, still open: MathlibExt.PNeqNpEquivalence.WenzlCriterion (its predicate is free too).

## 2026-12-28 afternoon UTC: approved by the owner; PR 21282 ready, checks green on 0b3dbf42b21, handed to the merge manager. Close this bean when it merges.

2026-12-28: PR 21282 merged (8330a638f4a). All four premises are gone. Same kind, still open: PNeqNpEquivalence.WenzlCriterion, whose predicate is free. Done.
