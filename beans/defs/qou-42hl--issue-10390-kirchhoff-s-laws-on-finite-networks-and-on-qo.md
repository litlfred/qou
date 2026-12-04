---
# qou-42hl
title: 'Issue #10390: Kirchhoff''s laws on finite networks and on qou''s braid-word tower (Lean)'
status: todo
type: task
priority: normal
tags:
    - github-issue
    - issue-mirror-2026-12-04
created_at: 2026-12-04T15:51:31Z
updated_at: 2026-12-04T15:51:31Z
parent: qou-5vkl
---

Mirror of GitHub issue https://github.com/litlfred/qou/issues/10390 (no bean was named in it).
Merged PRs that reference it: #10391, #10404, #10408, #10410, #10414, #10416, #10426, #10427, #10432.

Next step: read the merged PRs against the issue. If they settle it, mark this bean
completed and close the issue. Otherwise record what is still open here.

## Issue text (copied 2026-12-04)

Formalise, graph-agnostically over an ordered field:

1. Finite networks: KCL `div I = J`, KVL `I = c·dφ`, `Δφ = J` solvable iff `Σ J = 0` (connected), Thomson's principle, effective resistance, Foster's theorem. Bring's 29/60 (`BringFosterSunsetOperator.lean`, #10376) as a corollary.
2. Towers: Dirichlet problem, Kron reduction (Schur complement) preserving effective resistance, Rayleigh monotonicity, free/wired exhaustion limits as exact Dedekind cuts in ℚ.
3. The braid-word tower (owner's choice: Lam–Pylyavskyy electrical generators, levels mod hᵏ), and the harmonic characterisation: finite-energy solutions = wired + HD; π₀, b₁, ends, direct vs inverse limit.

Project thread: https://claude.ai/code/project/chan_01H9cBvdoT3vcjHkS7QAyTqg?thread=cmsg_01H9cBvdoT3vcjHkS7QAyTqgAnQViCC4Y3XwwLzkK1cynC
Session: https://claude.ai/code/session_01Qmmkt8iR3zW5rGTVD2kgPY
