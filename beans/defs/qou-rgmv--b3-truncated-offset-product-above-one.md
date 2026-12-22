---
# qou-rgmv
$schema: bean/1.0.0
title: 'B3: truncated offset product tends to π²/6 − Li₂(1/x)'
status: in-progress
type: task
priority: normal
created_at: 2026-12-07T15:10:00Z
updated_at: 2026-12-22T11:04:03Z
parent: qou-adgd
---

Prove `(1 − q)·Σ_{j<J} −log(1 − q^(j+θ)) → π²/6 − Li₂(1/x)` when `q^J → 1/x` under the Faddeev scaling. This is the lower half of the product split at the resonance index. Follow `archimedeanLimit_band` (`ArchimedeanLimitBand.lean`), with the truncation handled like `archimedeanLimit_Ioo`.

Context: PR https://github.com/litlfred/qou/pull/12892, `docs/audits/2026-12-07-archimedean-limit-above-one.md` (proof route and progress table). Owner card 2026-12-07 14:16Z asked to state the off-resonance conjecture and try to prove it. Session https://claude.ai/code/session_01Qmmkt5578rmTPRfWrgoQPV.

_2026-12-22T11:04:03Z_ — Claimed by claude/project-thread-b1d7sm — pushed to cat/cat-harness/beans so sibling sessions see it before this branch has a PR (bean 35nj).
