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
updated_at: 2026-12-26T17:30:00Z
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
PR #19875 (stacked on #15656, owner tap Dec 26).
Dec 26: finite fields. Branch claude/t4-finite-field (6ca20a80169, stacked on #19875): every T4 rank and
instance holds over any field with 2 != 0 and |K| >= n^2 + n (n = dim V), via
IsHomogeneous.eq_zero_of_forall_eval_eq_zero_of_le_card; examples SL3/F_13, SO5/F_31. The bound is crude (sharp
bounds would be about n; not needed).
Char 2 FAILS (counterexample, not in Lean): sl2 in char 2 is the Heisenberg algebra ([h,e]=[h,f]=0, [e,f]=h);
every x has (ad x)^2 = 0, so every Engel subalgebra is all of sl2 and LieAlgebra.rank sl2 = 3, while the diagonal
torus of SL2 has dimension 1. So RankGroupEqRankLie with this datum is false for SL2 over every field of char 2
with |K| >= 3.
Dec 26: char-2 counterexample in Lean, branch claude/t4-char-two (RankGroupLieCharTwo.lean,
not_rankGroupEqRankLie_sl_charTwo, needs |K| >= 3). Restated over F4 (no field exception); merged in #19961 Dec 26. #19875 merged Dec 26.
Docstring of AtomicityGroupRank corrected in #19875 (not a general theorem; G_a, char 2).
Non-split forms (Dec 26, branch claude/t4-non-split): Lie rank invariant under injective base
change (MathlibExt/LieRankBaseChange, ring-level), so every K-form has its split rank. T4 proved for
every form of SL2 = SL1 of quaternion algebra (a,b) (infinite field, 2!=0, a!=0), incl. compact SU(2)
over Q; this is all the paper needs (atomicity uses subgroups of SL2; gauge group SU(2) is non-split).
Out of reach: group side for higher-rank non-split forms (maximal K-tori have absolute rank: needs
Grothendieck's theory of tori, absent from Mathlib). Owner card accepted -> PR #20019.
Compact SU (branch claude/t4-compact-su): L⊗su(V)≅sl(V) for quadratic L/K, rank su(V)=dim V-1, T4 for compact
SU(V); rational compact SU(3) over Q(i) (colour group). Lie side of maximal tori: regular Engel subalgebras are
Cartan, abelian under IsKilling (MathlibExt/LieRegularCartanAbelian). Still open: Cartan's criterion
(semisimple char 0 => Killing non-degenerate), group side of maximal K-tori, compact Sp/SO forms.
Dec 26 evening: compact SO(2m), SO(2m+1), Sp(m) via quadratic Galois descent (QuadraticDescentLie) -> PR #20241.
Cartan's criterion (char 0: trivial radical => IsKilling; Mathlib issue #10068) in MathlibExt/CartanCriterion,
plus exists_abelian_cartan without IsKilling -> PR #20252. Remaining open item, out of reach: the group side
of maximal K-tori for general reductive G. It needs (1) algebraic groups as group schemes with Lie algebras
(Mathlib has neither), (2) K-tori and their character modules (Grothendieck: a torus splits over a finite
separable extension, dimension = absolute rank), and (3) existence of a maximal K-torus defined over K
(Grothendieck's theorem, via regular elements of Lie G and the centralizer being a torus). Each concrete
family (split classical, SL1(D) quaternions, compact SU/SO/Sp) is instead done by exhibiting the torus.
