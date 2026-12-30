---
# qou-v5c1
$schema: bean/1.0.0
title: Move the general theory of five Volume II chapters to Volume I
status: todo
type: feature
priority: high
tags:
    - reorg-2026-12-29
created_at: 2026-12-29T16:38:00Z
updated_at: 2026-12-30T00:01:49Z
related: [qou-es2v]
parent: qou-aajn
---

**Status 2026-12-29 20:20Z: handed over; nobody is working on this now** (owner, 20:18Z: "agent taking over. stand down."). Step 1 is done: PR 21590 merged to main at 19:23Z. No branch or PR is open. The large moves have not started; they wait for the notation PR (see Waits on).

**To pick up:** read the plan linked below, then re-run the dependency check on the new main. The per-block data predates PR 21590 and the axiom PRs. Keep `def:braid-inertial-mass` valid as a label: PR 21562 points row N74 of the named choices at it. When rewording, write `\emptystrand` for the unit and `\unknot` for the unknot, and say "the vacuum loop". The project-file scripts read a scratch path (`/tmp/plan`), so copy them there first.

Chapters: gravity-spacetime, fluid-dynamics, stochastic-mechanics, information-theory, measurement-observation. 290 of 384 blocks move to Volume I; 94 go to the matching Volume II chapters.

- **Plan:** https://claude.ai/artifact/UTopJnQH21z3V6DJCeM88r
- **Per-block data:** `beans/notes/qou-v5c1-allocation.json` on this branch, copied from project files `volume-reorg-2026-12-29/allocation.json` (destination per block, links to cut, blocks to reword), computed on main 3394c30066.
- **Owner approval:** 2026-12-29 16:06:49Z, card cmsg_01CLiYvjTLE97k3bqmy2GDQMXZ2H6a4wnk6VpQMHgfkan8, option "Yes, with both definitions". Covers the whole plan and two definition changes. Each PR goes to the owner before it merges; this is no merge grant.
- **Thread:** https://claude.ai/code/project/chan_01CLiYvjTLE97k3bqmy2GDQM?thread=cmsg_01CLiYvjTLE97k3bqmy2GDQMC7pjtPu4BsHyxGdBJ8FDgh

## Waits on

- PRs 21572, 21578, 21579, 21562 and the PR for 21541, 21544 and 21559; then the notation PR (branch claude/empty-strand-notation-2026-12-29, thread "Unify the time operator notion"), which goes before the moves and will message the thread.
- **Overlap with qou-es2v (found after the approval, not in the plan).** Draft PRs 21452 and 21460 already move part of information-theory into new Volume I chapters `information` and `computation`, under an owner approval of 2026-12-28. Build the information step on those chapters; do not make a second one. PR 21448 also edits information-theory. Recompute the allocation after they land.

## Steps, one PR each

- [x] PR 21590 (merged): cut 7 unused `uses` links (3 more are cut by 21452 and 21460) and change the 2 definitions (`bundle-initial-conditions`, `bundle-isotopy-equivalence`: hadron becomes `def:localized-knot`)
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

## 2026-12-30 progress (session_0151ZZK1YzyWT358HR3L4nFR)
- PR 21640: fluid dynamics to Vol 1 (draft).
- PR 21674 (issue 21670): gravity + stochastic general results into aether chapter, 25 blocks (draft). Head d62ffbf459e.
- PR 21682 (issue 21681): measurement chapter to Vol 0 Foundations (draft).
- PR 21687 (issue 21686): pull-ups: hq-bi-filtration, joint-galois-braid-cells (+proof) to mass-endomorphism; reeb-exceptional-divisor to brings-surface; figure-8 section to aether (draft).
- All stacked on 21664 (volume split). Drafts until 21664 lands.
- Still blocked: information chapter (waits on PRs 21452, 21460); def:crossing-energy (cites prop:nuclear-groebner-reduction, prop:pairwise-interaction-decomposition in Vol 2); gauge-conformal-invariance and spectrahedral-phase-collapse (matrix-use baseline keyed by chapter path); gabriels-horn waits on those.
