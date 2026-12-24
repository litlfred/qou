---
# qou-tnzb
$schema: bean/1.0.0
title: 'Re-prove the 218 convenience proofs algebraically'
status: in-progress
type: task
priority: high
tags:
    - transcendental
    - strangler

created_at: 2026-12-04T20:40:00Z
updated_at: 2026-12-24T00:50:54Z
parent: qou-tnz0
---

List: docs/audits/2026-12-04-transcendental-analytic-proof-triage.md (convenience). Quickest wins first.

Rules: qou-lean-rules §7e. Gate: transcendental-per-theorem. Don't edit other threads' open PRs.

## 2026-12-22T18:44Z — claimed (thread "Complete the universe chapter, blocks A–M", session_01Qmmkt4rWNKiWgFepCMM6CW)
Re-measuring the convenience list on main, then re-proving algebraically, quickest first.

## 2026-12-22 19:00Z — first slice done, list re-measured
Convenience list on main today: 60 (was 73). Branch `claude/algebraic-reproofs-tnzb` (0b14d020d1) drains five rows: `nOfQ_mul_pow_le`, `nOfQ_mul_pow_gt`, `realisable_inverse_square_of_le_four`, `detGate_no_endpoint_hits`, `tri_curve_exists_unique`. PR waits on an owner card.
Read and left, because the analysis is real there: the KZ lens memberships (the lens is a metric ball), `FiveTwoVolumeChord.hne`, `LiouvilleThird.divisor_sum_eq_zero`, `ΔE_gap_pos`, `carleman_minorant`, `majorant_inv`, `not_periodic_hasReebSpectralCoords_weilZetaExample`. Rows whose only token is `ContinuousMap` or `ContinuousLinearMap` are statements about those objects, not analytic steps.

## 2026-12-22 19:28Z — slice 2, ring-first; branch replaced the first slice's versions
Branch head a1a5419f14: also `geom_partial_le`, `sum_pow_sub_le`, both `BondRuleGeneralN` sign lemmas and the roots-of-unity product. Everything moved to Core is over an ordered commutative ring (or a domain), as the base-ring ratchet requires. 14 strangler ratchets clean, KG-UPDATE PASS. The PR waits on an owner card.

## 2026-12-22 20:26Z — PR #17592 (issue #17591) open
Owner tapped "Open it, merge when checks pass". `QPochZEndpoint.lean` repointed to the generic product lemma; dependants being recompiled before the hand-off.

## 2026-12-22 PR #17592 merged (4923c3d3ca)
Seven statements re-proved algebraically are on main. The remaining convenience rows of the triage stay open.

2026-12-24, reread against main 6dec31ca1a8 (thread "Clear the stabilization platform chores"): the work recorded above is on main, so nothing here waits for a pull request. Next: the remaining convenience proofs in the triage.
