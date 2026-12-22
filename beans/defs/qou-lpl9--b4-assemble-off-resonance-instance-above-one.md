---
# qou-lpl9
$schema: bean/1.0.0
title: 'B4: assemble an instance of OffResonanceArchimedeanLimit'
status: completed
type: task
priority: normal
created_at: 2026-12-07T15:10:00Z
updated_at: 2026-12-22T13:40:00Z
parent: qou-adgd
---

Split `D_n(x; q)` at `s = log x / (−log q)`. Write `1 − x qᵏ = −x qᵏ (1 − x⁻¹ q⁻ᵏ)` for `k < s`, sum the linear terms (`→ log²x/2`), and combine B1 (`archimedeanLimit_band`), B2 and B3 into `instance : OffResonanceArchimedeanLimit x η` for `x > 1`, `η > 0`. Mind the strangler: keep one theorem per module, with helpers inline.

Context: PR https://github.com/litlfred/qou/pull/12892, `docs/audits/2026-12-07-archimedean-limit-above-one.md` (proof route and progress table). Owner card 2026-12-07 14:16Z asked to state the off-resonance conjecture and try to prove it. Session https://claude.ai/code/session_01Qmmkt5578rmTPRfWrgoQPV.

_2026-12-22T11:04:20Z_ — Claimed by claude/project-thread-b1d7sm — pushed to cat/cat-harness/beans so sibling sessions see it before this branch has a PR (bean 35nj).

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Proved on branch `claude/project-thread-b1d7sm`, commit 444b8e376a: `offResonanceArchimedeanLimit : 1 < x → 0 < η → OffResonanceArchimedeanLimit x η` in `QOU/Transcendental/MassTheory/ArchimedeanLimitAboveOne/OffResonanceLimit.lean`. Axioms: `propext, Classical.choice, Quot.sound`. Strangler diff clean, KG check PASS. No PR yet: it waits for the owner card in this thread. Close this bean when the PR merges. The paper block `conj:dilogarithm-archimedean-limit` still calls the limit open; that text needs the owner.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

PR #17226 (issue #17221). Owner tapped "Open it, merge when checked" (DR-1171).

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Completed: PR #17226 merged 2026-12-22T13:37Z (merge commit f77aa590c3).
