---
# qou-7cll
$schema: bean/1.0.0
title: 'Lean: shellVolume initial conditions disagree with prop:shell-structure-eigenvalues'
status: todo
type: task
tags:
    - narrative-proof
created_at: 2026-11-29T16:33:47Z
updated_at: 2026-11-29T16:33:47Z
parent: qou-uisz
---

predicted-spectra/shell-structure-eigenvalues.lean defines shellVolume q 0 = 1 and shellVolume q 1 = h/(q^{1/2}+q^{-1/2}) + 1 (convention-C z). The narrative now has V̂(0) = z, V̂(1) = z h + 1 with z = q³/(q²+1), from V̂(n) = z(T^n)_11 + (T^n)_21. Redefine shellVolume from T^n (or with these initial values), fix shell_zero, re-verify chebyshev_recurrence.

From the narrative-proof owner-items pass, 2026-11-29.
