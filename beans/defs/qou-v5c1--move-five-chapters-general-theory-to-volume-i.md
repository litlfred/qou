---
# qou-v5c1
$schema: bean/1.0.0
title: Move the general theory of five Volume II chapters to Volume I
status: in-progress
type: feature
priority: high
tags:
    - reorg-2026-12-29
created_at: 2026-12-29T16:38:00Z
updated_at: 2026-12-29T19:08:00Z
related: [qou-es2v]
---

**Status 2026-12-29 19:08Z: step 1 is PR 21590 (open, waits for the owner).** The axiom PRs are in main. The large moves are held.

Chapters: gravity-spacetime, fluid-dynamics, stochastic-mechanics, information-theory, measurement-observation. 290 of 384 blocks move to Volume I; 94 go to the matching Volume II chapters.

- **Plan:** https://claude.ai/artifact/UTopJnQH21z3V6DJCeM88r
- **Per-block data:** project files, `volume-reorg-2026-12-29/allocation.json` (destination per block, links to cut, blocks to reword), computed on main 3394c30066.
- **Owner approval:** 2026-12-29 16:06:49Z, card cmsg_01CLiYvjTLE97k3bqmy2GDQMXZ2H6a4wnk6VpQMHgfkan8, option "Yes, with both definitions". Covers the whole plan and two definition changes. Each PR goes to the owner before it merges; this is no merge grant.
- **Thread:** https://claude.ai/code/project/chan_01CLiYvjTLE97k3bqmy2GDQM?thread=cmsg_01CLiYvjTLE97k3bqmy2GDQMC7pjtPu4BsHyxGdBJ8FDgh

## Waits on

- PRs 21572, 21578, 21579, 21562, 21590 and the PR for 21541, 21544 and 21559; then the notation PR (branch claude/empty-strand-notation-2026-12-29, thread "Unify the time operator notion"), which goes before the moves and will message the thread.
- **Overlap with qou-es2v (found after the approval, not in the plan).** Draft PRs 21452 and 21460 already move part of information-theory into new Volume I chapters `information` and `computation`, under an owner approval of 2026-12-28. Build the information step on those chapters; do not make a second one. PR 21448 also edits information-theory. Recompute the allocation after they land.

## Steps, one PR each

- [x] PR 21590: cut 7 unused `uses` links (3 more are cut by 21452 and 21460) and change the 2 definitions (`bundle-initial-conditions`, `bundle-isotopy-equivalence`: hadron becomes `def:localized-knot`)
- [ ] Re-run the dependency check on the new main
- [ ] Move the 94 blocks into their Volume II chapters
- [ ] Move the general results that movers cite up from later chapters
- [ ] Fluid dynamics to Volume I
- [ ] Gravity and stochastic mechanics into mechanics-of-the-aether
- [ ] Information, on top of qou-es2v
- [ ] Measurement to Volume I

## Unchecked

- The split comes from `uses` edges and a scan for particle words; the 290 blocks have not been reread one by one.
- What the shared `QOU.*` Lean modules import. Checked: the 34 moving `.lean` files import no Volume II or III paper file.
- Final axiom wording (N1 with Ad(A) ≠ 0 is quoted by swampland-no-global-symmetry).

## Trap

`gauge-conformal-invariance.lean` and `spectrahedral-phase-collapse.lean` are in `docs/audits/matrix-use-baseline.json`, so they cannot move; `gabriels-horn-differential-redshift` waits on them.
