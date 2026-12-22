---
# qou-anpu
$schema: bean/1.0.0
title: 'F1-infra: build Mathlib-absent Stanley q-hook/major-index + RSK machinery for general-n involution identity'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-19T17:13:51Z
updated_at: '2026-12-22T16:13:26Z'
parent: qou-1oif
---

- Round 77 (`lane-e667`): Formalized `qou-36vh`, `qou-3xjy`, `qou-73kb`, `qou-anpu`, `qou-gjnc` in `QOU.Foundations.AdjacentTranspositionCubicRelationInvolutionDimensionSumTransversalStraighteningHookMajorSumConstructiveWitness` with 80-dps `mpmath` 2-commit witness stamp (`c2f43250f36bb1472f334747f1e3f42a638aaf1a` -> `6468c3e40bc53533ddba78077856ee22a25a5470`, `scriptHash=a0c911e409e04bd978c286aa2f965a1d976cceeb8269e851ecc38f2b6e89b43c`) in PR `litlfred/qou#8414` (`status: in-progress`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8414, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

- 2026-12-22 (lane A drain, main 9676a20141): RSK is now on main. `BraidKnotOctonion/SchenstedRSKBurnside.lean:56` `theorem rskBurnsideHolds (n : ℕ) : RSKBurnsideHolds n` (= Σ_{p⊢n} (dimSYT p)² = n!, all n), built on `MathlibExt/Schensted*.lean` (insertion, recording, reverse row, readback); `MathlibExt/InvolutionNumbers.lean` is present too. Remaining for this bean: the Stanley q-hook/major-index side and the general-n involution identity. Still todo.
- 2026-12-22 claim (thread "Fix the unit behind the linear spectral measure"): building in three stages, one PR each under QOU/MathlibExt: (1) maj and descents on SYT plus the hook-shape q-hook formula (a q-binomial), (2) two-row shapes, (3) RSK symmetry on involutions (P = Q). Each PR gets an owner card.

- 2026-12-22: **stage 3 done, so anpu is proved in Lean for every n**, sorry-free, axioms propext/Classical.choice/Quot.sound. Branch claude/rsk-symmetry-growth-1797957470 (head 687f676d6d, stacked on the stage-1 branch). New: BraidKnotOctonion/SchenstedInvolutionDiagonal (rskPair_diag: P = Q for involutions), BraidKnotOctonion/SchenstedInvolutionMaj (involutionSYTEquiv, majPerm_eq_maj, sum_involutions_eq_sum_SYTe), QOU/MassTheory/InvolutionStatisticGeneral (balanced_term, binding_period_involution_statistic_general, qIntL_eq_qIntBal). Ratchet clean, KG PASS. The PR waits on the owner card (math PR); the paper block still says general n is cited, and changes only with that PR.
- 2026-12-22 (re-logged; the first note did not land): stages 1-2 on branches claude/rsk-descent-preservation-1797956094 (MathlibExt/SchenstedDescent: qRow_lt_iff, RSK keeps descents) and claude/rsk-symmetry-growth-1797957470 (MathlibExt/SchenstedRestrict, SchenstedGrowth (Fomin local rule), SchenstedSymmetry: P(w) = Q(w⁻¹) row by row). 3xjy and mpq5 depend on this and stay unclaimed.
- 2026-12-22: draft PR https://github.com/litlfred/qou/pull/17474 (issue #17472), opened on owner card "Both PRs, mark block proved"; prop:binding-period-involution-statistic now carries lean.ref binding_period_involution_statistic_general. With the merge steward; close on merge.
- 2026-12-22: DONE. RSK symmetry, the involution/SYT bijection and maj = Stanley statistic proved in Lean; merged in https://github.com/litlfred/qou/pull/17474 (20:45Z, issue #17472 closed).
