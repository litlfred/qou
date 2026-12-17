---
# qou-xg4l
$schema: bean/1.0.0
title: 'Remark interpreting [kronheimer2004] at qou:QOU.Calculations.skein_mass_residue'
status: completed
pr: 8435
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:35:40Z
updated_at: 2026-11-28T23:31:27Z
parent: qou-aqfj
---

Four of the five kronheimer2004 sites attach a Property-P gauge-theory paper to QOU mass-derivation statements (skein_mass_residue, full_derivation_chain, derive_substrate_q) and to a CODATA-pinned placeholder literal (qou_proton_MeV := 938.272). The manuscript's own Conjecture 4.25, already named in the same docstring, is the actual source. Re-source or drop those four; keep the module-header entry only if the paper is genuinely part of the reading list.

Source: `kronheimer2004` (bib key; PDF not committed to this repo)
Relevance: **undetermined** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8435, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## Merge Resolution (2026-11-28)
- Closed on `origin/main` via PR #10191 (exact citation locator batch) (`a201f17d0d97258abaa25fef4c027efe4fc30a79`).
