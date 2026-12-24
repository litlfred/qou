---
# qou-7cll
$schema: bean/1.0.0
title: 'Lean: shellVolume initial conditions disagree with prop:shell-structure-eigenvalues'
status: completed
type: task
tags:
    - narrative-proof
created_at: 2026-11-29T16:33:47Z
updated_at: 2026-12-21T22:40:00Z
parent: qou-uisz
---

predicted-spectra/shell-structure-eigenvalues.lean defines shellVolume q 0 = 1 and shellVolume q 1 = h/(q^{1/2}+q^{-1/2}) + 1 (convention-C z). The narrative now has V̂(0) = z, V̂(1) = z h + 1 with z = q³/(q²+1), from V̂(n) = z(T^n)_11 + (T^n)_21. Redefine shellVolume from T^n (or with these initial values), fix shell_zero, re-verify chebyshev_recurrence.

From the narrative-proof owner-items pass, 2026-11-29.

## 2026-12-21, backlog lane 2 (evening)

Branch `claude/project-thread-7qhxct` (commit dc1222fe44), pull request waiting for the owner's card. `shellVolume` starts at `markovZ q = q^3/(q^2+1)` and `z h + 1`; `shellVolume_eq_shellVolumeD` proves it equals z (T^n)_11 + (T^n)_21.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22: the owner tapped "Open it, bin the old file" (DR-1161). PR #17002 (issue #17001), head 2ef658befa, is with the merge steward.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22: PR #17002 is merged into main at 2ac0bf9141. Done: `shellVolume` has the narrative initial values and `shellVolume_eq_shellVolumeD` proves the transfer-matrix form.
