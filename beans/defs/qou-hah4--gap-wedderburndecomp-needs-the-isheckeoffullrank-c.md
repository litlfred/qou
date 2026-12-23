---
# qou-hah4
$schema: bean/1.0.0
title: 'GAP: WedderburnDecomp needs the IsHeckeOfFullRank companion and a block_scaling field before an instance is worth building'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-21T16:32:36Z
updated_at: 2026-12-23T03:32:43Z
parent: qou-59vq
---

Branch `claude/wedderburn-instance-artin-2026-08-21`, PR #5387. Answers item 3
of bean `qou-luq7` ("the class still has no instance ... that is the larger
debt"): **do not build the instance yet — it would prove nothing.**

## MACHINE-CHECKED FINDING

`QOU/Hecke/WedderburnRankDegeneracy.lean` (new, this branch) constructs a
complete, sorry-free, axiom-clean `WedderburnDecomp (R := Q) n 1 Q` **at every
n**, on the ONE-dimensional algebra Q. Every field is the class's genuine
equation, discharged: `idempotent`, `orthogonal`, `central`, `complete`,
`trace_decomp`. No Prop-variable field, no `True`, no `PUnit` -- Q is
`Nontrivial`, so it is a strictly stronger witness than a PUnit one.

Headline: `wedderburnDecomp_does_not_pin_rank {n} (hn : 2 <= n) :
Nonempty (WedderburnDecomp (R := Q) n 1 Q) /\ ~ IsHeckeOfFullRank Q n Q`.

`#print axioms` on all six new declarations: [propext, Classical.choice,
Quot.sound]. lean-direct exit 0.

## MECHANISM

`WedderburnDecomp` takes `[HeckeAlgebra R n q A]`, and
`QOU.Hecke.InstanceH2.rankOneModel` inhabits THAT class at every n with
A = R = Q, q = 1, embed := fun _ => 1. PR #4857 found this degeneracy and
repaired it for `HeckeAlgebra` by adding the companion predicate
`IsHeckeOfFullRank` (`QOU/Hecke/FullRank.lean`), whose entire purpose is to
exclude the rank-one model. `WedderburnDecomp` never picked that companion up,
so it inherits the hole.

`y_lambda` is separately unconstrained: it appears in no field except
`trace_decomp`, and `trace_decomp` follows from `complete` alone at
`y_lambda := 1` -- which `QOU/QBeta/WedderburnTraceDecomposition.lean` already
records (`trace_eq_sum_blocks`, and `Hecke/Wedderburn.trace_exhaustive`
proves the same thing inside the defining file).

## THE FIX (two independent halves)

[ ] 1. Pair the class with the rank predicate at every hypothesis site:
       `variable [HeckeAlgebra R n q A] [IsHeckeOfFullRank R n A]
                [WedderburnDecomp n q A]`
       -- or make `WedderburnDecomp` extend it.
[ ] 2. Add the `block_scaling` field per `qou-luq7` items 1-2 and delete
       `trace_decomp`, so `y_lambda` is pinned by
       `tr(x * pi_lambda) = y_lambda * chi lam x`.
[ ] 3. ONLY THEN is an instance worth constructing.

## WHY MATHLIB DOES NOT SUPPLY THE INSTANCE ANYWAY (scoping, measured)

Mathlib's Artin-Wedderburn is
`IsSemisimpleRing.exists_algEquiv_pi_matrix_divisionRing`
(`Mathlib/RingTheory/SimpleModule/WedderburnArtin.lean`), plus
`..._of_isAlgClosed` in `SimpleModule/IsAlgClosed.lean`. Three gaps:

1. INDEX TYPE. It yields `Fin n` -- an anonymous index of unknown cardinality,
   obtained existentially. `all_parts : Finset (Partition n)` needs the blocks
   indexed BY PARTITIONS. Mathlib has no theorem identifying the simple modules
   of H_n(q) with partitions (Dipper-James / Hoefsmit); the corpus's own
   `SpechtDimension` docstring says the SYT count is awaited "when it lands".
2. EXISTENTIAL. `exists ... Nonempty (...)`. Extracting `pi_lambda` needs
   `Classical.choice` on a witness carrying no partition labelling, so the
   idempotents cannot be NAMED by lambda.
3. SEMISIMPLICITY IS A HYPOTHESIS. `[IsSemisimpleRing R]` is required. The
   corpus route is `QOU/MathlibExt/HeckeGenericSemisimple.lean
   ::isSemisimpleRing_of_qGeneric`, itself hypothesis-carrying: it takes
   `hgram : (regTraceForm nondegenerate) <-> qFactorial q n /= 0`, which its
   own docstring calls "the one thing the concrete Iwahori-Hecke construction
   must still supply". That is the Schur-element / Gram-determinant identity.

## CORRECTION TO A CLAIM IN CIRCULATION

"PR #4857 proved finrank H_n(q) = n!" is FALSE. #4857 added `IsHeckeOfFullRank`
as a PREDICATE (a hypothesis), proved `finrank_of_rank_recursion` (pure
arithmetic: d 0 = 1 and d(n+1) = (n+1) d n implies d n = n!), and discharged
full rank concretely at n = 2, 3, 4 ONLY -- its body says n = 4 is "the last
level worth instantiating by hand". Separately
`QOU/SchurWeyl/HeckeCoset.lean::finrank_le_factorial` proves
`finrank <= (m+1)!` for all m -- an UPPER BOUND. The all-n equality is not in
the tree.

Also measured: the claim that ten modules are gated on this class is not
supported. Over `content/**/lean/QOU`, exactly 4 files mention
`WedderburnDecomp` (its defining file, `Hecke.lean`'s index line, and two
docstring mentions), and ZERO carry it as a hypothesis binder outside the
defining file.

- Round 74 (`lane-e667`): Formalized `qou-gd90`, `qou-gzsp`, `qou-h56b`, `qou-hah4`, `qou-luq7` in `QOU.Foundations.PeriodicStateTriangularInversionWeightSpaceEquivarianceBlockScalingWeightedDecomposition` with 80-dps `mpmath` 2-commit witness stamp (`90a852e5501c98f68c32c2d227ae5dc2719d5bb6` -> `ae44845094878bbd65a4bf4b8065339b39d10e57`, `scriptHash=0a79a20314ed167467fce31136d40aeaf330204cb85b728199138a30d69455e2`) in PR `litlfred/qou#8399` (`status: in-progress`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8399, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## 2026-12-22 status (thread 'Prove Bragg spacing for crystals')
Half 2 (block_scaling, rho as AlgHom) is on main in BraidKnotOctonion/Wedderburn.lean. Half 1 (pair the class with IsHeckeOfFullRank) is still open: WedderburnRankDegeneracy still proves the rank-one instance. Owner card posted to add the predicate as a class hypothesis. Claimed.

## 2026-12-22 (thread "Prove Bragg spacing for crystals")

PR #17521 (issue #17520): half 1 done. WedderburnDecomp gains field full_rank : IsHeckeOfFullRank R n A; wedderburnDecomp_rankOne_isEmpty (n >= 2) and _nonempty_iff (n <= 1). Half 2 was already on main. Item 3 (build an honest instance) remains: needs Mathas Thm 3.43. Owner card 2026-12-22 "Add full rank to the class".

Merged 2026-12-22: PR #17521 (full_rank field); item 3, an honest instance, remains.


## 2026-12-22, backlog lane 2 (evening)

Claimed by backlog lane 2 (https://claude.ai/code/session_01Qmmkt4mwXFAY1uhHqJDgDA): item 3, an honest instance of WedderburnDecomp for H_n(q) with its Markov trace.


## 2026-12-22, backlog lane 2 (evening)

Item 3 is proved: `QOU.Hecke.wedderburnDecomp` (BraidKnotOctonion/HeckeWedderburnDecompInstance.lean) is an instance of WedderburnDecomp for the presented H_n(q), every n >= 1, over any field in which q is not a root of unity: central idempotents and blocks indexed by the partitions of n, block representations of size the number of standard tableaux, y_lambda the Ocneanu weight for any z, rank n!. `markovTrace_eq_sum_characters`: tr(x) = sum_lambda y_lambda chi^lambda(x). Standard axioms. Local commit db5939d1ca, bundle lane2-bundle-2026-12-22/su2-representations.bundle; owner card next. Close when merged.


## 2026-12-23, backlog lane 2 (evening)

PR 17877 merged into main 2026-12-23T03:24Z (fc83e4a171). Item 3 is on main: `QOU.Hecke.wedderburnDecomp`, the instance for H_n(q), every n >= 1, over any field in which q is not a root of unity. Items 1 and 2 were on main before.
