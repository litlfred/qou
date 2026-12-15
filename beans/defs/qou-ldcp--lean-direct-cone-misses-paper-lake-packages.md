---
# qou-ldcp
$schema: bean/1.0.0
title: lean-direct-cone.sh builds LEAN_PATH from root .lake/packages only, misses the paper-tree packages
status: completed
type: bug
priority: normal
created_at: 2026-12-01T09:55:01Z
updated_at: 2026-12-15T00:15:37Z
parent: qou-trd0
---

Found 2026-12-01 by F12 (epic qou-mfx2, PR #10635), reported to the M_tower lead, filed on the lead's ask.

## Symptom
`scripts/lean-direct-cone.sh QOU.MassTheory.MTower.ColourFidelity` failed with
`unknown module prefix 'Mathlib'`. Search path printed: only
`folio/quantum-observable-universe/lean/.lake/build/lib/lean` and the toolchain lib.

## Cause
Lines 42-48 build LEAN_PATH from `$ROOT/.lake/packages/*/.lake/build/lib/lean` and
`$ROOT/folio/*/lean/.lake/build/lib/lean`. In this container the Mathlib/Batteries/Aesop/Qq
oleans live under `folio/quantum-observable-universe/lean/.lake/packages/*/.lake/build/lib/lean`
(the paper Lake workspace), and `$ROOT/.lake/packages` does not exist. So no package dir is added.

## Workaround used
Set LEAN_PATH by hand from `$LEANDIR/.lake/build/lib/lean` plus
`$LEANDIR/.lake/packages/*/.lake/build/lib/lean`, then `lean -DautoImplicit=false -s 65536 <f> -o <olean>`.

## Proposed fix (not applied)
Also glob `$LEANDIR/.lake/packages/*/.lake/build/lib/lean` (dedup). Check `scripts/lean-direct-env.sh`
and the sweep scripts for the same assumption. Measure before fixing which tree the session-start
restore populates (root vs paper), since that decides which glob is primary.


## 2026-12-03 — parent repaired (stability hygiene, session_0151ZZJy1AVkFZ7kVUxgipSw)

Parent `(none)` -> `qou-trd0`. It was an orphan; it is a defect in a Lean verification helper, which is QA-gate integrity (`qou-trd0`). Same rule as the owner-approved 2026-11-22 cleanup in `qou-w3yy` (nearest legal ancestor; orphans to a topical epic). No content change.

## 2026-12-14 — claimed (Stability backlog drain, qou-sfms batch D, session https://claude.ai/code/session_01Qmmkt79rT34hnuXQKJKy76)

Fixed in PR #14483 (issue #14478), head 5ae8f86035: both `lean-direct-cone.sh` and `lean-direct-env.sh` now glob the paper Lake workspace's packages as well as the root one, each directory once. Checked on a scratch tree. Close when #14483 merges.

## 2026-12-15 — completed

PR #14483 merged (f73561840e): `scripts/lean-direct-cone.sh` and `scripts/lean-direct-env.sh` take package oleans from the paper Lake workspace as well as the root one.
