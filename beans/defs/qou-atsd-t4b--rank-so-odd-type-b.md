---
# qou-atsd-t4b
$schema: bean/1.0.0
title: 'T4 type B: LieAlgebra.rank of split so(2l+1) = l over Module.End, and RankGroupEqRankLie for split SO(2l+1)'
status: in-progress
type: task
priority: normal
tags:
    - 8f-atomicity
created_at: 2026-12-25T18:30:00Z
updated_at: 2026-12-26T12:50:00Z
parent: qou-atsd
---

Claimed by thread "Prove rank G equals rank Lie G" (Dec 25). Follows PR #15656
(Sp, split SO(2l), SL(V) over Module.End).

Type B needs a new lower bound: in odd dimension every skew-adjoint endomorphism of a
symmetric form is singular, so the invertible-element argument of SkewAdjointRankEnd fails.
Replacement: a regular element with charpoly coeff 1 != 0 has dim ker x <= 1, and the
commutant injection loses at most one dimension: dim V <= 2 rank + 1.

Deliverable: QOU/Confinement/SkewAdjointRankOdd.lean (characteristic 0, field):
rank_eq_card_odd, rankGroupEqRankLie_odd, so5_groupRank_eq_two.
Dec 25: type B done, folded into PR #15656 (ready, with the merge thread).
Dec 26: characteristic p. Branch claude/t4-infinite-field (0279c5c0975, stacked on #15656) proves
every T4 rank and instance over any infinite field with 2 != 0 (GenericDiagonal, ring-level).
Open: finite fields (regular elements need |K| large), char 2, non-split forms.
