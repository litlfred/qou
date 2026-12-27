---
# qou-geoq
$schema: bean/1.0.0
title: 'Correct the Joukowski remark: the six branch points form three reciprocal pairs, and z = 1, −1 are not among them'
status: completed
type: task
priority: high
tags:
    - bring-geometry
    - needs-owner
created_at: 2026-12-27T04:20:00Z
updated_at: 2026-12-27T05:55:00Z
parent: qou-geoc
---

**Error in the paper.** `brings-surface/bring-joukowski-aw3-q-heun-accessory-remark.md` says the six branch points are two fixed cusps {+1, −1} plus two reciprocal pairs, folding to four points under z + 1/z.
Checked exactly for this bean: the discriminant D(z) of the colour cubic satisfies D(z) = z⁶D(1/z) and D(z) = −z³(16w³ + 24w² − 13w + 2) with w = z + 1/z. D(1) = −200 and D(−1) = −4 (sign as normalised here), so ±1 are not branch points. The six points form **three** reciprocal pairs and fold to **three** points. `colour-cubic-inversion-symmetry.md` already says this, with Lean.
So "six branch points descend to four singularities" fails as stated. `OpenInterfaceClosures.bring_joukowski_bar_folding` proves only the count 2 + 4 → 4. If the ramification points w = ±2 of the folding are added, one gets five marked points, not four.
Also: the remark cites lem:bring-map-euler-characteristic, which says nothing about branch points; and these six points belong to the projection z = x₀/x₁, not to the degree-3 map, which has twelve.
Same premise in bean qou-qs2b (P₆ with factors W − 2, W + 2), which should not be formalised as written. `2026-12-16-eightfold-t29tube-3genfilters-qbring.md` calls the projection degree 4 with ramification 14; on the equations z has degree 6 and ramification 18.
**Content change: ask litlfred first.**

Notes of 2026-12-27: `/mnt/project-files/proton-twelve-2026-12-27/` (`joint-diagram.md`, `bring-tiling.md`, `pre-archimedean.md`, `reeb-charge.md`).

## Done when

litlfred has chosen how to correct the remark, and the page, its Lean reference and qou-qs2b agree.

## Pull request, 2026-12-27

litlfred chose "Correct the first item". Done in [PR 20437](https://github.com/litlfred/qou/pull/20437), draft.

The same claim is still in `spacetime-aw3-unimodular-td-pachner` (item 2 and its proof) and in the docstrings of `OpenInterfaceClosures.lean`. Changing a theorem page needs its own answer from litlfred.

## The theorem page, 2026-12-27

litlfred chose "Replace with the true count" for item 2 of `spacetime-aw3-unimodular-td-pachner`. The count is proved in Lean (`bring_branch_points_fold_to_three`) and added to PR 20437.

## Merged, 2026-12-27

[PR 20437](https://github.com/litlfred/qou/pull/20437) is on main. The remark, the theorem page, its proof and the Lean comments agree.
