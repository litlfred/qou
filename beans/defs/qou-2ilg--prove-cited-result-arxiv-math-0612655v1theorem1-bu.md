---
# qou-2ilg
$schema: bean/1.0.0
title: Prove cited result arxiv-math-0612655v1#theorem:1 (butruille2010) in Lean
status: completed
type: task
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T17:29:21Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-5vkl
---

Cited result `arxiv-math-0612655v1#theorem:1` (butruille2010) is stated in Lean but not proved: `cited-result-audit.py` puts it on the rung **stated**, i.e. the linked declarations are named hypotheses with no proof (origin/main 25f7442672, 2026-12-23).

Lean: `BraidKnotOctonion/ButruilleHomogeneousNearlyKahler.lean`
Declarations: `QOU.Eightfold.ButruilleNK.ButruilleThm1`

Statement as extracted (may be garbled by PDF extraction): Nearly Kahler, 6-dimensional, Riemannian homogeneous mani-

## Done when
- [x] A theorem with no `sorry` or axiom states the result, over a commutative ring where the result allows it (owner rule 2026-12-23), and carries `Cited result: arxiv-math-0612655v1#theorem:1` in its doc comment.
- [x] `cited-result-audit.py` reports it as **proved**.

No empirical values in the proof. List: /mnt/project-files/milestone-drain-2026-12-22/round5/cited-34-unproved.tsv. Filed by lane 3 (session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW) at the request of the lane 1 thread.

2026-12-23 17:40Z: claimed by the thread "Prove hydrogen spectrum is complete" (branch claude/project-thread-5b6um8).
This id is also used by beans/defs/qou-2ilf.md (icosahedral lift), which is a different, completed or running task.

2026-12-23: Released, no Lean written. The statement was read and no free data or counterexample was found; the file has no sorry. A proof needs isometry groups as Lie groups, the classification of the pairs (G, H), and covering spaces. Files: /mnt/project-files/cited-geometry-2026-12-23/.

## 2026-12-24 claimed, general pieces first
Thread "Complete the mass theory results, I–P", https://claude.ai/code/session_01Qmmkt4y4ks9fy9jda4aR4p .

A difference between the statement and the source: Theorem 1 also says that each of the four spaces carries an invariant nearly Kähler structure. ButruilleThm1 takes the four models as data (ButruilleTheory), so it does not assert that they exist. A full proof also needs Nonempty ButruilleTheory.

First piece: the algebra of 3-symmetric spaces. For a Lie algebra over a commutative ring with an automorphism of order 3, the invariant nearly Kähler identity on the complement of the fixed subalgebra (the existence half, on the level of Lie algebras). Nothing is proved yet.

2026-12-24: first piece in PR #18575 (issue #18574, which lists the pieces that follow): MathlibExt/ThreeSymmetric.lean, Proposition 1.10 and its sources on the level of Lie algebras. Theorem 1 is not proved.

2026-12-24: second piece in PR #18584, on top of #18575: MathlibExt/ThreeSymmetricSkew.lean, the real forms (skew elements of an algebra with an involution) and the patterns of SU(3)/T² and Sp(2)/U(1)Sp(1) from idempotents. Next: check the hypotheses for M₃(ℂ) and M₂(ℍ) (matrix-use ratchet: no new file may use Matrix, so this needs a basis-free form or a ruling), then G₂/SU(3) through derivations of the octonions, then uniqueness (Props 2.5, 3.2, 3.3, Cor. 4.3).

2026-12-24: PRs #18575 and #18584 merged. Third piece in PR #18638: MathlibExt/ThreeSymmetricUnique.lean, the metric is unique up to scale once it is diagonal on the three parts (flag algebra). Left there: Schur for the torus, and uniqueness of J.

2026-12-24: PR #18638 merged. Fourth piece in PR #18801: MathlibExt/ThreeSymmetricComplex.lean, uniqueness of metric and J together for the flag algebra, among the structures that are cᵢ g and ±K on the three parts. Left there: Schur for the torus. Next: matrix examples, G₂/SU(3), Lemma 5.1, manifolds.

