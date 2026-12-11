---
name: np-em-shared-cell
description: 2026-12-03 n−p EM term on nucleus cell length (H-cell): c-free ratio −3^(1/3)/3; PR #10962, issue #10960
metadata:
  type: project
  modified: 2026-12-03T13:57:48.454Z
---
Thread "Derive EM terms of n–p gap" (beans qou-tcl1, qou-tcl3), 2026-12-03. Issue #10960, PR #10962, branch claude/project-thread-fmqxiv.
- Criterion N: EM energy = sector expectation; q=1 limit must be −1/3; the [2]^3 normalisation (E07 Δt_raw −0.757) gives −1/8, so it fails.
- H-cell (Lean class SharedCellCoulomb, no instance): nucleon = A=1 cell of size law c·λ̄_π·A^(1/3), same 0s shape f. Then EM(n−p)/ΔE_C(3He−3H) = −3^(1/3)/3, free of c, f, α, λ̄_π.
- Arms: c=1 −0.456 MeV, c³=3/2 −0.398. c-free × measured 0.7638 = −0.367 MeV, short of literature −0.58..−1.30. Scope (a). Missing: strand self-energy, magnetic term.
Related: [[np-typeb-kernel-results]]
