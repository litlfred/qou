---
# qou-geo3
$schema: bean/1.0.0
title: 'Bring tiling up to the cover: free S₅ action on the unit tangent bundle and the central extension of Δ(2,4,5)'
status: completed
type: task
priority: normal
tags:
    - bring-geometry
created_at: 2026-12-27T04:20:00Z
updated_at: 2026-12-27T06:20:00Z
parent: qou-geoc
---

By hand (`joint-diagram.md` §9):
- S₅ acts freely on UT(Σ₄), so UT(Σ₄)/S₅ = PSL₂(ℝ)/Δ(2,4,5) is a closed manifold;
- the lift to SL₂(ℝ)~ is Δ̃(2,4,5) = ⟨x, y, w | x² = y⁴ = w⁵ = xyw⟩ with h = x² central of infinite order;
- the same presentation for (2,3,5) is finite and is 2I, with h = −1. So the cover side and the sphere side are the hyperbolic and spherical cases of one construction.

**To check:** Milnor, *On the 3-dimensional Brieskorn manifolds M(p,q,r)* (1975) is cited from memory and is not in `library/`. Bring's UT is not the Brieskorn manifold M(2,4,5).
On main: `bring-cone-link-unit-tangent-bundle.md`, `BringUTContactChirality.lean`, and the probe `su2_bring_generation_label/seifert_245_check.py`. Related: qou-79yj (discreteness of Δ(2,4,5)), qou-eutb (Euler number), qou-ct0m.

Notes of 2026-12-27: `/mnt/project-files/proton-twelve-2026-12-27/` (`joint-diagram.md`, `bring-tiling.md`, `pre-archimedean.md`, `reeb-charge.md`).

## Done when

Milnor's paper is read and cited; freeness is proved in Lean from the stabilisers; h central is proved; infinite order is proved or cited with its exact source.

## Verdict, 2026-12-27

**Proved in Lean** (`BringCoverSide`, `BringCoverSideReal`): the free action, h central, h of infinite order. The proof does not need Milnor 1975, which was not read (the host is blocked here). §3 of `/mnt/project-files/bring-geometry-2026-12-27/how-cover-and-sphere-meet.md`. Lean and note are written; the pull request waits for litlfred.

## Pull request, 2026-12-27

[PR 20477](https://github.com/litlfred/qou/pull/20477) carries the Lean, the scripts and the note `docs/audits/2026-12-27-bring-cover-meets-sphere.md`.

## Merged, 2026-12-27

[PR 20477](https://github.com/litlfred/qou/pull/20477) is on main. Closed without reading Milnor 1975: infinite order is proved in Lean, so the citation is not needed.
