---
# qou-rcoo
$schema: bean/1.0.0
title: 'Remark interpreting [garoufalidis-gu-marino2021] at qou:QOU.QBeta.StokesQZeroDTCount'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:35:32Z
updated_at: 2026-11-24T13:03:47Z
parent: qou-aqfj
---

Two sub-locators do not resolve in 2007.10190: 'eq 59a' (no 59a exists) and 'Thm 9 det W_m = 2' (the identity is present; the paper's only numbered theorem is Thm 3). Re-locate them, or attribute them to the peacock paper if that is where they live.

**From the source**
- eqs. (96)-(98) — Explicit 5_2 Stokes matrices S_{II+ -> III+}(q) etc., and the q -> 0 factorisation S+(0) = S_{sigma3,sigma1} S_{sigma3,sigma2} S_{sigma1,sigma2}.
  Use here: The 5_2 DT spectrum the corpus's Stokes-constant files read off; note that S+(0) is eq. (98), not eq. (60) as two sites state.

Source: `library/arxiv-2007.10190v2/2007.10190v2.pdf` (`garoufalidis-gu-marino2021`)
Relevance: **core** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

## 2026-11-22 — fixed in PR #9116: Same peacock re-key as qou-41qf.

Session: https://claude.ai/code/session_01Qmmkt5c8TSSh1GGk4PoPDu



## 2026-11-24 — Tranche 3 origin/main reconciliation

Verified on origin/main (acb646cc6fe): StokesQZeroDTCount / QBeta -- Ref: lines re-keyed to [garoufalidis-gu-marino2023peacock] in merged PR #9116 (3c533e1b19d / 3885f1e31ec).