2026-12-26: PR #18801 merged (2026-12-24 13:04Z). Four Lie algebra pieces are on main. Card posted to litlfred on how far to take the rest.

2026-12-26: fifth piece on branch claude/project-thread-e5cdx0-nk5, head 2b5476fc9b: ThreeSymmetricSchur.lean (Schur for the torus, so the strict structure on the flag algebra is unique among all invariant ones) and ThreeSymmetricSphere.lean (tensors of S⁶ from the conjugate cross product). Checks pass; owner card posted for the PR. Left in the algebra: the Lie algebra G₂ behind S⁶ with uniqueness, uniqueness for Sp(2)/U(1)Sp(1) and S³ × S³, the matrix examples.

2026-12-26: PR #20275 (approved by litlfred, DR-2931) is labelled ready-to-merge.

2026-12-27: the algebra part is written and handed to the merge manager, in this order: #20275, #20308 (uniqueness on S⁶, Sp(2)/U(1)Sp(1), S³ × S³ under SU(2)³; the Lie algebra G₂ as derivations of the octonions), #20312 (Proposition 2.5, S³ × S³ under SU(2)² only), #20325 (the concrete algebras of SU(3)/T² and Sp(2)/U(1)Sp(1) as linear maps). Owner approvals DR-2931, DR-2987, DR-2988, DR-2989. Theorem 1 is not proved. Left: Lemma 5.1 (the list of pairs; the source uses Myers' theorem and the homotopy sequence), the four spaces as manifolds (Nonempty ButruilleTheory), isometry groups, coverings.

2026-12-27: #20275, #20308, #20312 and #20325 merged. The uniqueness part is on main on the level of Lie algebras for all four spaces. Theorem 1 is not proved. Lemma 5.1 is started on branch claude/project-thread-e5cdx0-nk9 (ThreeSymmetricIsotropy.lean, ThreeSymmetricSubalgebra.lean).

2026-12-27 (2): first part of Lemma 5.1 is PR #20585. Branch claude/project-thread-e5cdx0-nk10 has the possible isotropy algebras (ThreeSymmetricSu3List.lean) and the Einstein property with "no invariant closed one-form" (ThreeSymmetricClosedForm, Ricci, Einstein). Open: the list of pairs (g, h); the manifold part.

2026-12-27 (3): the second part of Lemma 5.1 is in PR #20585 too. For isotropy T2, U(2), SU(3) the Lie algebra is unique (ThreeSymmetricRankTwo). Next cases, from a Groebner basis computation (not a proof yet), with bracket [x,y]_m = J P(x,y) + (S x y - S y x)/2 and S : m -> su(3) equivariant:
- h = standard su(2): the Jacobi identity forces a^2 + 4 b^2 + 4 = 0 for two real parameters of S, so no such pair exists.
- h = so(3): a family with two free real parameters; expected reading: the choice of complement m in so(3) + so(3) + so(3).
- h = u(1) and h = 0: not computed.

2026-12-27 (4): on branch claude/project-thread-e5cdx0-nk12: h = su(2) is excluded (ThreeSymmetricSu2) and h = so(3) determines g after a change of complement (ThreeSymmetricSo3). Open: h = u(1) and h = 0, then the manifold part.

Plan for the two open cases (not proved yet):
- h = u(1): g = h + [g, g] is proved. If [g, g] has dimension 6, then h meets it in 0, so [g, g] is a second complement and the case reduces to h = 0. Otherwise g is perfect of dimension 7, and no compact Lie algebra is.
- h = 0: g is perfect of dimension 6 with an invariant inner product. Show g = so(3) + so(3), then use ThreeSymmetricLedgerObataUnique (nearlyKahler_unique).
- So what is missing is the classification of perfect real Lie algebras with an invariant inner product in dimensions 6 and 7, and the existence of the invariant inner product (compactness, from the Einstein property).

