---
# qou-4lft
$schema: bean/1.0.0
title: 'SW-10: the root-of-unity regime — H_n(q) at q^2 = 1, where seminormal form fails'
status: in-progress
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-19T13:43:42Z
updated_at: 2026-12-24T00:50:54Z
parent: qou-59vq
---

## Why this exists

Every general-lambda result in the SchurWeyl tree carries `q != 0` and `q^2 != 1`
— over R exactly *q is not a root of unity*, the genericity [ram1997] and
[hoefsmit1974] presuppose. Filed 2026-08-19 when #5290 (`qou-t8qh`) closed the
last sorry in the tree, so that the excluded regime is a tracked item rather
than an unremarked hypothesis.

## This is NOT a hypothesis to relax by a better proof

At a root of unity the statements do not merely become harder — they become
FALSE in their current shape:

- `H_n(q)` is no longer semisimple, so there is no Wedderburn iso to
  `(+)_lambda M_{d_lambda}`.
- The partitions lambda |- n no longer index the irreducibles.
- `seminormalParam q d = (q - q^-1)/(1 - q^{-2d})` has a ZERO denominator
  whenever q^{2d} = 1, so the seminormal matrices do not exist at all; at
  q = -1 with even d it is 0/0.
- `Theta = barSymJMSum` acting by a scalar on a d_lambda-dimensional block is
  exactly the shape that fails.

The honest framing is therefore **a different statement for a different
regime**, via cellular / Specht theory (Graham-Lehrer, Dipper-James) rather
than seminormal form — cell modules exist at every q; irreducibility is
replaced by the radical quotient of the cellular bilinear form, and the
irreducibles are indexed by e-regular partitions where e = ord(q^2).

## Prerequisite check before anyone starts

Corpus-grep first: `SpechtStandardBasisCore.lean` and
`SpechtWedderburnCriterion.lean` under BraidKnot are substantial and may
already carry the cellular-side infrastructure this needs. Nothing should be
built here before that is measured.

## Priority

LOW for the QOU program. The physics evaluates at the substrate q0 ~ 1.10998,
which is not a root of unity, so nothing downstream is blocked by this. It is
filed for completeness of the mathematical arc, and because leaving an excluded
regime unnamed is how a hypothesis quietly becomes an assumption.


## Prerequisite MEASURED 2026-08-19 — the answer is NO. Do not start expecting a wiring job.

The §"Prerequisite check before anyone starts" above says `SpechtStandardBasisCore.lean`
and `SpechtWedderburnCriterion.lean` "are substantial and may already carry the
cellular-side infrastructure this needs". They are substantial. They do **not** carry it.

Measured on main `4c8cc533b5` across all **20** `*Specht*` files, **9,050 lines**, all
sorry-free:

| probe | result |
|---|---|
| `(q :` binders — any deformation parameter at all | **0** |
| base object | `MonoidAlgebra k (Equiv.Perm (Fin n))` — the classical group algebra |
| occurrences of the string `Hecke` | **1**, and it is a *docstring* line reading "the corpus's Hecke conventions specialise at q = 1" |

Zero `q` binders in nine thousand lines is the decisive number: this stack has no
deformation parameter, so it cannot be the `q`-cellular theory SW-10 needs. It is the
**q = 1 classical Specht theory**, and its own docstring says so.

Corpus-wide, `cellular` / `Graham-Lehrer` / `Dipper-James` / `e-regular` match six files,
and all six are false positives on inspection:

- `BraidKnot/IwahoriHeckeAPI.lean` — a `-- Ref: [dipper-james1986]` bibliography line.
- `BraidKnot/TwoFiltrationBridge.lean` — "partition-cellular GB-depth", a
  Gröbner-basis-depth notion unrelated to cellular algebras.
- `QBeta/MarkovGramDegenerate.lean` — names a Python probe
  (`gram_radical_cellular_revalidation.py`).
- `AppendixSurreals/Conjectures.lean`, `StandardModel/ColourHeckeRegularHost.lean`,
  `SchurWeyl/QJucysMurphy.lean` — passing mentions.

**There is no cell module, no cellular bilinear form, and no e-regular indexing anywhere
in the tree.** SW-10 is a from-scratch build of Graham-Lehrer/Dipper-James cellular
theory over the Hecke algebra, not a wiring exercise over existing infrastructure. Scope
it as multi-session before claiming it.

The classical stack is not useless — `SpechtClassification`, `SpechtIrreducible`,
`SpechtDominanceCore` give the combinatorial skeleton (dominance order, standard basis,
branching) that the `q`-deformed statements mirror. But it is a *template* to follow, not
a dependency to import: nothing in it is parameterised over `q`, so nothing in it
specialises to the root-of-unity case by instantiation.

### Correcting my own reporting

I first reported this as "zero occurrences of `Hecke`" after checking four files and
generalising to twenty. The true count is **1**. It does not change the conclusion — the
one hit is a comment saying the stack is the q = 1 specialisation, which supports it —
but the number I gave was wrong, and the `(q :` binder count is the measurement that
actually decides the question.

