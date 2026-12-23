---
# qou-drmc
$schema: bean/1.0.0
title: De Rham comparison for arithmetic groups, then Borel's stable range, in Lean
status: in-progress
type: task
tags:
    - lean-formalisation
created_at: 2026-12-22T23:11:24Z
updated_at: 2026-12-23T12:35:00Z
parent: qou-g7f9
---

Items 4 and 6 of qou-g7f9: compare the cohomology of a discrete group acting on a symmetric space with invariant differential forms, then prove Borel's stable-range theorem. Project thread "Prove de Rham comparison for arithmetic groups", session https://claude.ai/code/session_01Qmmkt6rFnga8TqzgAfJNRa. litlfred, 2026-12-22 22:57Z: "Do all formalization that is necessary".

## Route
The symmetric space of GL_N(R) is the set of positive definite symmetric forms, and that of GL_N(C) the positive definite Hermitian forms. Both are open convex cones in a real vector space, and so are finite products of them. So the comparison can be done with Mathlib's forms on normed spaces (extDeriv), for a group acting smoothly and properly discontinuously on an open star-shaped set. No manifold is needed for Borel's theorem. The version for a contractible manifold is more general and needs forms on manifolds (qou-jvua, not claimed here).

## Slices
- S1 Duality: H^n(G; Hom(A, E)) = Hom(H_n(G; A), E) for E injective over any commutative ring k. Over a field, E = k.
- S2 Acyclic resolutions compute group cohomology: 0 -> A -> C^0 -> C^1 -> ... exact with C^i acyclic gives H^n(G; A) = H^n of the invariants of C.
- S3 Poincare lemma for smooth forms on an open star-shaped set.
- S4 Acyclicity of the G-module of smooth forms, for a properly discontinuous action, by a smooth partition of unity.
- S5 Comparison: H^n(G; R) = H^n of the G-invariant forms.
- S6 Forms invariant under the real group: the relative cochains C^*(g, K), closed on symmetric spaces. Definition of C^*(g, K) from "Prove relative Lie algebra cohomology of gl_N".
- S7 Borel's stable range. Needs Siegel sets from qou-rdgl.

