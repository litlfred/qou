---
# qou-ywrz
$schema: bean/1.0.0
title: 'Futer–Guéritaud: connect the complete-metric hypotheses to the quotient manifold, and construct the incomplete metrics'
status: completed
type: task
priority: normal
tags:
    - cited-result
created_at: 2026-12-23T22:51:27Z
updated_at: 2026-12-24T07:47:22Z
parent: qou-5vkl
---

Follow-up to qou-ofs4 and qou-evb4 (PR 18518). In the Lean, "complete metric" means the hypotheses of Poincaré's polyhedron theorem, not the quotient hyperbolic manifold, and the incomplete metrics are not constructed. Done when: the quotient manifold is built from those hypotheses (Poincaré's theorem) and shown complete, or the gap is stated as a named cited step with a tracking bean. Lean only; no prediction.



2026-12-23 22:54Z: claimed by "Prove volume additivity over blocks". Plan: combine gluedSimplices_isHyperbolic (on main) with isCritical_iff_complete.



2026-12-24 00:07Z: done in two Lean-only PRs, both with the steward (issue 18568). PR 18569 (head 1b6b5613d470): at a critical point of the volume, the glued space is a complete finite-volume hyperbolic manifold, a quotient of H³, and its volume is the critical value. PR 18573 (head ddee6370564f): the edge equations alone give a hyperbolic structure, which is complete (developing map bijective) exactly when the completeness equations hold. Still open: that the glued ideal tetrahedra are homeomorphic to the glued simplices when the structure is incomplete. Close this bean once both PRs merge.



## 2026-12-24 07:41Z closed
PRs 18569 and 18573 are merged.
