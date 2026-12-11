---
# qou-37mj
$schema: bean/1.0.0
title: Cite [bugeaud2011] at folio/quantum-observable-universe/lean/QOU/MathlibExt/RSZIsoformalInterfa…
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:35:49Z
updated_at: 2026-11-24T09:20:50Z
parent: qou-mub3
---

RSZIsoformalInterface.lean L101 names 'Bugeaud [14]' in prose only; now that bugeaud2011 is registered it should be a proper -- Ref: [bugeaud2011] so validate-refs can check it.

**From the source**
- Abstract; §2 — Explicit matricial descriptions of the isoformal analytic classes and of the formal Galois group for pure q-difference modules whose Newton-polygon slopes are not assumed integral, obtained from the van der Put-Reversat normal form — stated in the two-slope setting.
  Use here: Documents the regime outside ramis-sauloy-zhang2013 §3.3 (integral slopes) that the folio's non-integral c1Slope = 1/2 falls into, and simultaneously records that it still does not cover the single-slope case — a negative the RSZ interface class is designed to expose.

Source: `library/crmath-2011-349-19-20-1037-0/CRMATH_2011__349_19-20_1037_0.pdf` (`bugeaud2011`)
Relevance: **supporting** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8475, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## 2026-11-22 — done in draft PR #9116 (issue #9115)

Citation added on branch `claude/library-cites-2026-11-22`, locator read from the held PDF. Close when #9116 merges.

Closed via post-merge reconciliation: landed on origin/main in PR #9116 (3885f1e31ec).
