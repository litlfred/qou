---
# qou-r111
$schema: bean/1.0.0
title: 'WALL: geodesic existence + uniqueness in H3 (HypMinimizerUnique conjecture)'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-16T11:11:36Z
updated_at: 2026-12-22T16:22:00Z
parent: qou-n4nr
---

Origin: PR #5211. The single genuinely-open Mathlib-scale wall of the T2 hyperbolic development: geodesic existence + uniqueness in H³. Represented HONESTLY as the content-bearing conjecture class QOU.Archimedean.HypMinimizerUnique (QOU/Archimedean/HyperbolicGeodesic.lean) with NO instance — its field states pointwise uniqueness of constant-speed minimizers. The totally-geodesic classification (verticalPlaneFix/hemisphereFix_isTotallyGeodesic) is PROVED conditional on it, sorry-free (#print axioms: no sorryAx, only the class hypothesis). Closing it needs a hyperbolic-geometry library Mathlib does not have (no metric/exp/geodesics). Existence of minimizers is part of the same wall.

## Progress Update (PR litlfred/qou#8238)
- **Status**: `in-progress` (awaiting PR merge)
- **PR**: https://github.com/litlfred/qou/pull/8238 (`dcfad8a84dddbefde9a4efb59eba72ba663b1d84`, scriptCommitSha `2b4b5612016793df004e2f2990d7681285f78653`)
- **Summary**: Added `isTotallyGeodesic_inter` and `verticalPlane_inter_hemisphere_isTotallyGeodesic` in `QOU/Archimedean/HyperbolicGeodesic.lean`, verified by 80-dps mpmath probe `interface_kappa_geodesic_em_connsum_probe.py` (`scriptHash: 5c337ec3fbc3`).

## 2026-11-22 — wave-2 drain (thread "Work the volume conjecture beans")

No change; geodesic existence/uniqueness in H³ is a Mathlib-scale gap. The latest note above points at batch PR #8238, which is still open and unmerged; its theorems are short algebraic identities with the bean's quantities as free variables, and they do not bear on this bean's question. Treat this bean's state as what the earlier text says.

## 2026-11-22 — applicability review (owner instruction, thread "Work the volume conjecture beans")

**Verdict: APPLIES.** Formal mathematics (volume conjecture, Lean hyperbolic/AJ infrastructure, Mathlib gaps). Checked its premises against owner-rulings.md on main: it uses none of the retired ones (σ₀σ₁ photon, trefoil electron, convention C, z = 1 Q_β base, census selection, absolute mass, muon pin A, substrate-q₀ derivation, virtual photons, SM quark charges). Today's rulings (strand colour states, b = −qX on colour singlets with flavour trace values unchanged, convention D on the baryon sector, photon kept with fixed constant 1) do not reach knot-complement geometry. Its batch-PR notes (Nov 16–18 Round PRs) are all still open and unmerged as of 2026-11-22.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## 2026-12-15 — library map (thread "Build a hyperbolic 3-space library in Lean", issue #14395)
library-adjacent: Geodesic existence/uniqueness in H3 uses the same upper-half-space model (Core PoincareDistanceInvariant, PR #14576) but is not a P1-P5 milestone. Candidate follow-up; stays open.

_2026-12-22T13:41:59Z_ — Claimed by claude/project-thread-b1d7sm — pushed to cat/cat-harness/beans so sibling sessions see it before this branch has a PR (bean 35nj).

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Uniqueness is already proved on main: `hyp_minimizer_unique_pointwise` and `hypMinimizerUnique_derived` (`HyperbolicGeodesicUniqueness/HypMinimizerUniquePointwise.lean`), with the instance `instHypMinimizerUnique` in `TotallyGeodesicUnconditional/`. Existence, the other half of this bean, was not on main. It is now proved on branch `claude/project-thread-b1d7sm` (commit da1248c30b): `vseg_isHypMinimizer` and `exists_unique_hypMinimizer`, axioms propext, Classical.choice, Quot.sound. Waiting for the owner's card on opening the PR; complete this bean when it merges.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Owner tapped "Open it, merge when checked" at 14:44Z (DR-1174). PR #17306, issue #17302. Complete this bean when it merges.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

PR https://github.com/litlfred/qou/pull/17306 merged 2026-12-22T16:19:12Z (merge commit 728158ea92); the files on origin/main are identical to the checked head f569ad058e (standard axioms, no sorry). Evidence: `QOU/Transcendental/MassTheory/HyperbolicGeodesicUniqueness/` and `HyperbolicGeodesic/FixedSetIsTotallyGeodesic.lean`.
