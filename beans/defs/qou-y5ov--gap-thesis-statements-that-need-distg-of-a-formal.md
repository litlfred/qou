---
# qou-y5ov
$schema: bean/1.0.0
title: 'GAP: thesis statements that need Dist(G) of a formal group in Lean'
status: in-progress
type: task
priority: normal
tags:
    - github-issue
created_at: 2026-12-04T07:07:21Z
updated_at: 2026-12-22T11:22:38Z
parent: qou-rtxm
targets:
    - 'lem:product-lemma'
    - 'lem:commutator-lemma'
    - 'prop:change-of-coordinates'
    - 'prop:commutative-model'
    - 'prop:morphism-to-skew-poisson'
    - 'prop:skew-poisson-from-group'
    - 'prop:spl1-to-fg1'
    - 'prop:weak-deformation-family'
    - 'prop:change-of-basis'
    - 'prop:ug-first-order'
    - 'thm:main-equivalence'
    - 'prop:field-normal-forms'
    - 'prop:field-gs-criterion'
---

From the 2026-12-04 Lean backfill of the leitner2005 folio (issue #11200 thread). No Lean object Dist(G) (distribution algebra of a formal group) exists yet, so these 13 blocks have no honest Lean statement: lem:product-lemma (6.2.11), lem:commutator-lemma (6.2.6), prop:change-of-coordinates (6.3.1), prop:commutative-model (6.2.2), prop:morphism-to-skew-poisson (6.3.3), prop:skew-poisson-from-group (6.2.5), prop:spl1-to-fg1 (6.3.2), prop:weak-deformation-family (6.2.9), prop:change-of-basis (5.1.3), prop:ug-first-order (3.2.3), thm:main-equivalence (1.0.1), plus the field-case Gröbner results prop:field-normal-forms (3.1.5) and prop:field-gs-criterion (3.1.6), which need the general-A Def 5.1 theory. Next honest step: define Dist(G) for QOU.FormalGroups.FormalGroupLaw (dual of the coordinate ring, Dieudonné II.2), prove the basis {delta^I} (Prop 5.1.3), then state the rest. Do not add trivial-true placeholders.



2026-12-04 correction: the body above says no Lean Dist(G) exists. That was wrong. QOU.FormalGroups.Dist (QOU/LiftingDescent/Distributions.lean) is Dist(G), with conv proved associative and unital, sorry-free; Leitner2005.DistPresentation.DistConvAlg makes it a ring. The real gap is the leading-term structure. Done in PR #11218 (issue #11217): Leitner2005.Thesis.DistFiltration, i.e. structure constants, the degree bound, Dist_m*Dist_n in Dist_{m+n}, and Rem 4.2.10 (mem_filt_iff). Next: (5.1.1.1.2), meaning delta_d*delta_e = C(d+e,d) delta_{d+e} + lower; then Prop 5.1.3.

2026-12-04 (PR #11218): done. (5.1.1.1.2) is conv_single_single_leading. Prop 5.1.3 (prop:change-of-basis) is DistMultBasis.multiplicativeBasis, together with mulBasis_hasLead (leading coefficient I!_p) and triangularBasis. All sorry-free. Remaining items: 6.2.11, 6.2.6, 6.3.1, 6.2.2, 6.3.3, 6.2.5, 6.3.2, 6.2.9, 3.2.3, 1.0.1, 3.1.5, 3.1.6. Next to try: lem:product-lemma (6.2.11).


2026-12-04: Lemma 6.2.11 done (Thesis/DistProduct.lean, product_lemma, c9dc2cc98). Prop. 5.2.2 now unconditional (Thesis/DistPresentationFull.lean, dist_presentation, d6af3390c): the basis hypothesis is discharged from Prop. 5.1.3. Remaining: 6.2.6, 6.2.2, 6.3.1, 6.3.3, 6.2.5, 6.3.2, 6.2.9, 3.2.3, 1.0.1, 3.1.5, 3.1.6.


- 2026-12-04: Lemma 6.2.6 done — `Leitner2005.Thesis.DistCommutator.commutator_lemma` (commit 8fd32aade), sorry-free. Remaining: 6.2.2, 6.2.5, 6.2.9, 6.3.x, 3.2.3, 1.0.1, 3.1.5–6.


- 2026-12-04: Prop 6.2.2 done for 1-geometric coordinates with commutative H_i — `DistCommutativeModel.commutative_model` (492ee9b85). Remaining: 6.2.5, 6.2.9, 6.3.x, 3.2.3, 1.0.1, 3.1.5–6.


2026-12-04: Props 3.1.5 and 3.1.6 done (764be1d10, GroebnerShirshov.isCompl_remainderModule / isGroebnerBasis_of_LM, sorry-free). Still open here: 6.2.5, 6.2.9, 6.3.x, 3.2.3, 1.0.1.


2026-12-04: Prop 3.2.3 done (e58465d21, PoissonAlgebra.ordSym_mul, sorry-free; abstract algebra with ε central killing commutators, U𝔤_λ/PBW not constructed). Still open: 6.2.5, 6.2.9, 6.3.x, 1.0.1.



Also tracks GitHub issue https://github.com/litlfred/qou/issues/12088 (#12088: Formalise affine group schemes and formal-group infrastructure in Lean (layered)), linked 2026-12-22 when the owner chose "File all of them".
