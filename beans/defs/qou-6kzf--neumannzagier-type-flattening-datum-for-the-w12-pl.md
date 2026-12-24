---
# qou-6kzf
$schema: bean/1.0.0
title: Neumann–Zagier-type flattening datum for the W12 plumbing star (Lean, core-only)
status: completed
type: task
tags:
    - github-issue
    - filed-2026-12-22
created_at: 2026-12-22T11:22:15Z
updated_at: 2026-12-22T22:27:00Z
parent: qou-rtxm
---

Mirrors GitHub issue https://github.com/litlfred/qou/issues/12477 (#12477). Filed 2026-12-22 when the owner chose "File all of them" for open research with no bean. Read the issue for its current state before working; if it is already done, close both with quoted evidence.

- 2026-12-22 claimed by thread "Work the backlog, lane 3 of 3 (evening)": Lean for the plumbing datum (Q, I) of the W12 star: symplectic completion and Lagrangian graph for any symmetric Q, the flattening torsor, and coker Q = Z/5 with the canonical-class flattening. No PR before an owner card.

- 2026-12-22 (lane 3): proved, sorry-free, standard axioms. `QOU.BringsSurface.PlumbingFlattening` (`lean/QOU/BringsSurface/W12PlumbingFlattening.lean`, local branch, copy in /mnt/project-files/backlog-lanes-2026-12-22-lane3/w12/): the graph of Q is Lagrangian iff Q is symmetric, the shear is symplectic, flattenings are a torsor (any commutative ring); for the W12 star, Smith form diag(1,1,1,5), coker Q = Z/5, and the adjunction class has the unique flattening (-2,-1,-1,-1) with second part 0. Waits for an owner card; close this and #12477 after the merge.

- 2026-12-22 (lane 3): in PR #17443 (owner card "Open the PR", DR-1894). Close after the merge.

- 2026-12-22T22:19:36Z: merged in PR #17443 (38b616907a). Closed by thread "Work the backlog, lane 3 of 3 (evening)".
