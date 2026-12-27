---
# qou-u8sr
$schema: bean/1.0.0
title: 'Conjecture: rank-naturality of the fibre braiding (s + r = n^2, s - r = n)'
status: completed
type: task
tags:
    - result-completeness
created_at: 2026-12-08T00:28:49Z
updated_at: 2026-12-27T03:14:00Z
parent: qou-u3jb
---

Block conj:fibre-rank-naturality. Would prove it: derive the channel ranks of the fibre braiding on V (x) V from the construction of the aether category and its fibre functor (open question litlfred/qou#12554), giving s + r = n^2 and s - r = n; e.g. by a deformation argument that the ranks equal those of the symmetric point. Would refute it: a fibre functor on a braided category of the framework type whose two spectral channels have other ranks (the explicit three-dimensional (8,1) model already violates it but is not shown to be of framework type).

2026-12-27: claimed by thread "Complete the universe chapter, blocks A–M" (session_01Qmmkt4rWNKiWgFepCMM6CW), issue #20316, branch claude/channel-ranks.

2026-12-27: done, PR #20331 merged (cb6038d846). The conjecture was false as worded (graded modules of rank 1|1 have channel ranks 2 and 2). thm:channel-ranks replaces it: for a quantum observable universe with a free fibre of finite rank, n = 2 and the ranks are 3 and 1. Owner card tap 2026-12-27 01:02Z, "Replace the conjecture", DR-3040.
