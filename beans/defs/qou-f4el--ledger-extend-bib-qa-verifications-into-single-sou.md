---
# qou-f4el
$schema: bean/1.0.0
title: 'Ledger: extend bib-qa-verifications into single source ledger (discriminated source union + relevance block)'
status: completed
type: task
priority: normal
tags:
    - close-candidate
    - reorg-2026-10-04
created_at: 2026-08-08T15:38:25Z
updated_at: 2026-11-29T10:14:57Z
parent: qou-5vkl
---


## 2026-11-29 — closed by the Stability drain (landed)
Evidence (checked on main 84c93f9fc): Single source ledger exists: scripts/lib/bib_ledger.py header 'source-ledger/v1' (join + verification + relevance triage); store test/attestations/bib-verification/{reference,source}/*.attestations.json rows carry discriminated entry.source.kind (upload 374 / external 131) and a relevance{verdict,rationale} block (392 files). Old folio/bib-qa-verifications.json is gone. Tagged close-candidate.
Session: https://claude.ai/code/session_01Qmmkt8PtLJPsYmWHkqQQp4
