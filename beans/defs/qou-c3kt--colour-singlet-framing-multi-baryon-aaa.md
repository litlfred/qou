---
# qou-c3kt
title: 'Colour-singlet framing phase for multi-baryon singlets (A,A,A): fix R-matrix normalisation κ and strand twist t separately'
status: todo
type: task
priority: normal
tags:
    - 8f-colour
created_at: 2026-12-04T16:10:00Z
updated_at: 2026-12-04T16:10:00Z
parent: qou-8lxd
---

Follow-up to PR #11305 (`ColourSingletFramingPhase.lean`). On three strands the singlet equation fixes only ν = κ⁶t³ = q⁶. On 3A strands the singlet (A,A,A) has full-twist eigenvalue q^{2c}, c = (3A² − 9A)/2, and normalisation κ^{3A(3A−1)} t^{3A}, which needs κ and t separately. The duality relation θ_{W*} = θ_W with Λ²W ≅ W* gives κ²t = q², the same equation. Find one more categorical relation (e.g. the quantum trace of θ_W against dim_q W = [3]_q) and prove the (A,A,A) framing phase is 1 for all A. Tier standard. No empirical input.
