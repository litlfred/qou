---
# qou-8kn5
$schema: bean/1.0.0
title: Cite 2412.02281v1.pdf at folio/quantum-observable-universe/lean/QOU/QBeta/C1ConnectionPoles.lean
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:34:18Z
updated_at: 2026-11-21T12:40:00Z
parent: qou-19m0
---

Once registered, cite at the connection-matrix Lean file, whose only current analytic reference the corpus has itself recorded as inapplicable to a single-slope module.

Source: `library/arxiv-2412.02281v1/2412.02281v1.pdf` — no `references.ts` entry yet
Relevance: **supporting** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/arxiv-2412.02281v1/  ->  [lin2024]
  Explicit evaluation of the q-Stokes matrices for certain confluent hypergeometric q-difference equations

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [lin2024] as the citation key when you do it.

## 2026-11-21 — expo-cite-xcheck drain

`Ref: [lin2024]` added to C1ConnectionPoles.lean, stating that applicability to the C1 module is not checked. Completes on merge. Superseded-premise check against docs/coordination/owner-rulings.md (2026-11-21): none.

Evidence: branch `claude/expo-cite-xcheck-2026-11-21` (issue #8802); findings in docs/audits/2026-11-21-expo-cite-xcheck-findings.md.

## 2026-11-21: merged

Completed: PR #8852 merged (merge 4d8767a1c).
