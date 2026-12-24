---
# qou-ikc9
$schema: bean/1.0.0
title: 'B2: first-factor estimate for the off-resonance limit above x = 1'
status: completed
type: task
priority: normal
created_at: 2026-12-07T15:10:00Z
updated_at: 2026-12-22T13:40:00Z
parent: qou-adgd
---

Prove `(1 − q)·|log(1 − q^θ)| → 0` as `q → 1⁻`, uniformly for `θ` bounded away from 0 (equivalently `|1 − x qᵏ| ≥ η(1 − q)` at the nearest resonance). This is where `η` of `OffResonanceArchimedeanLimit` enters.

Context: PR https://github.com/litlfred/qou/pull/12892, `docs/audits/2026-12-07-archimedean-limit-above-one.md` (proof route and progress table). Owner card 2026-12-07 14:16Z asked to state the off-resonance conjecture and try to prove it. Session https://claude.ai/code/session_01Qmmkt5578rmTPRfWrgoQPV.

_2026-12-22T11:03:49Z_ — Claimed by claude/project-thread-b1d7sm — pushed to cat/cat-harness/beans so sibling sessions see it before this branch has a PR (bean 35nj).

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Proved on branch `claude/project-thread-b1d7sm`, commit 444b8e376a: `rescaled_log_factor_small` in `QOU/Transcendental/MassTheory/ArchimedeanLimitAboveOne/OffResonanceFirstFactor.lean`: for `c > 0`, `(1 - q) log t → 0` uniformly for `c(1 - q) ≤ t ≤ 1`. Axioms: `propext, Classical.choice, Quot.sound`. Strangler diff clean, KG check PASS. No PR yet: it waits for the owner card in this thread. Close this bean when the PR merges.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

PR #17226 (issue #17221). Owner tapped "Open it, merge when checked" (DR-1171).

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Completed: PR #17226 merged 2026-12-22T13:37Z (merge commit f77aa590c3).
