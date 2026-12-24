---
# qou-aonn
$schema: bean/1.0.0
title: 'Remark interpreting [frenkel2007] at qou:QOU.QGeometricLanglands'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:35:39Z
updated_at: 2026-12-22T16:46:04Z
parent: qou-vva9
---

Ten Lean sites cite this lecture-notes volume with no section locator. Adding locators at the two or three sites where a specific classical statement is being mirrored (the oper/Hecke-eigensheaf dictionary) would turn chapter-level background into checkable attribution; the rest can stay as a single module-header reference.

Source: `frenkel2007` (bib key; PDF not committed to this repo)
Relevance: **undetermined** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.


2026-12-15: not fixed in PR #14528; needs the source PDF to verify (arxiv blocked from agent proxy). Left todo.

## 2026-12-19 — locators added (PR #15993)

Sources read from arXiv (now reachable). Complete when #15993 merges. See the PR body for an open question on the madison2000 sentence (Rb only, circulation stated not measured).

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claimed
Thread "Clear stalled milestone items, part 1" (https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE), round-5 lane R5-F6a. Re-measuring on main.

## 2026-12-22 closed: re-checked on main 63191e01e9
PR #15993 is merged; QGeometricLanglands.lean on main carries section locators (3.1, 3.8, 6.1, 8.3) at the sites that mirror a statement. The madison2000 question from that PR stays with qou-w5go.
(thread "Clear stalled milestone items, part 1", session https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE)
