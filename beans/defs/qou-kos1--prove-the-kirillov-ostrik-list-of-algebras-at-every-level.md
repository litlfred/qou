---
$schema: bean/1.0.0
title: 'Prove the Kirillov-Ostrik list of algebras at every level'
status: in-progress
type: task
priority: high
created_at: 2026-12-23T14:38:00Z
updated_at: 2026-12-23T14:38:00Z
parent: qou-pcit
---
Owner direction, 2026-12-22 21:59Z, verbatim: "No exceptions. Do everything as general as possible".

Issue #18382. prop:kirillov-ostrik-ade-bring cites the classification. Proved: every separable algebra with one-dimensional Hom(1, A) and trivial twist, in any category with the SU(2) fusion rules at level k >= 1, has multiplicities of type A, D_even, E6 or E8 (Lean kirillovOstrik_list, kirillovOstrik_list_of_twist). Commutativity is not used.

Open: existence and commutativity of the algebras of type D_even (simple current), E6 and E8; a concrete category in Lean that satisfies LevelRules (semisimplified Temperley-Lieb at a root of unity). Claimed by thread "Prove all temporarily approved results".

2026-12-23: type D proved under stated conditions: HeckeTemperleyLieb/KirillovOstrikTypeD.lean and MathlibExt/CategoryTheory/Monoidal/OrderTwoAlgebra.lean. Next: the same inside TLMonObj (TLGluedFusion) over any commutative ring, then E6 and E8.