## Progress (2026-12-23)
S1 to S6 are proved on branch `claude/project-thread-4oksij` (not on main; the pull request waits for the owner's card). S6 includes the map from the alternating forms fixed by the unitary groups to the functionals on H_n(GL_N(O_F); R), for every number field F. Its kernel and image are open until S7.

Correction to S6 and S7: the classes must be taken for the norm-one group G^1. On the full cone the form d log det is invariant and exact, so the map from all invariant forms is not injective.

## S7 plan: Borel's stable range for GL_N(O_F): list of slices

Status on 2026-12-23: a plan. Nothing below is proved in Lean unless it says so. The steps marked
"own argument" were worked out for this plan and checked on paper only, in outline.

### Statement to prove

F a number field, O its ring of integers, Γ = GL_N(O), X = product over the archimedean places of
the cones of positive definite Hermitian matrices, G = the group of real points.
For each degree q there is N(q) such that for N ≥ N(q) the map from G-invariant q-forms on X/ℝ_{>0}
to H^q(Γ; ℝ) (or ℂ) is an isomorphism. The bound N(q) need not be sharp, because homological
stability (branch claude/project-thread-7txkb2) lets N grow with q.

Already in Lean (branch claude/project-thread-4oksij): the map itself, from alternating forms fixed
by the unitary groups to H^q(Γ), and H^q(Γ) = cohomology of the Γ-invariant forms on X.

### Literature

| Source | What it proves | Use here |
|---|---|---|
| [Borel 1974](https://www.numdam.org/article/ASENS_1974_4_7_2_235_0.pdf), Thm 7.5, with Prop. 3.6 and Thm 7.4 | Injective for q ≤ c(G), surjective for q ≤ min(c(G), m(G)), for every arithmetic group | The main source |
| Matsushima, Garland (Borel's Thms 3.4 and 3.5) | A square-integrable harmonic form of degree ≤ m(G) is invariant | Slice 7f |
| [Kupers' notes](https://www.utsc.utoronto.ca/people/kupers/wp-content/uploads/sites/50/glzborel.pdf), [Jansen's thesis](https://geotop.math.ku.dk/research/past_ag_theses_and_projects/ms-theses/jansen.msthesis.2016.pdf/) | Borel's proof for SL_n(ℤ) | Second reading |
| [Bader and Sauer](https://arxiv.org/abs/2308.06517), Thm C | Isomorphism for degrees < rank, irreducible lattices in semisimple groups, unitary coefficients | Avoids harmonic forms, but needs filling functions of arithmetic lattices and the classification of cohomological unitary representations. Not chosen |
| Franke; Li and Sun; Grobner | Better ranges through automorphic forms | Not chosen |

These were read through summaries, except the introduction of Bader and Sauer, which was read
directly. The exact constants must be checked in Borel's text before slice 7f starts.

Borel's Theorem 7.4 uses the Borel-Serre compactification and a sheaf argument to show that each
class has a square-integrable representative. Slices 7a to 7c replace that by an explicit formula
(own argument). It gives a worse range, which is enough here.

### Slices

**7a. Integration over straight simplices.** X is convex. For points p_0,…,p_q the integral of a
q-form over the straight simplex is an iterate of the ray homotopy already in Lean, so Stokes'
formula follows from dh + hd = 1. Averaging each vertex p_i separately against a bump function gives
S(ω)(γ_0,…,γ_q), a homogeneous cocycle for closed Γ-invariant ω.
Needed: S computes the isomorphism already proved, up to a nonzero scalar; S is continuous for local L¹
convergence (in each point of the simplex some barycentric coordinate is ≥ 1/(q+1), so change
variables in that vertex). Mathlib lacks: Stokes on simplices (avoided).

**7b. The explicit form of a cocycle.** For a smooth φ on X/ℝ_{>0} whose Γ-translates sum to 1, put
W(c) = Σ c(γ_0,…,γ_q) φ_{γ_0} dφ_{γ_1} ∧ … ∧ dφ_{γ_q}.
Needed: dW = Wd; W and S are inverse on cohomology; for G-invariant η with S(η) = δb, an explicit ω
with dω = η, built from b, φ and simplex integrals of η.

**7c. Growth.** Let h(x) = ‖x‖·‖x⁻¹‖. Needed from reduction theory, for a Siegel set 𝔖 and a larger
one 𝔖′:
1. finitely many translates of 𝔖 cover Γ\X/ℝ_{>0};
2. only finitely many γ have γ𝔖′ ∩ 𝔖′ ≠ ∅, up to scaling (also for the finitely many translates);
3. a smooth φ, 0 ≤ φ ≤ 1, scale-invariant, equal to 1 on 𝔖, supported in 𝔖′, whose derivatives up to
   order 2 in the invariant metric are at most C·h^κ, with κ independent of N;
4. ∫ over 𝔖′/ℝ_{>0} of h^m dμ < ∞ whenever m < c·N − c′.
For 4: with x = n a² n*, h is comparable to (a_1/a_N)², and the invariant measure carries the factor
∏_{i<j}(a_i/a_j)^{-1} per real place, whose exponent on the i-th simple root is i(N−i) ≥ N−1. So the
integral converges for 2m < N−1.
Result: only finitely many values of c occur in W(c) near 𝔖, so W(c) and the ω of 7b are bounded by
h^{κ′(q)} with κ′ independent of N, hence square-integrable for N large.

**7d. Injectivity, by averaging.** T(ω) = ∫ over Γ\G¹ of g*ω, for ω integrable. T commutes with d,
fixes G-invariant forms, and its values are G-invariant, hence closed (proved). If an invariant η is dω
with ω as in 7b, then η = T(dω) = d(Tω) = 0. No harmonic forms are used.
Needed: finite volume of Γ\G¹, unimodularity, 7c.

**7e. Weak decomposition.** For a closed square-integrable ω, ω − T(ω) is the sum of a weakly closed and
weakly co-closed form θ, orthogonal to the invariant vectors, and an L² limit of forms dξ with ξ
smooth of compact support. By 7a, S evaluated on a cycle is L²-continuous and kills dξ. So the class of
ω is that of T(ω) once θ = 0.
Mathlib has orthogonal projections and quotient Haar measure. It lacks L² spaces of forms.

**7f. Vanishing of θ (Matsushima, Garland).** V a unitary representation of G¹ with no invariant
vector, θ in V ⊗ Λ^q of the tangent space, K-equivariant, weakly closed and co-closed. For q at most
Matsushima's constant, θ = 0.
Needed: (i) smoothing by convolution with a commutator estimate (Friedrichs), in place of elliptic
regularity; (ii) the identity for ‖dψ‖² + ‖δψ‖² on smooth vectors; (iii) the lower bound for the
curvature form on symmetric matrices, for real and complex places, giving m growing linearly in N.
Mathlib lacks smooth vectors of unitary representations and all of (ii) and (iii). This is the largest
slice.

**7g. Assembly.** 7a to 7f give the isomorphism for N ≥ N(q); with stability it holds for the stable
group.

### Order

7a, 7b and the statement of 7c do not depend on other threads. 7d then gives the lower bound for the
Betti numbers, and 7e and 7f the upper bound. If slice 7f proves hard, injectivity alone already gives
that the rank of the homology is at least Borel's value.

## Status (2026-12-23, 12:35Z)
S1 to S7 are proved in Lean, with no sorry and no new axioms. Main statement: `MathlibExt.GeneralLinear.stable_rational_homology`, for 1 ≤ q and 16 q + 2 ≤ N. The proof follows 7a to 7g above.
- Part 1, general theory: PR 18085, merged.
- Part 2, square-integrable forms: PR 18239, merged.
- Part 3, comparison theorem and homology theorem: PR 18295, open, with the merge steward.
It uses the vanishing theorem and form counts of PR 18099 and the reduction theory of PRs 18088 and 18164 (all merged). The final statement for K-theory is assembled in qou-g7f9.
This bean can close when PR 18295 is on main.

## Done when
S1 to S7 are proved in Lean with no sorry and no new axioms. A finished slice does not close this bean.
