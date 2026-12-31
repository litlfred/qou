---
# qou-kos1
$schema: bean/1.0.0
title: 'Prove the Kirillov-Ostrik list of algebras at every level'
status: completed
type: task
priority: high
created_at: 2026-12-23T14:38:00Z
updated_at: 2026-12-31T16:28:37Z
parent: qou-pcit
targets:
    - 'prop:kirillov-ostrik-ade-bring'
    - 'prop:exceptional-algebras-level-k'
    - 'prop:exceptional-algebras-local-modules'
---
Owner direction, 2026-12-22 21:59Z, verbatim: "No exceptions. Do everything as general as possible".

Issue #18382. prop:kirillov-ostrik-ade-bring cites the classification. Proved: every separable algebra with one-dimensional Hom(1, A) and trivial twist, in any category with the SU(2) fusion rules at level k >= 1, has multiplicities of type A, D_even, E6 or E8 (Lean kirillovOstrik_list, kirillovOstrik_list_of_twist). Commutativity is not used.

Open: existence and commutativity of the algebras of type D_even (simple current), E6 and E8; a concrete category in Lean that satisfies LevelRules (semisimplified Temperley-Lieb at a root of unity). Claimed by thread "Prove all temporarily approved results".

2026-12-23: type D proved under stated conditions: HeckeTemperleyLieb/KirillovOstrikTypeD.lean and MathlibExt/CategoryTheory/Monoidal/OrderTwoAlgebra.lean. Next: the same inside TLMonObj (TLGluedFusion) over any commutative ring, then E6 and E8.

2026-12-23, 15:55Z: type D is also proved inside TLMonObj over any commutative ring (HeckeTemperleyLieb/TLGluedTypeD.lean, typeD_obj). On branch claude/project-thread-u2h2qw at fc4f338, decision card open.

Route for E6 (k = 10) and E8 (k = 28): the algebra is the internal endomorphism object of the end vertex of the E6 or E8 graph.
1. Done (not yet pushed; patch in project files, round5/e6-e8): MathlibExt/CategoryTheory/Monoidal/InternalEnd.lean. An internal endomorphism object is a monoid object, so associativity needs no 6j symbols.
2. HeckeTemperleyLieb/TLPathModel.lean already has TL_n on paths of a graph over any commutative ring (repE, repE_incl). To do: the negligible ideal acts by 0 when the graph has Coxeter number k + 2 (p_{k+1} has rank 0 by the recursion of the adjacency matrix), then the presheaf of functions on closed paths at a vertex v, with concatenation as its product.
3. Representability: V_j occurs as often as the closed walks at v in U_j(adjacency) say, that is 0, 6 for E6 and 0, 10, 18, 28 for E8.
4. Separability, then commutativity. For E6 the braiding on V_6 x V_6 -> V_0 and V_6 is a scalar, computed from the twist. For E8 the mixed components need a further argument.

2026-12-23T15:57Z: two more steps done on the local branch (patch: project files, round5/e6-e8/all.patch). HeckeTemperleyLieb/TLNegligibleKernel.lean (eq_zero_of_negl): a tower of representations that kills p_k kills every negligible element. HeckeTemperleyLieb/TLWeightedPath.lean (wRepE): the path representation with edge weights w(a,x) w(x,a) = 1, over any commutative ring and without square roots. Next: p_k acts by zero for E6 (k = 10) and E8 (k = 28), from the ranks r(n+1,c) = sum over neighbours b of c of r(n,b), minus r(n-1,c) (Module.rankAtStalk); then the functor through TLGlued.desc and the product by concatenation of closed paths.

2026-12-23, 19:30Z: everything is proved, over any commutative ring.
- PR 18491 (Lean only, with the merge steward): the algebras of type E6 and E8 exist (algebra_six, algebra_eight).
- Next PR (decision card open, because it changes paper text): both are commutative and separable (comm_separable_six, comm_separable_eight), one module for every vertex, and the local modules (modules_six: V0+V6, V4+V10, V3+V7; modules_eight: V0+V10+V18+V28, V6+V12+V16+V22). General statement for a bipartite graph: exists_isModuleList. Text: prop:exceptional-algebras-level-k and prop:exceptional-algebras-local-modules. Patch: project files, round5/e6-e8/all.patch.
Close this bean when the second PR is merged.

## 2026-12-31 — Verified Closed

Verified closed on `origin/main` (`f5c90ea0fc0a`): PR `#18491` (`4ad7eb0a3e`) and the subsequent text PR landed on `main`. All 7 Lean modules (`HeckeTemperleyLieb/{KirillovOstrikTypeD,TLGluedTypeD,TLExceptionalSix,TLExceptionalEight,TLExceptionalStatement,TLExceptionalModules,TLLocalModules}.lean`) are present on `origin/main` with `0` `sorry`, and both target blocks `folio/meqou-geometry-and-mass/brings-surface/exceptional-algebras-level-k.ts` (`QOU.HeckeTemperleyLieb.TLPathPresheaf.exceptional_algebras`) and `folio/meqou-geometry-and-mass/brings-surface/exceptional-algebras-local-modules.ts` (`QOU.HeckeTemperleyLieb.exceptional_algebras_local_modules`) are merged.
