---
# qou-gtvc
$schema: bean/1.0.0
title: 'Gromov–Thurston part (c): straight-simplex volume counting, Σ aσ vol(str σ) = Vol(M) and Vol(M) ≤ v‖M‖'
status: completed
type: task
priority: high
tags:
    - lean
created_at: 2026-12-23T09:15:00Z
updated_at: 2026-12-24T00:50:26Z
parent: qou-volg
---
Part (c) of the Gromov–Thurston split, which removes the `CoverMultiplicativeVolume` hypothesis from qou-volg.
- Plan: /mnt/project-files/gromov-thurston/PLAN.md.
- Interfaces: /mnt/project-files/gromov-thurston/INTERFACES.md.

Issue: #18166.
Branch: claude/project-thread-34brrr @ 6fcdb23a82, owned by the straight-simplex thread.

Theorem: `Geom.Quot.exists_fundamental_volume`.
- It is stated for any geometry, with no matrices.
- A closed quotient has a volume measure and an orientation such that Σ aσ vol(str σ) = Vol(M) for every real fundamental cycle.
- It gives Vol(M) ≤ v‖M‖.

New block: `prop:straight-volume-fundamental-cycle`.

State, 2026-12-23 09:01Z:
- The Lean compiles with standard axioms only.
- The final rule checks and an independent reading are running.
- No PR yet: the owner is asked first.

Stacks on these PRs:
- #18151, singular excision;
- #18129, spheres and local homology of manifolds;
- #18170, the fundamental class.

Part (d), smearing (‖M‖ ≤ Vol/v₃), is a separate sibling thread.

2026-12-24: closed after a reread of its conditions on main 6dec31ca1a8 (thread "Clear the stabilization platform chores"); no sorry, axiom or native_decide in the files named (text scan). prop:straight-volume-fundamental-cycle is on main with its proof and refers to MathlibExt.StraightDegree.Geom.Quot.exists_fundamental_volume.
