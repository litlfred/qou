---
# qou-694d
$schema: bean/1.0.0
title: Abelian A5-equivariant braid images of π1(Bring) for n ≥ 6
status: completed
type: task
tags:
    - github-issue
    - filed-2026-12-22
created_at: 2026-12-22T11:22:11Z
updated_at: 2026-12-22T15:28:50Z
parent: b9cj
---

Mirrors GitHub issue https://github.com/litlfred/qou/issues/14233 (#14233). Filed 2026-12-22 when the owner chose "File all of them" for open research with no bean. Read the issue for its current state before working; if it is already done, close both with quoted evidence.


## 2026-12-22 — completed (lane B2, https://claude.ai/code/session_01Qmmkt8B5tfg6onU4LmB8aA)
Answered by merged PR #14234 ("abelian A5-equivariant Bring braid images vanish for n ≤ 9, exist at n = 10"): PR body: "n ≤ 9: every A5-equivariant map π1(Bring) → B_n with abelian image is trivial ... n ≥ 10: a non-trivial one exists, rank 4"; Lean MathlibExt/A5OrbitBound.lean, audit docs/audits/2026-12-14-bring-theta-abelian-images.md. The n ≤ 9 step cites Ivanov 1992 Ch. 7 and Birman–Lubotzky–McCarthy 1983 (not formalised). The non-abelian case stays on qou-60sp. Issue #14233 closed with this evidence.
