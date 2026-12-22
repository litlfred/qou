---
# qou-j3dk
$schema: bean/1.0.0
title: Does the braid mirror act on the Hurwitz dart walk as Bring's reflection?
status: completed
type: task
tags:
    - github-issue
    - filed-2026-12-22
created_at: 2026-12-22T11:22:11Z
updated_at: 2026-12-22T14:35:00Z
parent: b9cj
---

Mirrors GitHub issue https://github.com/litlfred/qou/issues/14218 (#14218). Filed 2026-12-22 when the owner chose "File all of them" for open research with no bean. Read the issue for its current state before working; if it is already done, close both with quoted evidence.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Completed, answer no (scope (a), for this walk construction). `docs/audits/2026-12-13-braid-mirror-vs-bring-reflection.md`, on main through PR #14207 (merged 2026-12-14): "The braid mirror does not act on the dart-walk classes as Bring's reflection, at τ_B or after any fixed change of triple." The induced permutation of the 720 triples matches the reflection on only 52. What does hold is proved in Lean for any group (`MathlibExt/HurwitzInversionMirror.lean`): inversion intertwines the Hurwitz action with mirror-then-swap. Not recomputed today.
