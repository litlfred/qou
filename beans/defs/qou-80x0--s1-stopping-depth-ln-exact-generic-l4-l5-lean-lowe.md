---
# qou-80x0
$schema: bean/1.0.0
title: 'S1: stopping depth L(n) — exact generic L(4), L(5); Lean lower bound abstract + model checks'
status: completed
type: task
priority: normal
created_at: 2026-11-25T15:36:29Z
updated_at: 2026-12-23T20:55:52Z
parent: qou-y2o9
---

2026-11-25: done in PR #9430 (audit §14); see table sent to coordinator.


HANDOVER 2026-11-25 (session_01EucfRopy82qV7K5FpozNB9).
DONE: L(3)=2 proved in the concrete model (PhotonStoppingDepthThree, HeckeH3Model). L(4)=4 exact for all q; L(5)=6 exact at two q (modular rank, photon_stopping_depth_probe.py). Abstract lower bound ceil(N/2) <= L(n) and staircase count sum ceil(r/2) = floor(n^2/4) proved (PhotonStoppingDepth.lean). Content: prop:photon-filtration-depth-bounds, conj:photon-stopping-depth. Merged #9415/#9427/#9430.
NEXT: generic L(5)=6 — rank of F_1^5 vs F_1^6 over Q(q) symbolically (or at enough q to bound the degree of the rank-drop locus), then the leading-term upper-bound argument (audit §12.2) in Lean for general n. Needs a Lean model of H_n(q) for n>=4; none exists (only H_3 in HeckeH3Model).
BLOCKERS: none; compute is modest (n=5 dim 120).
ROUTE: research child; final heads to merge manager session_01EucfRm2khmNLbMgiuTA6UZ.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

2026-12-07: named as tracking bean of conj:photon-stopping-depth (result-completeness conjecture-untracked) by claude/bring-surface-drain-2026-12-07.

2026-12-15: L(5)=6 exact over Q(q) (dim F_5 = 116; obstruction = T_w-coefficients of 53412, 53421, 54312, 54321) and the upper bound F_1^floor(n^2/4) = H_n proved in Lean on presentation C (photonSpace_pow_eq_top). PR #14693 / issue #14692. Remaining for the conjecture: the general lower bound. Complete the upper-bound/L(5) part on merge.

2026-12-15: PR #14693 merged: L(5)=6 exact over Q(q), upper bound for every n in Lean, conjecture restated on presentation C. Open: the general lower bound F_1^k != H_n for k < floor(n^2/4); the coordinate obstruction (T_w-coefficients of 53412, 53421, 54312, 54321 at n=5) is a lead. Claim released.


## 2026-12-15 — round 3 slice 01 triage (thread "Probe lattice stiffness and anisotropy")
Status unchanged. Math or content, not a chore. Physics/research group: card "Run preregistered probes on three production-relevant research gaps now?" posted in the thread (rec. A: dn2m, edt7, 48is probes; others get one-line scopes).


## 2026-12-15 — one-line scope (owner card "A. Probe 3 production gaps", thread "Probe lattice stiffness and anisotropy")
Scope: S1: stopping depth L(n) — exact generic L(4), L(5); Lean lower bound abstract + model checks. Status todo; last recorded section before today: "2026-11-29 — claim released (owner card: reset claims quiet > 3 h)". Research or derivation, with no chore part; it stays open until a thread claims it.


## 2026-12-23, backlog lane 2 (evening)

PR #18497 merged 2026-12-23T20:54Z (merge be7a183cd4). `photon_stopping_depth` (QOU/StandardModel/PhotonStoppingDepth.lean): the least k with F_1^k = H_n(q) is floor(n^2/4), for every n, over every nontrivial commutative ring and all q. This was the open lower bound; L(4) = 4 and L(5) = 6 are instances. Issue #18301 closed.
