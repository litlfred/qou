---
# qou-cdr1
$schema: bean/1.0.0
title: 'Remark interpreting 1203.3404v1.pdf at qou:QOU.MathlibExt.QBorelKernelLevel'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:35:29Z
updated_at: 2026-11-24T13:03:53Z
parent: qou-vva9
---

The corpus's q-Airy A_q reference is registered at metadata-verification level only; this paper is a readable, in-repo source for the q-Borel-Laplace connection problem behind it. A remark naming what it does and does not settle would stop the gap being re-declared.

**From the source**
- Abstract / main connection formulae — Connection formulae between 0 and infinity for local solutions of the Ramanujan equation (Ramanujan function, q-Airy function, divergent 2phi0), obtained by two distinct q-Borel-Laplace transformations.
  Use here: Literature grounding for the corpus's q-Borel-Laplace / q-Gevrey level machinery and for the q-Airy A_q object whose current reference is registered at metadata-verification level only.

Source: `library/arxiv-1203.3404v1/1203.3404v1.pdf` — no `references.ts` entry yet
Relevance: **supporting** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/arxiv-1203.3404v1/  ->  [morita2012]
  On local solutions of the Ramanujan equation and their connection formulae

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [morita2012] as the citation key when you do it.


## 2026-11-22 — remark drafted, PR #9127

Remark block written on branch claude/library-remarks-2026-11-22, draft PR https://github.com/litlfred/qou/pull/9127 (issue #9121). Locators read from the held PDF. Stays open until the PR merges.

Session: https://claude.ai/code/session_01Qmmkt5c8TSSh1GGk4PoPDu



## 2026-11-24 — Tranche 3 origin/main reconciliation

Verified on origin/main (acb646cc6fe): ramanujan-equation-connection-prior-art.{md,ts} (Morita q-Borel-Laplace connection scope) landed in mass-theory in merged PR #9184 (6da2e4832de / dc8919ec7a3).
