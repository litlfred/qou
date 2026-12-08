---
# qou-ni2p
$schema: bean/1.0.0
title: Remark interpreting 1002.0126v1.pdf at content/bib-qa-verifications.json
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:35:15Z
updated_at: 2026-11-24T13:18:58Z
parent: qou-aqfj
---

Record the mis-join itself: the ledger/indexer attached this file to faddeev_kashaev1994, a key that already has its correct upload at library/arxiv-hep-th-9310070v1/9310070v1.pdf. Two uploads pointing at one key is the signature of exactly this failure mode and is worth a note so the indexer heuristic can be tightened.

Source: `library/arxiv-1002.0126v1/1002.0126v1.pdf` — no `references.ts` entry yet
Relevance: **supporting** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/arxiv-1002.0126v1/  ->  [murakami-h2010]
  An introduction to the volume conjecture

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [murakami-h2010] as the citation key when you do it.

## 2026-11-22 — checked: the ledger already joins this file to [murakami-h2010], and its rationale records the mis-join to faddeev_kashaev1994. Nothing left to change in the ledger. Leaving open only for the indexer heuristic, which is platform work.

Session: https://claude.ai/code/session_01Qmmkt5c8TSSh1GGk4PoPDu

Closed post-merge: landed on origin/main in PR #9337 (d7e1269e1e0).
