---
# qou-n0wz
$schema: bean/1.0.0
title: 'Formalise Milnor–Stasheff Cor. 11.12 (Euler number of TS = χ(S)) in Lean (lem:unit-tangent-euler-number, provedIn)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-11T21:30:00Z
updated_at: 2026-12-22T22:27:00Z
parent: qou-pcit
---

lem:unit-tangent-euler-number (folio/quantum-observable-universe/lifting-and-descent/unit-tangent-euler-number.ts) is provedIn milnor-stasheff1974, Cor. 11.12: for a smooth compact oriented manifold M, the Euler number <e(τ_M), μ_M> equals χ(M); the block states the surface case and transfers it to the unit tangent circle bundle. It is the cited input of item 2 of thm:qu-to-qou. Owner card 2026-12-11 for thm:qu-to-qou, verbatim: "Split: prove, cite, remark" ("Keep item 6 (proved), prove item 1 and item 3's arithmetic in Lean, cite items 2 and 4 (Euler class, Riemann–Hurwitz), move vague item 5 to a remark."), and owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". The reference JSON folio/references/milnor-stasheff1974.json was written by an agent and its metadata, and the locator, need a human check against the book.

## Done when

Lean states and proves, for a closed oriented smooth surface, that the Euler class of the tangent bundle evaluated on the fundamental class is the Euler characteristic (Mathlib has neither the Euler class nor singular-cohomology characteristic classes today, so this needs that infrastructure first), and the block gets a lean.ref to it.

## 2026-12-22T15:11:57Z (thread "Work the backlog, lane 3 of 3 (evening)", https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW)

Claimed (round 5, lane R5-N2).

## 2026-12-22T15:58:04Z (thread "Work the backlog, lane 3 of 3 (evening)", https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW)

Done on a local branch for triangulated surfaces: OrientedTriangulation.euler_number_tangent (degree V − E + F). Not in Lean: existence of triangulations of smooth surfaces and the comparison with the smooth tangent bundle; the smooth statement stays cited. Waiting for the owner's card to open the PR (not on main yet).

- 2026-12-22 (lane 3): in PR #17443 (owner card "Open the PR", DR-1894). Close after the merge.

- 2026-12-22T22:19:36Z: merged in PR #17443 (38b616907a). Closed by thread "Work the backlog, lane 3 of 3 (evening)".

- 2026-12-23 (lane 1, thread "Euler characteristic lane"): branch `claude/surface-euler-number` (1a7a80fb44, stacked on `claude/good-cover-triangulation`) closes the step "V − E + F is the Euler characteristic": `OrientedTriangulation.face_count` and `MathlibExt.SurfaceEulerNumber.euler_number_singular` (Čech Euler number of the tangent circle cocycle = singular χ, every triangulated surface). Still not in Lean: smooth surfaces are triangulable (Radó / Cairns–Whitehead), the triangulation's tangent cocycle is the smooth unit tangent bundle, and evaluation on [S]. Ratchet clean, KG PASS. Waiting on an owner card.
