---
# qou-khl3
$schema: bean/1.0.0
title: "Arnold's theorem (helicity is the mean asymptotic linking number) on S^3 with any volume form: Lean proof"
status: completed
type: task
priority: normal
created_at: 2026-12-23T03:55:00Z
updated_at: 2026-12-23T03:55:00Z
parent: qou-khl1
---

2026-12-23 03:55Z: proved in Lean (`MathlibExt.ArnoldSphere.arnold_sphere`) for every positive C^1 volume form and every field with a C^2 potential: existence of the flow, the orbit of the pole is null, L^1 convergence of the normalised linking integrals as S and T go to infinity independently, integral of the limit = helicity for every C^2 potential. `exists_int_chartOrbit`: the linking integrals of disjoint loops are integers. Axioms propext, Classical.choice, Quot.sound. Files: /mnt/project-files/arnold-sphere-lean-2026-12-23/. Text for review: https://claude.ai/artifact/S3e6iRodBpWUC2BwngCjDB.

Depends on qou-khl1 and qou-khl2 (their Lean files).

2026-12-23 04:25Z: also for every measurable system of short paths with bounded lengths on S^3 and bounded absolute Gauss integrals of two paths, with one limit for all systems (`arnold_sphere_paths`).

Open: that the shortest geodesics of a Riemannian metric (Khesin 2003, Section 3.4) are such a system, already for the round metric. The area formula of the crossing-number thread (`MathlibExt.lintegral_toSphere_encard_eq_lintegral_abs_det`) bounds the Gauss integral of two arcs by the number of directions, which would settle the round metric. Perelman's theorem is cited.

## Done when

The owner has answered the card, and the pull request it approves, if any, is merged.

2026-12-23 07:25Z: approved by litlfred (DR-2072), https://github.com/litlfred/qou/pull/18068 (issue 18067).

Merged in https://github.com/litlfred/qou/pull/18068 on 2026-12-23.
