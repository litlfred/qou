---
# qou-q04o
$schema: bean/1.0.0
title: Prove conj Borel-variable = loop proper-time (R2-core primary)
status: completed
type: feature
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-25T11:53:43Z
updated_at: 2026-12-27T16:01:24Z
parent: b9cj
---


Former title (before 2026-10-04, when this became a story under a programme epic): EPIC: prove conj Borel-variable = loop proper-time (R2-core primary)

## Progress Update (PR #8233)
- **Status**: `in-progress` (awaiting Merge Manager merge of `litlfred/qou#8233` at `0df1f54777395f7641371a1bd56d61fa352927af`).
- **Lean Formalization**: `QOU.QBeta.DilogCuspCancellationAndBorelProperTimeBrick.borel_variable_loop_proper_time_laplace_scaling_bijection` (Borel-variable to Schwinger loop-proper-time Laplace scaling bijection tau = alpha * zeta and unique unit-scale pin alpha = 1.)
- **80-dps Witness**: `computations/probes/dilog-cusp-cancellation-and-borel-proper-time-brick.witness.json` (`scriptHash: 3bb3c88effd9`, `scriptCommitSha: 162d2914798b1189f0082f4e029eb8fed83ca8ee`).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 — reconciled (resurgence lane, swarm qou-sfms)

Checked against origin/main 129211883: not completed, not superseded; stays todo.
The progress notes citing PR #8233 refer to batch PRs closed unmerged; their Lean files and witnesses are not on main.
Convention-D re-check (qou-3qla, docs/audits/2026-12-15-resurgence-arc-convention-d-recheck.md, PR #14606): see below.
Object is the alpha_EM R2-core loop measure, not the Q_beta ladder. R3 card proposes re-parenting it.
Grouped under theme R3 (infrastructure, re-homing, closing); cards in /mnt/project-files/milestone-drain-2026-12-15/conjectures-cards/resurgence-lane/.

## 2026-12-22 — re-homed (owner card R3)
Moved from qou-frzo to b9cj beside qou-5el3 (R2-core opt 1): its object is the alpha_EM loop measure, not resurgence.



## 2026-12-27 09:17Z claimed
Claimed by 'Derive shell closures and magic numbers'; starting from main, since PR 8233 was closed unmerged.



## 2026-12-27 09:28Z refuted as stated (conj:schwinger-measure-computational-time)
The objects: the loop measure is ς Tr' exp(−sΔ) ds/s on the Bring Jacobian. The series is the binding periods I(n)/n divided by N(n) = (n−1)!, with generating function exp(y + y²/2).
1. The loop's n-th moment is ς(n−1)! Σ μ^(−n) over the eigenvalues μ. If three consecutive moments equal (n−1)!, every μ is 1 and ς times the number of modes is 1. Proved over an ordered commutative ring, and over ℝ for infinitely many modes. A torus has different eigenvalues, so it fails. The July audits compared one mode with μ = 1, not the loop.
2. So ς = 1 is not forced for the loop; that needs exactly one mode.
3. After dividing by (n−1)!, the Laplace integral of the binding series over real s diverges for every real x ≠ 0, consistent with I(n) growing like √(n!).
What holds: for one mode the Borel variable is μs, so the factor changes from mode to mode. The uniqueness and convergence results for the single kernel stay. Proposal (section 5 of docs/audits/2026-12-27-borel-variable-loop-modes.md): retire or restate, on the text-fix owner card. Files: QOU/MassTheory/BorelVariableLoopModes and QOU/Transcendental/MassTheory/BorelProperTime/{InfiniteModes, BindingLaplaceDiverges}. Local commit 5bd897df48; bundle /mnt/project-files/borel-proper-time-2026-12-27/batch2.bundle.



## 2026-12-27 16:02Z: litlfred/qou#20706 merged (97609e3bc0)
Closed by the round-5 swarm manager. The work recorded above for this bean is now on main.