2026-12-27 (5): both open cases are settled on the level of Lie algebras in PR #20750 (after #20585 and #20693), given an invariant inner product on g:
- h = 0: g = so(3) + so(3) (ThreeSymmetricCompactSix), and the structure is unique up to scale by the merged ThreeSymmetricSphereProduct (ThreeSymmetricLeftInvariant).
- h = u(1): no compact Lie algebra with centre zero has dimension 7 (ThreeSymmetricCompactSeven), so [g, g] is a second complement and carries the standard structure (ThreeSymmetricCircle).
- ThreeSymmetricAdapted: an adapted basis exists for every strict structure, so IsAdapted is no longer an assumption on the space.
- Still missing: the invariant inner product itself (compactness, by Myers from the Einstein property) and the manifold part (isometry groups, coverings). Theorem 1 and Lemma 5.1 stay cited.

2026-12-27 (6): a plan (not proved yet) to remove the hypothesis "invariant inner product" for h = 0 without Myers. No published algebraic proof was found in a first search.
- If C tensor g = so(3, C) + so(3, C): the uniqueness theorem holds over C. It gives g(X, Y) = m (2 x.x' - x.y' - y.x' + 2 y.y') there. With S = x.x' + y.y' (a multiple of the Killing form) and S = g(beta ., .), beta satisfies 3 m^2 beta^2 - 4 m beta + 1 = 0. So 4 m S(X, X) = 3 m^2 |beta X|^2 + |X|^2 > 0, and m S is an invariant inner product.
- A Lie algebra of dimension 6 with nondegenerate Killing form has this complexification: rank 2 and four roots.
- If the Killing form is degenerate: for an Einstein metric with constant c > 0 every derivation D satisfies c tr D = -(1/2) sum_i B(D e_i, e_i). The grading derivation of the radical has positive trace and B(D ., .) = 0, a contradiction. This needs a Levi decomposition in dimension 6.

2026-12-27 (7): the plan in (6) is carried out, by another route in places. On the level of Lie algebras the list of Theorem 1 is proved without compactness:
- h = 0 without compactness: PR #20829 (ThreeSymmetricNoCompact).
- h = u(1) without compactness: branch claude/project-thread-e5cdx0-nk15 (ThreeSymmetricPerfectSeven, ThreeSymmetricIsotropyCircle).
- All cases joined, and uniqueness for dim h = 2, 3, 4, 8: branch nk16 (ThreeSymmetricClassification: IsNearlyKahlerPair.classification, .unique).
- The Lie algebras named, su(3), so(3)^3, sp(2), g2: branch nk17 (ThreeSymmetricIdentification: IsNearlyKahlerPair.lieAlgebra). It contains nk15 and nk16. The owner is asked on one card whether to open and merge it.
- Still missing: the manifold part (a homogeneous space G/H gives such a pair, isometry groups, coverings). Theorem 1 and Lemma 5.1 stay cited.

2026-12-27 (8): all of this is on main: PRs #20585, #20693, #20750, #20829, #20847 (DR-3601 to DR-3606). Only the manifold part is left.

2026-12-28 (9): the first manifold step, on branch claude/project-thread-e5cdx0-nk18 (owner tap 2026-12-27 23:45Z). The owner is asked on one card whether to open and merge it.
- A Lie group with a countable base acts transitively, by automorphisms and with no infinitesimal kernel, on a connected strict nearly Kähler 6-manifold. Then its Lie algebra is su(3), so(3)^3, sp(2) or g2, or it has dimension at most 7 and contains a local copy of S3 x S3 (ButruilleTransitiveSpan, ButruilleTransitiveProduct). No compactness.
- Used on the way: Killing fields are determined by their 1-jet (KillingRigidity), a map of constant rank below the dimension has an image with empty interior (ConstantRank), the invariant complement from the Killing form (ThreeSymmetricComplement).
- Still missing for Theorem 1: the automorphism group is a Lie group (Myers-Steenrod), coverings, and the four model manifolds with their structures.

