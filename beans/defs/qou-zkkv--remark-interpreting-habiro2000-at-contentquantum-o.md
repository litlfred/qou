---
# qou-zkkv
$schema: bean/1.0.0
title: Remark interpreting [habiro2000] at folio/quantum-observable-universe/lean/QOU/Knot/BorromeanVo…
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:34:31Z
updated_at: 2026-11-24T13:03:58Z
parent: qou-vva9
---

The Borromean colored-Jones formula (Prop. 7.1) is now readable and can be transcribed, closing the gap the registry note flagged. Record it with its real locator.

**From the source**
- Prop. 7.1 (Sec. 7, 'Borromean rings') — An explicit closed formula for the colored Jones polynomial of the Borromean rings in the Kauffman-bracket skein module basis, symmetric in the three colours.
  Use here: This is the formula the registry note recorded as never transcribed (bean n920); it is the Borromean input the corpus attributes to this key, and it now has a real locator to cite - Prop. 7.1, not the nonexistent 'Theorem 1.1'.

Source: `library/1172-3/1172-3.pdf` (`habiro2000`)
Relevance: **core** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.


## Round 58 Update (PR #8298)
- **Status:** `in-progress` (PR `litlfred/qou#8298`, head `92f8a80b907a40e6db76eb1a8a85f081c5960913`, Commit 1 `df446885b17718b4f18e584a2765ba2e802adb68`).
- **Lean 4.24.0 Modules:** `folio/quantum-observable-universe/lean/QOU/BraidKnot/N5LevelSixRootThresholdAndThreeLinkTriad.lean` and `folio/quantum-observable-universe/lean/QOU/QBeta/FiveTwoSaddleHessianAndFourOneStokesCrossCheck.lean` (`0` `sorry`, `0` `axiom`, `0` warnings, `0` advisories across all 5 static audits).
- **80-dps Probe & Witness:** `computations/probes/round58_n5_level_six_ohtsuki_thimble_fourone_stokes_dilog_probe.py` and `computations/probes/round58-n5-level-six-ohtsuki-thimble-fourone-stokes-dilog.witness.json` (`allPassed: true`, `0` raw `float64`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8298, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.


## 2026-11-22 — remark drafted, PR #9127

Remark block written on branch claude/library-remarks-2026-11-22, draft PR https://github.com/litlfred/qou/pull/9127 (issue #9121). Locators read from the held PDF. Stays open until the PR merges.

Session: https://claude.ai/code/session_01Qmmkt5c8TSSh1GGk4PoPDu



## 2026-11-24 — Tranche 3 origin/main reconciliation

Verified on origin/main (acb646cc6fe): Habiro Prop. 7.1 Borromean coloured Jones formula remark with verified locator landed in merged PR #9184 (a4f4e71a4ae / dc8919ec7a3).
