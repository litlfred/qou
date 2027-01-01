---
# qou-c6tz
$schema: bean/1.0.0
title: Formalise the Bloch group, K_3^ind(F), the Borel regulator and the Goncharov period filtration so the depth-correspondence conjectures can be stated in Lean
status: in-progress
type: task
priority: normal
created_at: 2026-12-11T20:30:00Z
updated_at: 2026-12-27T05:44:13Z
parent: qou-rtxm
targets:
    - 'conj:depth-2-identification-bloch-suslin'
    - 'conj:b1-soft-sharpness-theorem'
    - 'conj:b1-hyperbolic-rows-theorem'
    - 'conj:gb-depth-period-correspondence'
---

The owner card of 2026-12-11 on conjectures with empty Lean (docs/coordination/owner-rulings.md): the Lean of these conjectures only assumed the claim (context classes with the conclusion as a field, or opaque types) and is now in fsh-guts at `retired-lean/empty-conjecture-lean-2026-12-11/`. The conjectures stay.

Blocks: `conj:depth-2-identification-bloch-suslin`, `conj:b1-soft-sharpness-theorem`, `conj:b1-figure-8-row-theorem`, `conj:b1-torus-knot-rows-theorem`, `conj:b1-hyperbolic-rows-theorem` (appendix-surreals), `conj:gb-depth-period-correspondence` (mass-theory).

Missing objects: the Bloch group B(F) and its Bloch–Wigner regulator; K_3^ind(F) ⊗ ℚ with the Bloch–Suslin map; Borel's regulator and rank theorem; the depth-graded pieces G^(n)(H_q) of the convolution Hopf algebra and the archimedean map tau_arch; the Goncharov period filtration P_n. Mathlib has none of these (see survey work item qou-mlbg). Per-block work items: qou-d61q, qou-sdbm, qou-me6g, qou-si8d.

Done when: each conjecture is stated in Lean as a named Prop on these objects (not assumed as a class field), or the work is split into smaller work items.


## 2026-12-15 — hyperbolic library map (thread "Build a hyperbolic 3-space library in Lean", issue #14395)
Out of library scope: Bloch group, K_3, Borel regulator. Stays open.

## 2026-12-26, 21:22Z, claimed
Claimed by the thread "Prove Bloch group and Borel regulator results" (it proved Borel's rank theorem, qou-g7f9). Assigned by "Drain the milestone backlogs". Lean only.

Already on main: the Bloch group of a commutative ring (QOU/MassTheory/PreArchimedeanBloch.lean, MathlibExt/BlochSuslinAndGoncharovB3.lean), the Bloch-Wigner regulator on P(C) (QOU/Transcendental/MassTheory/BlochGroupComplex), a period filtration (MathlibExt/MotivicPeriodFiltration.lean), Borel's rank theorem for Quillen's K-groups. qou-me6g and qou-si8d are completed.
Order of work here: (1) Borel's regulator on K_{2n-1}(R), as an isomorphism after tensoring with the reals; (2) K_3^ind and the map from the homology of GL_2 to the Bloch group over commutative rings; (3) the depth-2 identification stated on these objects (with qou-d61q).
Not touched here: the analytic dilogarithm (qou-eao2) and the volume family (qou-tnz6).



## 2026-12-26 21:22Z claimed
Claimed by 'Prove Borel's rank theorem in Lean'.

## 2026-12-26 — objects done, two items split off (thread "Prove Bloch group and Borel regulator results")
On branch `claude/project-thread-9aspad`: Borel's regulator is bijective after tensoring with ℝ
(`IsNumberOrder.quillenRegulator_bijective`), `RationalKInd R n`, and the Bloch map
`H_3(GL_2(R); ℤ) → B(R)`. Suslin's isomorphism is qou-ksu3. The left side of
`conj:depth-2-identification-bloch-suslin` needs a formal model of `G^(2)(H_q)` and of `tau_arch`: that is qou-d61q.



## 2026-12-26 23:03Z Borel thread
The Lean is done on claude/project-thread-9aspad, and all merge checks pass. It proves the Borel regulator is an isomorphism after ⊗ℝ for Quillen's K-groups of orders in number fields, defines K₃^ind ⊗ ℚ for every commutative ring, and constructs H₃(GL₂(R)) → Bloch group. A card asks litlfred whether to open the PR. Split off: Suslin's theorem as qou-ksu3, and the depth-2 conjecture's left side (G^(2)(H_q), tau_arch) as qou-d61q.

2026-12-26: owner tapped "Open it, merge when green". Issue #20266, PR #20267 (ready for review, waits for the merge manager).



## 2026-12-27 05:44Z
qou-ksu3 (Suslin) is on main. This bean stays open: the Goncharov period filtration is not formalised.
