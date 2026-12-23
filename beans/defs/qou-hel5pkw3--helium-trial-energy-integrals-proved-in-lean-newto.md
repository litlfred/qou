---
# qou-hel5pkw3
$schema: bean/1.0.0
title: 'Helium trial energy: integrals proved in Lean (Newton''s shell theorem, repulsion 5/8)'
status: completed
type: task
priority: high
created_at: 2026-12-23T06:46:08Z
updated_at: 2026-12-23T14:19:36Z
---

Issue #18026. `helium-scale-balance` cited the integrals behind the trial energy; they are now proved.

Done: NewtonShell.lean (radial densities on ℝ³), HeliumHartree.lean (`helium_hartree`, repulsion 5c/8 over ℝ³ × ℝ³, minimum −(Z − 5/16)²), text rewritten. Standard axioms only. Branch lane2-surreal (bundle in /mnt/project-files/lane2-bundle-2026-12-22/next-pr.bundle).

## Done when
Independent reading passes and the PR is on main.


## 2026-12-23, backlog lane 2 (evening)

PR #18038 (https://github.com/litlfred/qou/pull/18038) merged into main at 2026-12-23T13:58:23Z, merge commit ad16360a258537b5e0560f2ca74ceba51cd7f9bf (card "Open and merge all", DR-1853). On its head 5199a75e75: 2,071 Lean modules compile with 0 errors, KG-UPDATE and paper-preflight pass, standard axioms only, independent reading done. helium_hartree and the shell theorem are on main with the rewritten text; the reading passed. Done.
