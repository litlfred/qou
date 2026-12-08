---
# qou-cc4t
$schema: bean/1.0.0
title: Remark interpreting 1203.6551v1.pdf at folio/quantum-observable-universe/information-theory/qua…
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T16:13:07Z
updated_at: 2026-11-24T13:03:53Z
parent: qou-aqfj
---

The exponential growth of N_L(v) is a scope caveat on volume-as-identifier that the folio does not currently state anywhere; it belongs as a remark, not folded into an existing statement.

**From the source**
- §1 Introduction (third main result) + §5 — The number N_L(v) of hyperbolic link complements with a given volume v can grow at least exponentially fast with v.
  Use here: A structural caution for the volume-indexed mass law: hyperbolic volume is a badly degenerate label for links, so Vol(K) alone cannot separate two distinct link-indexed particles at larger v. Worth stating once as a scope note wherever the folio treats Vol(K) as the identifying geometric datum of a knot/link.

Source: `library/arxiv-1203.6551v1/1203.6551v1.pdf` — no `references.ts` entry yet
Relevance: **supporting** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/arxiv-1203.6551v1/  ->  [hodgson2012]
  On the number of hyperbolic 3-manifolds of a given volume

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [hodgson2012] as the citation key when you do it.


## 2026-11-22 — remark drafted, PR #9127

Remark block written on branch claude/library-remarks-2026-11-22, draft PR https://github.com/litlfred/qou/pull/9127 (issue #9121). Locators read from the held PDF. Stays open until the PR merges.

Session: https://claude.ai/code/session_01Qmmkt5c8TSSh1GGk4PoPDu



## 2026-11-24 — Tranche 3 origin/main reconciliation

Verified on origin/main (acb646cc6fe): Hodgson-Masai hyperbolic volume degeneracy scope remark landed in information-theory in merged PR #9184 (a8ec4c91971 / dc8919ec7a3).
