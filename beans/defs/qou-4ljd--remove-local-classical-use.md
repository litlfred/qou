---
# qou-4ljd
$schema: bean/1.0.0
title: Remove local classical use (722 declarations whose own term is classical)
status: completed
type: epic
priority: medium
tags:
    - constructive
    - axioms
created_at: 2026-11-29T17:05:00Z
updated_at: 2026-12-17T03:24:26Z
parent: qou-ifwe
---

722 declarations name a classical constant in their own term: Classical.choose, Exists.choose, Classical.em, Classical.propDecidable (which the classical tactic and open Classical insert), Classical.byContradiction and byCases. Static counts on the same tree: 43 files with open Classical, 537 using the classical tactic, 17 using Classical.choose, Exists.choose or Classical.epsilon. Fix: supply Decidable instances, or give explicit witnesses in definitions. This overlaps qou-dk7p item 9 (Classical.choose in model definitions); keep that item there and do the rest here. Moving a declaration down a stratum this way only works if everything it uses is also below; decls.csv.gz has the flags. Cheap and mechanical. Each edit to an existing file waits on the owner's go.


## 2026-12-03T13:56Z (session_0151ZZJy1AVkFZ7kVUxgipSw)

Census (extended scanner, restored cache, 3,466 modules): 571 local-classical declarations; only 35 change stratum if their own classical use goes (restbits column); list in docs/audits/2026-12-03-constructive-strata-axioms-classical-noncomputable.md section 3. Slice in PR #10961: 9 proofs, classical + Finset.induction_on -> Finset.cons_induction, statements unchanged; bondSum_tower and additive_map_prod drop S2 -> S1, lean-direct exit 0. Remaining: 32 real droppable candidates (3 are opaque carriers that must stay), 39 more classical+induction sites on source (MathlibExt ones wait for qou-lwoj). Needs a reseeded cache first: the list is from the 2026-11-21 build.


## 2026-12-05T10:00Z (session_0151ZZJx5fqde6sWvRBQrm2u)

Slice 2 on the 35 stratum-changing declarations: PR #11785, issue #11784, triage in docs/audits/2026-12-05-qou-4ljd-local-classical-slice-2.md. 7 moved S2 -> S1 by proof-only edits (tr_finset_sum, dprod_push, strand_far, ConvexOn.sum, ConcaveOn.sum, qPoch_eq_zero_of_pow_eq_one, exists_preimage_sum). New pattern: omega closing a non-arithmetic goal reaches Classical.choice; `exact absurd h (by omega)` does not. 24 others need an added Decidable hypothesis (statement change, owner call) or are classical by content; 3 opaque carriers and instDecEqSYT stay; rescaleAt is gone. Next: plan item 2 (39 classical + Finset.induction sites) and an omega-pattern scan.

## 2026-12-05T10:45Z (session_0151ZZJx5fqde6sWvRBQrm2u)

#11785 merged. Batch 3 (plan item 2) is PR #11825: 18 of the 40 classical + Finset.induction sites moved to Finset.cons_induction in 17 files, proof-only, lean-direct clean. 22 stay: 13 need classical elsewhere in the proof (Finset.filter, DecidableEq), 2 have a rw tied to the insert form, 7 could not be checked in this container (missing Mathlib olean HahnSeries.PowerSeries; HurwitzExpLog and HAdicDrinfeld cones failed to build; PLMapsTopology and SU4FourRowHankelNormalization did not compile before the edit). What remains of this epic is mostly statement changes (add a Decidable hypothesis), an owner call, listed in docs/audits/2026-12-05-qou-4ljd-local-classical-slice-2.md.

## 2026-12-07T17:30Z (session_01Qmmkt5JSL8XN7vNxhvt1L4)

Draft #11832 stalled 2,037 commits behind main, so its net diff is re-applied in PR #12969, which supersedes it. The ratchet scripts/local-classical-ratchet.py is a strict lean-qa row with a fresh baseline of 1,422 uses in 558 files. The 19 files that pass lean-direct are included. Held back as unverified (missing non-QOU oleans): DividedPowerSL2Tower, GrothendieckPeriodDownstreamConjectures, OcneanuCoherentTower, JimboEveryNMinPoly, CechSphereFine, CechSplit. RothSiegelBound moved to QOU/Transcendental/MathlibExt and was not re-applied. strangler-ratchet-diff is clean on all 10 ratchets.

- 2026-12-09T13:39Z (merge-steward): Shrank `docs/audits/coev-routing-baseline.json` `36 -> 34` modules / `86 -> 75` (`-11` quantities; `24` Lean modules `GREEN`, `12/12` strangler ratchets clean) and landed on `origin/main` via PR #13310 (`e6589352950d75d65e498e15073fd0e7a46d949f` -> `d383d7381f3329101ab34ffdb9a0a7f33bf473fc`).

Closed post-merge: landed on origin/main in PR #13310 (d383d7381f3).
- **2026-12-16 (#15193 merged @ 46972c18a64):** Constructively drained 26 modules; `local-classical-baseline.json` shrunk `420 -> 395` files (`1,098 -> 1,036` uses).

- **Closed (2026-12-17T03:24:26Z):** Landed on `main` @ `9120c480d79f` (`#15339` / `#15346`, `merge:guard` 9/9 PASS, replay verified).
