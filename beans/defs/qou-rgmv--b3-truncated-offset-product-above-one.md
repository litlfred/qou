---
# qou-rgmv
$schema: bean/1.0.0
title: 'B3: truncated offset product tends to π²/6 − Li₂(1/x)'
status: completed
type: task
priority: normal
created_at: 2026-12-07T15:10:00Z
updated_at: 2026-12-22T13:40:00Z
parent: qou-adgd
---

Prove `(1 − q)·Σ_{j<J} −log(1 − q^(j+θ)) → π²/6 − Li₂(1/x)` when `q^J → 1/x` under the Faddeev scaling. This is the lower half of the product split at the resonance index. Follow `archimedeanLimit_band` (`ArchimedeanLimitBand.lean`), with the truncation handled like `archimedeanLimit_Ioo`.

Context: PR https://github.com/litlfred/qou/pull/12892, `docs/audits/2026-12-07-archimedean-limit-above-one.md` (proof route and progress table). Owner card 2026-12-07 14:16Z asked to state the off-resonance conjecture and try to prove it. Session https://claude.ai/code/session_01Qmmkt5578rmTPRfWrgoQPV.

_2026-12-22T11:04:03Z_ — Claimed by claude/project-thread-b1d7sm — pushed to cat/cat-harness/beans so sibling sessions see it before this branch has a PR (bean 35nj).

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Settled on branch `claude/project-thread-b1d7sm`, commit 444b8e376a by a different route: the truncated product is a quotient of two full-length products, because `w q^(K+1) = q/x` exactly (`lower_complete`, `QOU/Core/QPochhammerResonanceSplit.lean`; log form `log_partialProductLocal_split`, `QOU/Transcendental/MassTheory/ArchimedeanLimitAboveOne/OffResonanceLogSplit.lean`). So no truncated limit is stated on its own; its value `π²/6 − Li₂(1/x)` is B1 minus the proved limit at `1/x`. Axioms: `propext, Classical.choice, Quot.sound`. Strangler diff clean, KG check PASS. No PR yet: it waits for the owner card in this thread. Close this bean when the PR merges.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

PR #17226 (issue #17221). Owner tapped "Open it, merge when checked" (DR-1171).

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Completed: PR #17226 merged 2026-12-22T13:37Z (merge commit f77aa590c3).