2026-12-28 (10): the first manifold step is on main: PR #21102 (DR-3607). Still missing for Theorem 1: Myers-Steenrod, coverings, the four model manifolds.

2026-12-28 (11): the model S³ × S³, on branch claude/project-thread-e5cdx0-nk20 (owner tap 2026-12-28 01:42Z). The owner is asked on one card whether to open and merge it.
- SU(2) × SU(2) with its invariant strict nearly Kähler structure is a `HomogeneousModel (SU 2 × SU 2) ⊥` (ButruilleModelS3S3). The step from invariant data at a point to the manifold is general (InvariantNearlyKahler): each other model needs one chart, an invariant coframe and the algebra at the point.
- Still missing for Theorem 1: uniqueness on S³ × S³ (Prop. 2.5), S⁶, CP³, the flag manifold, Myers-Steenrod, coverings.

2026-12-28 (12): the model S³ × S³ is PR #21141 (DR-3608). Its uniqueness (Prop. 2.5) is proved on branch claude/project-thread-e5cdx0-nk21: `uniqueInvariant_modelS3S3`. The owner is asked on one card whether to open and merge it.
- General for all four models: `InvariantNK.exists_data`, an invariant structure is the structure of its data at the base point.
- Still missing for Theorem 1: S⁶, CP³, the flag manifold, each with uniqueness; Myers-Steenrod; coverings.

2026-12-28 (13): the uniqueness on S³ × S³ is PR #21152 (DR-3609). The model S⁶ = G₂/SU(3) and its uniqueness are proved on branch claude/project-thread-e5cdx0-nk22: `modelS6`, `uniqueInvariant_modelS6`. The owner is asked on one card whether to open and merge it.
- `InvariantTensorNearlyKahler`: a second general step, from invariant tensor fields in one chart, with no section of the group. It is the shorter route for CP³ and the flag manifold.
- `CrossSevenAutomorphism`: the stabiliser of the 3-form is in O(7), over each linearly ordered commutative ring.
- Still missing for Theorem 1: CP³, the flag manifold, each with uniqueness; Myers-Steenrod; coverings.

2026-12-28 (14): the model S⁶ and its uniqueness are merged, PR #21170 (DR-3610). The flag manifold SU(3)/U(1)² and its uniqueness are proved on branch claude/project-thread-e5cdx0-nk23: `modelFlag`, `uniqueInvariant_modelFlag`. The owner is asked on one card whether to open and merge it.
- The chart is the big cell with the coordinates of the first and the last column. The proof has the Koszul formula for the whole family of invariant almost Hermitian structures (three weights, three signs), so uniqueness is an equation for the parameters.
- Still missing for Theorem 1: CP³ = Sp(2)/U(1)Sp(1) with uniqueness; Myers-Steenrod; coverings.

2026-12-28 (15): the last model ℂP³ = Sp(2)/U(1)Sp(1) and its uniqueness are proved on branch claude/project-thread-e5cdx0-nk24 (it contains nk23): `modelCP3`, `uniqueInvariant_modelCP3`. All four models are done. `butruilleThm1_iff` (`ButruilleFourModels`): for `fourModels`, Theorem 1 is equivalent to its classification clause. The owner is asked on one card whether to open and merge both models.
- Invariant metrics have two weights x (vertical), y (horizontal) and two signs; nearly Kähler and strict give y = 2x and opposite signs.
- Still missing for Theorem 1: the classification clause only (each homogeneous strict nearly Kähler 6-manifold is a finite quotient of a model): the isometry group acts as a Lie group, the list of the pairs (g, h), coverings.

