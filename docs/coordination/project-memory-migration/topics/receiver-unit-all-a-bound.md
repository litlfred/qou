---
name: receiver-unit-all-a-bound
description: 2026-12-04 all-A bound for the sequential-capture defect (issue #11186, PR #11187): bounded degree yes, complete graph no; cumulant signs alternate
metadata:
  type: project
---
- PR #11187 (issue #11186), branch claude/project-thread-vbau8g. Audit docs/audits/2026-12-04-receiver-unit-all-a-bound.md; prereg also in project files receiver-unit-bound/.
- Signed A=4 cumulants at q0, z_D: pairs +5.424e-5, triangles −1.913e-5, same-receiver triple −7.99e-7 (alternating; round 5 used abs values).
- B1 (Conditional): bounded degree d ⇒ extensive defect for every A; sizes ≤3 OK to d ≤ 471; sizes ≥4 open (crude lattice-animal + geometric ρ=0.0147 covers only d ≤ 8).
- B2: complete graph has C(A,3) pairs and C(A,3) triangles (Lean ReceiverUnitCount, sorry-free); receiver unit (Reading) makes growth linear in k, still superextensive.
- U6 open: predicts size-4 same-receiver K−1 > 0, ~1.18e-8 (x3); waits on sequential-capture thread A=5 run.
- Lean setup: symlink ~/.elan/toolchains/leanprover--lean4---v4.24.0 to lean-4.24.0-linux so scripts/lean-direct-env.sh finds it.
See [[sequential-capture-variance]].
