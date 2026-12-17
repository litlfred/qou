---
# qou-y4c6
$schema: bean/1.0.0
title: 'Remark interpreting [garoufalidis-gu-marino2023peacock] at prop:stokes-dt-bps-bridge'
status: completed
pr: 8435
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:34:16Z
updated_at: 2026-11-21T13:00:00Z
parent: qou-vva9
---

Correct 'proved … for the figure-eight 4₁' to match the document's own accounting (proofs for the q-difference equations; numerical illustration for 4₁ and 5₂), and re-state the Stokes=DT=BPS first equality as conditional on Conjecture 3(d). The downstream A_ω = 3 argument should carry that conditionality explicitly.

**From the source**
- Conjecture 3(d), p. 7 — The Stokes matrix S uniquely determines the Stokes matrices at each Stokes ray, and the Stokes constants are integers corresponding to Donaldson–Thomas invariants and BPS degeneracies.
  Use here: The first equality of the Stokes = DT = BPS chain — correctly quoted, but it is a CONJECTURE.
- Abstract, p. 1 — Proofs are supplied only for the q-difference equations and their fundamental solutions; the Stokes-matrix conjectures are illustrated numerically for 4₁ and 5₂.
  Use here: Establishes that 'proved … for the figure-eight 4₁' is not supported by the source.

Source: `library/arxiv-2012.00062v3/2012.00062v3.pdf` (`garoufalidis-gu-marino2023peacock`)
Relevance: **core** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8435, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## 2026-11-21 — handed to the exposition-remarks thread

The cite-remarks drain (issue litlfred/qou#8806) and the exposition-remarks drain (issue litlfred/qou#8803) split shared targets by file; mass-theory/stokes-dt-bps-bridge* belongs to the exposition-remarks thread, which folds this bean's ask into its edit there. Not touched by cite-remarks.

## 2026-11-21T13:00:00Z expo-remarks drain

Verified on main 2ae54ab40: handed over from cite-remarks; the site already carries the cite on main. Close as completed. Superseded-premise check: none found.