2026-12-28 (16): the owner card for the last two models (nk24) is open. First step of the classification clause, on branch claude/project-thread-e5cdx0-nk25: all four models are simply connected (`simplyConnected_modelS3S3`, `simplyConnected_modelS6`, `simplyConnected_modelCP3`, `simplyConnected_modelFlag`). General pieces: `simplyConnectedSpace_of_cover`, `ChartedAction.simplyConnectedSpace`, `Gauge.simplyConnectedSpace`.
Plan for the rest (not proved yet):
- The germs of local nearly Kähler maps from a model Y to a homogeneous X form a covering space of Y. Y is simply connected, so a germ extends to a map Y → X (`exists_label_of_cocycle` in `SimplyConnectedCocycle`, or `IsCoveringMap.existsUnique_continuousMap_lifts`). Y is compact, so the map is a finite covering. The same argument for Y → Y gives the finite group of automorphisms.
- A local nearly Kähler map near one point: from the list of Lie algebras (`lieAlgebra_of_transitive_action`, `exists_so3_prod_of_finrank_le_seven`) and the uniqueness on each model.
- The group of automorphisms of X is a Lie group that acts transitively (Myers-Steenrod). Not in Mathlib.

2026-12-28 (17): PR #21204 (all four models, `butruilleThm1_iff`) is merged. On branch claude/project-thread-e5cdx0-nk25:
- `isFiniteQuotientOf_of_local` (`ButruilleFiniteQuotient`): a locally equivariant local homothety from an open set of a compact simply connected model to X makes X a finite quotient of the model. It uses `exists_equivariant_extension`, `IsNKHomothetyNear.eq_of_frequently` (unique continuation, from `isometry_eq_id`) and `IsLocalHomeomorph.exists_finite_deck`.
On branch claude/project-thread-e5cdx0-nk26: the theorem of Frobenius for total differential equations, `MathlibExt.TotalDifferential.exists_solution`, with `solution_unique` and `contDiffAt_solution`.
Plan for the local map (not proved yet). Let 𝔤 be the Lie algebra of a model group G inside a matrix algebra, L' the Lie algebra of a Lie group Γ acting on X, λ : 𝔤 → L' the homomorphism from the classification.
- exp : 𝔤 → G has D exp(a) k = θ(a)k · exp(a) with θ(a)k in 𝔤, and θ satisfies the Maurer-Cartan equation.
- Frobenius gives ψ : 𝔤 → Γ near 0 with Dψ(a)k = λ(θ(a)k) · ψ(a). By uniqueness Ad ψ(a) λξ = λ Ad exp(a) ξ.
- f₀(exp(a) o) := ψ(a) x is a local homothety, and f₀ ∘ exp(a) and ψ(a) ∘ f₀ have the same first jet at o, so they agree near o.
Then Myers-Steenrod for X.

2026-12-28 (18): PR #21235 (four models simply connected, finite quotient step; DR-3615) is merged. On branch claude/project-thread-e5cdx0-nk26 the classification clause is proved, so all of Theorem 1: `butruilleThm1_fourModels` (`QOU/Transcendental/BraidKnotOctonion/ButruilleClassification.lean`), axioms propext, Classical.choice, Quot.sound. Not merged yet; the owner is asked on a card.
- The proof does not need Myers-Steenrod. The infinitesimal automorphisms of the unit frame at a point of X form a Lie algebra of finite dimension (`InvariantFrames`, `exists_algebra`). It is a nearly Kähler pair, and `IsNearlyKahlerPair.classification` gives isotropy of dimension 0, 1, 2, 3, 4 or 8.
- The Lie algebra of each model acts in the same way (`exists_model_algebra`). Equal pairs give germs of homotheties that extend to domains of a uniform size, so X is a finite quotient of the model (`isFiniteQuotientOf_of_algebra`).
- Reading of the source: strict nearly Kähler, and homogeneous under automorphisms of the nearly Kähler structure (errata (a) and (b) in `ButruilleHomogeneousNearlyKahler.lean`).

2026-12-28 (19): PR #21267 is merged (DR-3616). `cited-result-audit.py` lists `arxiv-math-0612655v1#theorem:1` as proved. Done.

## 2026-12-29 tracker hygiene (qou-w3yy)
Re-issued bean ID from duplicate `qou-2ilf` (already owned by `qou-2ilf.md` icosahedral lift, cited in `docs/coordination/owner-rulings.md`) to `qou-2ilg`.
