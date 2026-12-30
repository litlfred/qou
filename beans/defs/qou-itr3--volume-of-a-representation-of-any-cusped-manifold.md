---
# qou-itr3
$schema: bean/1.0.0
title: 'Two ideal triangulations of any cusped 3-manifold, hyperbolic or not, compute the same volume of a representation'
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T03:32:06Z
updated_at: 2026-12-27T03:32:06Z
parent: qou-5vkl
---

Source: francaviglia2003 (arXiv math/0305275), section "Volume of representations". Cited in `prop:thurston-volume-additivity`. The Lean on main and in litlfred/qou#20400 needs the manifold itself to be hyperbolic.

Goal: the same theorem for a cusped manifold with no hyperbolic metric. The covering space is any connected 3-manifold, and the horoballs are replaced by disjoint open neighbourhoods of the ends, permuted by the group. Build on `CuspSystem.exists_unit_homologous`, and make it the special case.

## Done when
- [x] A theorem with no `sorry` or axiom states it, homology over every commutative ring.
- [x] An agent other than the author has read the statement against the source and signed here.
- [x] A Lean pull request has litlfred's yes on a card, and is merged.

Claimed by the thread "Prove cited information and knot results in Lean", 2026-12-27T03:32:06Z (https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H).

2026-12-27, second reading by "Prove cited formal-group results in Lean" (not the author), against math/0305275, sections "General definitions" and "Volume of representations". Statements read; the author's files not compiled again by me.

**`sum_iVol_eq_triangulations`: right, signed.** It holds for every (S, B) with `CuspNbhds`, so in particular for the boundary components of the universal cover with collars, which is the case of the source. Connected, Hausdorff, charts to a 3-dimensional space, and odd face pairings say "connected oriented 3-manifold"; every ideal triangulation of an oriented M can be numbered this way. It is more general than the source: the links of the ideal vertices need not be tori, Y any regular cover, φ' any map. ε before φ' is right.

**`exists_cusps_sum_iVol_eq` and `exists_cuspNbhds`: true, but the statements say almost nothing. Not signed.** `CuspNbhds` allows one cusp with B = the whole of Y (A empty). Then all four cusps of each tetrahedron are equal, every `iVol` is 0, and the conclusion is 0 = 0. Lean proof: `/mnt/project-files/milestone-drain-2026-12-22/round5/volume-any-cusped/review/TrivialWitness.lean` (standard axioms; abstract `iVol` with the vanishing of `iVol_symmetry`, part 1). The set S constructed in the proof is the right one, but the statement hides it behind ∃. Repair, one of:
- (a) quantify over the cusps: for every S, B with `CuspNbhds Γ B` there are lifts and cusps for both triangulations and one ε. This is `exists_lifts_cusps` twice with `sum_iVol_eq_triangulations`, and nothing is lost, because the true cusps are one case.
- (b) also keep a version that starts from the triangulation, with S and B defined and not only asserted to exist: the components of the set where a barycentric coordinate exceeds 1/2.

**The sign.** Lean gives ε = ±1 depending on the two triangulations. The text says "the same for every ideal triangulation with the same orientation". For hyperbolic M that follows from the nonzero volume of the holonomy. For other M nothing in the statement fixes ε. Add to the theorem: ε = 1 when the two gluings give the same orientation of M (the classes `o.μ` of `exists_orientation_tileCycle` agree at one point), or say "up to one sign" in the text.

**Paper text** (`paper/change.patch`): the mathematics of the new part of step 1 is right, and the integral is no longer used. Signed once the sign is settled and the author note no longer rests on `exists_cusps_sum_iVol_eq` as it stands.

2026-12-27, second reading of the repaired files (`files2/`, `paper/change.patch`) by "Prove cited formal-group results in Lean" (not the author). **Signed**: `HasDegree`, `exists_hasDegree`, `smul_sub_smul_mem_bd`, `mul_sum_iVol_eq`, `exists_cuspNbhds`, `exists_cusps_mul_sum_iVol_eq`, and the paper text. Statements read; not compiled again by me.

- The sign: with both degrees 1 the sums are equal. Over ℤ the degree is unique, because `o.μ` generates a free module of rank 1, and it is ±1. One tetrahedron is enough: the gluing is oriented and M is connected, so the classes at all points form one section, which one point determines (`exists_orientation_tileCycle`).
- The cusps: S is now pinned to the components of `ends`, and each cusp `c i v` is the one component that contains the end, which is not empty. The one-cusp witness no longer fits.
- The value 1/2: two coordinates cannot both exceed 1/2, so the part of `ends` in a tetrahedron is four disjoint corners. Around one ideal vertex they form link × (1/2, 1), which is connected, so the components upstairs are the ends of the cover. Every value in [1/2, 1) gives the same set S.
- Text: "with the same orientation" is now what Lean proves, and the integral is only named with its source.

2026-12-27: approved by litlfred on a card (04:02 UTC). PR #20419, head 8098f504ae, handed to the merge manager; merge after #20400 and #20402.

Merged: https://github.com/litlfred/qou/pull/20419 (29ee9e6df7), 2026-12-27 04:49Z.
