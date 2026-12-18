---
# qou-943d
$schema: bean/1.0.0
title: Restate U_q(sl3) fundamental-rep Lean files over Module.End (matrix-use ratchet admit follow-up)
status: completed
type: task
parent: qou-rtxm
created_at: 2026-12-12T20:07:10Z
updated_at: 2026-12-15T16:00:00Z
---

PR 13751 admitted matrix-use (owner, 2026-12-12) for four files in QOU/Transcendental/EightfoldWay: Sl3QuadraticCasimir (8 literal/16 type), UqSl3CasimirFundamental (2/24), UqSl3DrinfeldU (1/56), UqSl3FundamentalGenerators (7/27). Restate over Module.End per skills/local/matrix-to-end.md to drain the admit. No new mathematics; UqSl3DrinfeldU braid relation compiles in about 4 min, keep heartbeats in mind. Related: issue 13750.

## Filed 2026-12-15

Filed under milestone qou-rtxm (Lean / Mathlib foundations (a Lean formalisation item)) in the round-3 unfiled sweep (thread "Drain figure and chore backlogs").


## 2026-12-15 — round 3 slice 01 triage (thread "Probe lattice stiffness and anisotropy")
Status unchanged. Math or content, not a chore. Lean-formalisation group: card "Scrap the five cited-only Lean beans and keep eight real gaps?" posted in the thread (rec. B).

## 2026-12-15 — already done on main; completed
Commit 00d370ec67 (on origin/main) restated all four files matrix-free at T2 over RingUnits in QOU/EightfoldWay (outside Transcendental), moved the Matrix versions to fsh-guts and dropped the admit entries. Re-measured today: 0 `Matrix`/`!![` tokens in Sl3QuadraticCasimir, UqSl3CasimirFundamental, UqSl3DrinfeldU, UqSl3FundamentalGenerators; none in docs/audits/matrix-use-baseline.json. No PR needed.
