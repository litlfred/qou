---
# qou-7795
$schema: bean/1.0.0
title: z_N = twist/dimension from the kink identity; N32 mirror-vs-dual
status: completed
type: task
tags:
    - github-issue
    - filed-2026-12-22
created_at: 2026-12-22T11:22:12Z
updated_at: 2026-12-22T14:35:00Z
parent: b9cj
---

Mirrors GitHub issue https://github.com/litlfred/qou/issues/13921 (#13921). Filed 2026-12-22 when the owner chose "File all of them" for open research with no bean. Read the issue for its current state before working; if it is already done, close both with quoted evidence.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Completed; every part of issue #13921 is on main. Kink identity and opposite kink: `kink_identity`, `opposite_kink` (`QOU/PreTranscription/T2KinkTwistDimension.lean`). z_N: `docs/audits/2026-12-12-z-n-twist-over-dimension-and-n32.md`, "z_N is not a free Reading once the rank N (N46) and the two-summand decomposition are given". N32, mirror against dual: same audit, "antiparticle = mirror, not dual"; the negative curl it depended on is proved in every ribbon category (`T0NegativeKinkLemma.lean`, audit 2026-12-15). N32 itself stays a named choice, as the introduction says. Not recompiled today.