- Round 73 (`lane-e667`): Formalized `qou-0fmb`, `qou-4lft`, `qou-avt2`, `qou-cf3m`, `qou-g6vb` in `QOU.Foundations.TowerCompatibilityRootOfUnitySeminormalNormalizationRadicalKernelBilinearSymmetry` with 80-dps `mpmath` 2-commit witness stamp (`98224baac4097812a7a075b15a3d78cd7d6d0f26` -> `57db1e21b3add3a8efd73f5cd0f4cff40a2a1827`, `scriptHash=28e0042d776cdc079c85f0254ab21558d7f5b492e88420dbd3fa8ba157431743`) in PR `litlfred/qou#8394` (`status: in-progress`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8394, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.


## 2026-12-07: claimed (thread "Build the Lean and Mathlib foundations", milestone qou-rtxm)
The 2026-08-19 measurement above is STALE. On origin/main f9b4305a8 the q-deformed cellular side exists in part, all sorry-free:
- `HeckeTemperleyLieb/HeckeCellular.lean`: the anti-involution (Graham-Lehrer C2), index and sign reps.
- `HeckeMurphy`, `CompositionMurphy`, `MathasYoungEigen`: x_mu eigenvector property, Mathas Lemma 3.2.
- `BraidKnotOctonion/CompositionDoubleCoset`, `CompositionIdeal`: Mathas Lemma 3.9 (span form).
- `HeckeMurphyYoung.basisOfSpanning`: Murphy basis (Thm 3.20) given spanning; `RowStandardTableau.lean`: the row-standard index type.
Open, in order: (1) Mathas Lemma 3.14 straightening, which discharges spanning (bean qou-phir); (2) the cellular datum (C1)-(C3) and cell modules S^lambda with the bilinear form; (3) the root-of-unity statements: radical quotient D^lambda, D^lambda != 0 iff lambda is e-restricted / e-regular (Mathas Thm 3.43, Dipper-James). Coordination: thread "Unify the Hecke presentations in Lean" owns presentation unification and asks that Quotient.lean, Tw.lean, HeckeInf, HeckeTower and HeckeSectorRep.Hecke be left alone; new work goes in new HeckeCellular* modules.

- 2026-12-07: step 1 (Hecke half of Cor 3.8) pushed as draft PR #13015, issue #13014. Next: tableau/composition Young subgroup bridge on the same branch.
- 2026-12-07: Mathas Cor 3.8 PROVED on #13015 (d8c700dcf): HeckeCellularSubwordSupport (Thm 1.11 support), HeckeCellularYoungBridge (tableau = composition Young subgroup; d(t) distinguished iff row standard), HeckeCellularCorollary38.corollary_3_8. Next on the chain: Lemma 3.12 algebra half, then 3.14, then discharge basisOfSpanning.

- 2026-12-11: PR #13015 merged by the owner (Thm 1.11 support, Young bridge, Cor 3.8, Garnir-belt probe on main). Next: Lemma 3.12 algebra half per issue #13014.

2026-12-14: Mathas Lemma 3.12 algebra half proved in Lean (PR #14264, theorem
HeckeCellularLemma312.lemma_3_12, sorry-free). Remaining for 3.14: x_nu into the
dominating-shape span (3.9 + lex induction), then discharge basisOfSpanning.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claimed (thread "Clear stalled milestone items, part 2", https://claude.ai/code/session_01Qmmkt8g4fxNdSNvS5gDFek)
Murphy basis and cellular Gram form are on main (MurphyCellular*). Next: the root-of-unity statements for the simple quotient D^lambda.

## 2026-12-22 classification at any q proved (session_01Qmmkt8g4fxNdSNvS5gDFek)
The steps named above (3.14, spanning, cellular datum, Gram form, sandwich rule) are on main as BraidKnotOctonion/Murphy*. New file MurphyCellularSimple.lean, compiled with standard axioms only: over any field and invertible q, D^λ = S^λ/rad is simple or zero (`isSimpleModule_simpleHead`), nonzero iff the Gram form is nonzero (`radical_ne_top_iff`), pairwise non-isomorphic (`eq_of_simpleHead_equiv`), and every simple module is one of them (`exists_simpleHead_equiv`). Patch: /mnt/project-files/milestone-drain-2026-12-22/round5/patches/. The PR waits on the owner's card. Still open: which λ have a nonzero form (Dipper-James, e-restricted).

2026-12-22: MurphyCellularSimple is in PR #17495 (issue #17494), now over a commutative ring whose nonzero Gram entries are units. Waits on the owner's merge card. Which partitions have a nonzero Gram form stays open.

2026-12-22: PR #17495 is on main, so the classification of simple modules at any invertible q is done. Still open: which partitions have a nonzero Gram form (Dipper-James, e-restricted).

2026-12-24, reread against main 6dec31ca1a8 (thread "Clear the stabilization platform chores"): the work recorded above is on main, so nothing here waits for a pull request. Next: which partitions have a nonzero Gram form (Dipper-James, e-restricted).
