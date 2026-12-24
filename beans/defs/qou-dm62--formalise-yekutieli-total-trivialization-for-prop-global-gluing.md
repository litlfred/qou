---
# qou-dm62
$schema: bean/1.0.0
title: 'Formalise Yekutieli Thm 7.2 / Cor 7.5 (smooth case) in Lean (prop:global-gluing, provedIn)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-11T19:33:21Z
updated_at: 2026-12-22T22:27:00Z
parent: qou-pcit
---

prop:global-gluing (folio/quantum-observable-universe/lifting-and-descent/global-gluing.ts) is provedIn yekutieli2015-twisted-dq (arXiv:0905.0488), Thm 7.2 (total trivialization) and Cor 7.5, with Ex. 2.5 (on a differentiable manifold every open set is O-acyclic), branch claude/rc-drain-oth3-2026-12-11. Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". The current Lean QOU.Torsion.global_gluing only reads a ring structure off a structure field and does not formalise the statement.

## Task

Formalise, for a twisted R-deformation of a sheaf of commutative algebras whose gauge gerbe is pronilpotent with layers banded by O-modules, that H^2 = 0 gives a global object and H^1 = 0 makes the groupoid of global objects connected; specialise to fine sheaves (smooth manifolds). Mathlib has sheaf cohomology only in part; a Cech-level version over a fixed acyclic cover is acceptable.

## Done when

Lean proves items 1 and 2 of prop:global-gluing as stated, and lean.ref points at it.

2026-12-11 (owner card "Cite + Lean bean", class-C apply on branch claude/zealous-hamilton-52mnnf): prop:global-gluing given provedIn yekutieli2015-twisted-dq (Thm 7.2, Cor 7.5, Ex. 2.5) and tracking [qou-dm62]; the apply TSV proposed yekutieli2010 (Central Extensions of Gerbes), which does not prove the gluing, so the key above was used. lean.ref QOU.Torsion.global_gluing relabelled a wrapper.

## 2026-12-22T15:11:57Z (thread "Work the backlog, lane 3 of 3 (evening)", https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW)

Claimed (round 5, lane R5-N2).

## 2026-12-22T15:58:04Z (thread "Work the backlog, lane 3 of 3 (evening)", https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW)

Done on a local branch for one-parameter formal deformations of smooth functions on a fixed cover: QOU.LiftingDescent.global_gluing_smooth (existence, glued sheaf, uniqueness). Not in Lean: general parameter algebras, change of cover, item 3. Waiting for the owner's card to open the PR (not on main yet).

- 2026-12-22 (lane 3): in PR #17443 (owner card "Open the PR", DR-1894). Close after the merge.

- 2026-12-22T22:19:36Z: merged in PR #17443 (38b616907a). Closed by thread "Work the backlog, lane 3 of 3 (evening)".
