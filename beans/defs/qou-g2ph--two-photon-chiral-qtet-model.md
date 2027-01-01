---
# qou-g2ph
$schema: bean/1.0.0
title: 'Two-photon model: chiral and anti-chiral q-tetrahedra glued on a shared face'
status: todo
type: task
priority: high
tags:
    - graph-theory
created_at: 2026-11-29T19:45:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-tpg3
targets:
    - 'prop:operator-selection-lp'
    - 'rem:waist-pairing-bridge'
---

Write-up: docs/audits/2026-11-29-bring-icosahedral-volume-options.md section 6. Lean: QOU/BraidsAndKnots/QTetrahedronChirality.lean. Proved: oriented face gluing forces chiral against anti-chiral; photon face selection {0,2,4} with 9 two-to-two channels; quantum integers are bar-invariant, so the 6j weight is blind to chirality and the twist is not; the 2-3 move keeps the boundary but changes the apex resistance from 2/3 to 2/5. Cited: TV = RT times mirror RT. Open, as items a to e in section 6: 6j values for the 9 channels, a twist-weighted chiral transfer, an invariant interaction count compared with the gamma-gamma count 3, Kron-exact transfer on the Bring tower, and the ILP as face-weight positivity. The physical reading is speculative and stays out of proofs.

Interface for item (f), from the Kirchhoff thread: MathlibExt.Electrical TriLevel, TriLevel.next, TriLevel.towerExact and KronTower.effRes_tower (StellarTower.lean); copy liftLevel from BringLiftedTower.lean for the icosahedron sphere. Two gaps remain. There is no 3D Kennelly lemma: eliminating a tetrahedron centroid gives a K4 mesh, which is exact only with matching edge shares. And nothing links the braid-relation current (electrical_braid in NonabelianKron.lean) to the TL/QTetrahedron side. Also, the tower is over an ordered field; over a ring there are only one-vertex steps.

## Progress 19:50Z
- **3D Kennelly lemma: proved.** QOU/BraidsAndKnots/StellarTetrahedron.lean, PR to the merge train. `star_mesh_equal`: a star with n equal legs w reduces to a mesh of conductance w/n (n = 3 is Kennelly's rule, n = 4 the tetrahedron). `stellar_tet_exact`: the 1→4 refinement (centroid legs w, each of the six edges reduced by w/4) Kron-reduces exactly back to K4 with conductance g. `refined_positive`: the refinement stays positive for 0 < w < 4g.
- **Consequence.** A q-ball is a triangulated sphere surface with inner tetrahedra. Refining it by 1→3 on faces (Kirchhoff thread, stellar_refine_exact) and 1→4 on cells gives a Kron-exact tower, so effective resistances between old vertices are the same at every level. The photon-to-photon transfer is then well defined at the limit, and the 2–3 move ambiguity is removed by fixing the refinement scheme. Still to check: doing both steps in one level. Cell centroids form an independent set, so eliminate them first, then the face centres. A shared face must be refined identically from both sides.
- **The braid-current to TL link exists in the corpus. The earlier "gap" was wrong.** QOU/GrobnerShirshov/ElectricalTL.lean (#10381, thread "Explore braid relations as graph rewrites") shows that the Lam–Pylyavskyy electrical relation u1(a)u2(b)u1(c) = u2(bc/D)u1(D)u2(ab/D), which is the star–triangle (Kron) move, holds in TL3(d) exactly when d = 0, or on the locus D = b. For a = b = c that locus is 1 + d a + a^2 = 0, the uniform Kauffman-bracket crossing. MathlibExt/Electrical/NonabelianKron.lean has `electrical_braid` (#10404). The Kauffman–Lins recoupling behind the q-tetrahedron 6j lives in the same TL algebra, with d = −(A^2 + A^−2). So braid relation, star–triangle and one Kron step are the same relation on that locus. Next: state it for the QTet face, and check whether the photon colour-2 channel lies on that locus.

## Review of an external analysis (owner-forwarded, 19:55Z), checked 20:00Z
- **(a) The 9-channel matrix is CONFIRMED numerically.** The unitary recoupling matrix for four colour-2 legs, channels {0,2,4}, with d = q + 1/q and Δ2 = d²−1, Δ4 = d⁴−3d²+1:
  - U00 = 1/Δ2, U02 = 1/√Δ2, U04 = √Δ4/Δ2;
  - U22 = (d²−3)/(d²−2), U24 = −√Δ4/(√Δ2 (d²−2)), U44 = 1/(Δ2 (d²−2)).
  
  It matches the exact quantum Racah 6j at q = 3/2 and q = 5/4, and U·Uᵀ = I there (/tmp script; port to computations/probes). At d² = 3 the channel U22 vanishes. Next: Lean orthogonality over ℚ(d), with s2² = Δ2 and s4² = Δ4 as hypotheses, so no Real.sqrt is needed.
- **Coupled 1→3 + 1→4 leakage: CORRECT, and standard.** The Schur complement onto the old vertices puts a positive entry between any two old vertices joined through eliminated vertices. When both cells and the shared face are refined, the interior new vertices form one connected set that touches both apexes, so a 4L–4R coupling appears that the original lacks. That refinement is not Kron-exact. Use 1→4 on cells only, or 1→3 on surface faces only.
- **"2–3 move cured by reweighting": WRONG as stated.** Both complexes have the same 5 vertices and no interior vertex. Their response matrices are their Laplacians, and these are equal only if the new axial conductance is 0. Matching the single apex resistance (g0 + 3/2·g' = 3/2) is a tuning of one number, not an invariance. The 2–3 move is not a Kron move.
- **(e) "ILP ⇔ QTet positivity is literal": OVERSTATED.** It is true that the two-row Hecke irreps are the ones that survive in TL, with trunk colour n−2k, so both sides live in the same TL sectors. It is also true that Δc > 0 for real q > 1. But the ILP asks for the signs of characters of specific words, and positive quantum dimensions do not imply those. Plausible route, unproved.
- **(b) twist.** θ_c − θ_c⁻¹ = 0 for generic A only when c = 0: correct. Their θ2 = q², θ4 = q⁶ uses q = A⁴. With θ_c = (−1)^c A^{c(c+2)} the values are A⁸ and A²⁴, so fix one convention before use. The link to writhe in the γγ reduction is [S].

## Progress 20:05Z
- (a) proved, PR #10439: QOU/BraidsAndKnots/PhotonSixJ.lean. `F_sq` shows the rational conjugate F = D^(1/2) U D^(-1/2) satisfies F*F = 1 over any field with d^2-1 and d^2-2 nonzero. `F_twentytwo_zero`: the self-exchange entry is zero iff d^2 = 3. Probe: computations/probes/photon_6j/photon_channels_6j.py. Deep link until per-bean IRIs exist: https://github.com/litlfred/qou/blob/cat/cat-harness/beans/beans/defs/qou-g2ph--two-photon-chiral-qtet-model.md

## Review of second external analysis (q-sphere triangulations, owner-forwarded 20:01Z)
- **Correct.**
  - GC(a,b) counts: T = a²+ab+b², V = 10T+2, E = 30T, F = 20T. Chiral iff a ≠ b with b > 0.
  - 7 = (2+ω)(3−ω) with ω = e^{iπ/3}, and the two factors are coprime conjugates.
  - **Case A** is right once scaled: fine vertices are (1/z)ℤ[ω] for GC(z) and (1/z̄)ℤ[ω] for GC(z̄). Their intersection is (1/zz̄)(zℤ[ω] ∩ z̄ℤ[ω]) = ℤ[ω], so concentric chiral and mirror spheres share only the 12 icosahedral vertices, with no fine vertex, edge or facet. [L, elementary]
- **Case B is correct and is the key point.** Suppose two balls meet on a flat face whose fine pattern is chiral in the plane, that is, has no line-reflection symmetry. An isometry that swaps the two sides of the plane restricts to the plane either preserving its orientation (then the 3D map has det −1, so the second ball is the MIRROR) or reversing it (a 3D rotation, which mirrors the planar pattern, so the faces mismatch). Exact facet contact between chiral GC balls therefore forces chiral against anti-chiral, a geometric version of the orientation rule in #10435. For achiral patterns (1→3, 1→4 towers) both cases are allowed. To prove: a 2D lemma on the GC(2,1) face patch.
- **Wrong.**
  - "GC(2,1) is the snub dodecahedron triangulation" is false. The snub dodecahedron has 60 vertices, 150 edges, 92 faces; the T = 7 geodesic sphere has 72 vertices, 210 edges, 140 triangles (its dual is the Goldberg GP(2,1)).
  - The "1→4" of #10438 is the CELL centroid split, not the face-midpoint split (Loop subdivision). The midpoint split joins new midpoints to each other, and it is not known to be Kron-exact; check before use.
  - The twist θ2 = q² again uses a variable equal to q² in the QOU convention; see the Conventions section of the options doc.
- **Overstated [S].**
  - "The 3-sheeted Bring cover IS a 3-strand braid state": its monodromy is an S3-valued permutation representation of the 12-punctured sphere. A lift to B3, and hence to the photon, is not canonical.
  - The links between the number 7 and Bring's spectrum are numerology.

## Progress 20:12Z (owner: A and B)
All in QOU/BraidsAndKnots/QSphereChiralPatch.lean, which builds.
- **A. Proved.** The GC(2,1) coarse pattern z Z[w], with z = 2 + w, is invariant under 60-degree rotation (`rotation_invariant`). Reflection maps it to the mirror pattern zbar Z[w] (`conj_maps_to_mirror`) and never to itself (`not_self_mirror`), so the patch is chiral and matches facet for facet only its mirror. Concentric GC(2,1) and GC(1,2) share only the coarse lattice (`concentric_only_coarse`). Also `seven_split`: 7 = (2+w)(3-w).
- **B. Answered: midpoint 1->4 is NOT Kron-exact.** For two unit triangles sharing an edge, eliminating the 5 midpoints gives the coupling -2/21 between the two non-adjacent apices (`midpoint_leak`, an exact rational certificate for unit weights). For general positive weights the same holds by M-matrix positivity of the inverse [L, cited]. Use 1->3 face centres or 1->4 cell centroids, whose new vertices are pairwise non-adjacent.
- **Photon matrix without division.** `M_sq`: M^2 = ((d^2-1)(d^2-2))^2 times I, and `M_selfadjoint`: M D = D M^T. Both hold over any CommRing.

## Progress 20:18Z
- #10442 (A, B, CommRing matrix) merged.
- **(b) proved**, QOU/BraidsAndKnots/ChiralTwistTransfer.lean. In the Hecke convention, T(q) = F diag(1, q^4, q^12) F has vacuum entry T00(q) = (1/D2)(1/D2 + q^4 + q^12 D4/D2). `vacuum_odd_pos` shows T00(q) - T00(1/q) > 0 for real q > 1: the transfer is not mirror-symmetric, and handedness passes through the twist.
- **Scalene chirality proved**, `scalene_not_self_mirror`: three distinct edge conductances in cyclic order are not a rotation of their reverse. With `glue_cancels_iff`, balls whose faces all show the same cyclic labelling from outside can share a face only with their mirror. This gives Case B on an achiral mesh that the Kron tower can refine, which removes the need for GC(2,1).
- **Forwarded analysis 20:06Z.**
  - Its claim that eliminating the 60 hexavalent vertices of GC(2,1) onto the 12 leaks is correct: they form one connected set touching all 12.
  - Its correction that the capped snub dodecahedron (72 vertices, 140 triangles) is combinatorially GC(2,1) is plausible but unchecked.
  - Its scalene plus cell-centroid design is sound: the cell 1->4 step leaves boundary faces untouched.

## Progress 20:40Z: (c), the parity trap, the disphenoid, chiral rank 2
- **(c) proved** in QOU/BraidsAndKnots/PachnerInvariantCounts.lean (PR #10444). Take a linear count aV + bE + cF + dT. It is invariant under both the 2–3 move (0,1,2,1) and the 1–4 move (1,4,6,3) iff it equals (−s, s, t, −s−2t) (`invariant_iff`). So the invariant counts are spanned by the Euler characteristic and the boundary face count (`boundary_count`: 2(F − 2T) = F_bd). No count of interior tetrahedra is invariant (`tet_count_not_invariant`). **Consequence:** the photon interaction count must be the number of shared boundary facets, and the interior refinement is gauge.
- **Parity trap (forwarded 20:13Z): correct, and it corrects my 20:18Z claim.** Suppose every face reads (l, l+1, l+2) anticlockwise. Then the spokes at a vertex step by 2 in ZMod 3, so 3 divides the degree (`vertex_parity`, PR #10445). The icosahedron (degree 5) and the Bring lift (degrees 5 and 10) admit **no** such labelling. `scalene_not_self_mirror` is still true, but on those spheres its "all faces same cyclic word" premise is empty. The "Case B on an achiral mesh" design from 20:18Z fails on the icosahedral tower.
- **Disphenoid works** (PR #10445). Label each K4 edge by its perfect matching, so opposite edges are equal. Then all 4 outward faces read (0,1,2) and the mirror reads (0,2,1) on all 4 (`disphenoid_all_faces_same`, by decide). Every vertex has degree 3, as the parity rule requires. **Chiral seed:** a single disphenoidal q-tetrahedron with three distinct opposite-edge colours.
- **Chiral rank 2 proved** (`chiral_odd_rank_two`): F diag(0, θ2−θ2⁻¹, θ4−θ4⁻¹) F has rank 2. The vacuum channel carries no chiral-odd part of its own.
- **Photon crossing eigenvalues (forwarded):** λ_c = (−1)^{2−c/2} q^{c(c+2)/4 − 4}, which gives +q⁻⁴, −q⁻², +q² for c = 0, 2, 4. I checked these against the QOU twist θ_c = q^{c(c+2)/2}, and they are consistent. The c = 2 channel is odd and λ² > 0. [L, standard; not yet in Lean]
- **Still open:** (d) the transfer on the coned Bring tower with cell-centroid steps; (e) ILP versus face positivity, testing counterexamples first; capped snub = GC(2,1) (needs a computation).

## Progress 20:35Z: item (d), Architecture 1 (owner picked A)
The owner's design: the ball grows by one prism shell per tick (R_k = q^k R_0), and every existing tetrahedron gets a 1->4 cell-centroid split.
- **General lemmas, PR #10449** (QOU/BraidsAndKnots/ConedBallTransfer.lean):
  - `staircase_wall_diagonal`: a prism splits into 3 tetrahedra, and each wall x<y gets the diagonal x–y'.
  - `symmetric_glue`: glue two balls on a face by any identification. The face sits at potential 1/2 and R = 2/S00, so the Kirchhoff transfer cannot see handedness. Chirality enters only through the twist.
  - `coned_icosahedron_reduction`: S00 = 217/30, so R = 60/217.
  - `red_refinement_leak`: in 3D, 1->8 refinement couples the two apexes by −289/1386. The shape-regular tower is therefore not Kron-exact, and the Kron-exact tower is not shape-regular.
- **On Bring, PR #10450** (QOU/BringsSurface/BringOnionShell.lean):
  - `bring_prism_walls`: all 60 prisms agree on their walls.
  - `bring_cells`: 60(2·4^k − 1) cells.
  - `centroid_energy` and `private_minimisers`: private centroids decouple, so the tower reduces to level 0 cell by cell.
  - `bring_grounded`: integer Kirchhoff certificate. The type-matched glued pair has R = 5518385468/34586359859 ≈ 0.15955. Every triangle has vertex types (10,10,5).
- **Scalene rescued with more values (owner's counterexample, 20:23Z): confirmed.**
  - #10445 only rules out 3 values. With conductances {1,q,q²,q³}, every face of the Bring lift reads min->mid->max anticlockwise (`bring_scalene`).
  - The icosahedron needs {1..5} (`ico_scalene`). SAT finds 4 values insufficient there; this is not in Lean.
  - So mirror forcing holds on both towers again. This supersedes my 20:40Z note that "the design fails on the icosahedral tower".
- **Unit-weight drift, computed.** Without the w/4 compensation the transfer drifts: R = 0.276, 0.140, 0.060, 0.024 at levels 0–3.
- **Compensation budget (owner 20:24Z).** An edge in d_e cells loses d_e·w/4 per step. With d_max = 5 on the icosahedron and 10 on Bring, a schedule w_j = α r^j with α < 4(1−r) g_min/(d_max r) keeps every edge positive. [L, elementary; not in Lean]
- **{5/2,5,4} [C, owner cites Coxeter 1954 ICM].** The vertex figure {5,4} is hyperbolic, so the density is infinite. Volume growth stays on the simplicial tower.
- **Next:**
  - (e): the c = 2 crossing eigenvalue −q⁻² < 0 is the first counterexample to check against the bond-rule ILP; note the ILP is about chain-word characters.
  - G: capped snub = GC(2,1).

## Progress 20:30Z: #10449 and #10450 merged; first pass on (e)
- **Merged by rebase:** #10449 (04b9b0d) and #10450 (61eed81).
- **(e) first pass: ILP versus face positivity.** The two conditions concern different objects.
  - **QTet face admissibility** is local and carries no sign: triangle inequalities, even perimeter, and Δ_c > 0 for q > 1.
  - **The #10301 bond-rule ILP** is global: it asks for non-negative two-row Hecke characters of whole chain words. Its feasibility facts come from a probe evaluated at a fixed q pin; they enter only as named hypotheses and must stay out of proofs.
  - **One direction is shown:** a single photon crossing on c = 2 has eigenvalue −q⁻² < 0 on an admissible face. So face admissibility does not imply a non-negative word character. The same already happens on H_2, where the sign block gives σ ↦ −q⁻¹. Odd powers are negative and even powers positive. [L, elementary]
  - **Converse untested:** whether every ILP-feasible chain word gives admissible QTet faces needs the word-to-triangulation map. Nobody has defined that map yet; it is the real open step.
  - **[S] claim:** "ILP coincides with face positivity on even-clasp words" is unproved and is not implied by the eigenvalue signs. A trace mixes channels.

## Progress 20:50Z: knot convolution across m shared facets (owner's analysis, 20:41Z)
- **The transfer curve, computed exactly.** Two identical coned balls are glued by the identity on a patch P, so R = 2·R(apex → P grounded). Probe: computations/probes/icosahedral_volume/curve.py (local, not yet pushed).
  - Coned icosahedron: m=1 → 60/217 (0.2765); m=2 strip → 100/413 (0.2421); m=3 strip → 8620/39389 (0.2188); m=5 vertex star → 19/92 (0.2065); m=20 → 1/6. The owner's guess of about 0.22 for m=2 is off; the exact value is 0.242.
  - Coned Bring lift: m=1 → 0.1596; m=2 → 0.1357; star of a degree-5 vertex (m=5) → 0.1133; star of a degree-10 vertex (m=10) → 0.0989; m=60 → 1/12.
- **Correction: R depends on the shared VERTEX set, not on m.** By the swap symmetry the patch sits at potential 1/2, so edges inside the patch carry no current. For a disk patch with i interior vertices, V(P) = m + 2 − i. A 5-strip (7 vertices) and a 5-star (6 vertices) both have m = 5 but give different R. Monotonicity (Rayleigh) holds in the vertex set. [C, standard; not in Lean]
- **So two counts are in play.** #10444 shows the Pachner-invariant combinatorial count is m (shared facets). The Kirchhoff transfer instead depends on which vertices are shared. The two agree only within one patch shape family.
- **cross_betti (true, elementary).** Join two connected dual graphs by m bridge edges and b1 rises by m − 1. [L-ready]
- **Causal-cone count m·4^k per side (true by definition).** These are the descendants of the m cone cells. Exactly one cell touches each shared facet at every level, because centroid splits keep faces. By #10444 the descendant count is gauge.
- **[S], not checked:**
  - "m=1 allows only a connected sum; m=2 makes prime knots" needs a defined medial-knot convolution operator, and none exists yet.
  - The Sp_8 claim at m = 5 is unchecked.
- **Furey and Gresnigt.** That 6j symbols are the associator of a fusion category is standard [C]. Gresnigt (Phys. Lett. B 783, 2018) maps framed 3-braids to Furey's ideals [C, citation to verify]. "Z[ω]/(2+ω) ≅ F_7 relates to the Fano plane" is numerology [S]: both facts are true, but no map has been given.

## STATUS 20:55Z: overall state of the model (read this first)

### Solved, in Lean on main or in PR
- **Geometry of one q-ball (Architecture 1).**
  - The ball grows by prism shells, which fit with no new vertices (#10449, #10450).
  - Interior cells take 1->4 centroid splits, which are Kron-exact (#10438) and decouple cell by cell (#10450).
  - Cell count is 60(2·4^k − 1) on Bring (#10450).
  - The face-midpoint splits leak in 2D (−2/21, #10442) and in 3D (−289/1386, #10449), so they are excluded.
  - Exactness needs the w/4 compensation. A geometric schedule keeps every edge positive (`budget`, #10453).
- **Chirality of the ball.**
  - Faces have no orientation until glued, and glued faces cancel only mirror against chiral (#10435).
  - Three labels force 3 | deg(v) (#10445).
  - Four values {1,q,q²,q³} give all 60 Bring faces min->mid->max, and five do it on the icosahedron (#10450). So mirror forcing holds on both towers.
  - The disphenoid (1,q,q²) is a chiral seed cell (#10445). Its metric window is q < √φ (#10453).
- **Interaction count.** Only χ and the number of shared facets survive the Pachner moves (#10444). Interior refinement is gauge.
- **Scalar (Kirchhoff) transfer.**
  - Exact values: 60/217, 100/413, 19/92 and 1/6 on the icosahedron (#10449, #10453); 0.15955 for a type-matched Bring pair (#10450).
  - It depends on the shared vertex set, not on m (`disk_patch_vertices`), and falls as that set grows (`cond_mono`, #10453).
  - It is blind to handedness (`symmetric_glue`).
- **Chiral transfer.**
  - It lives only in the twist: T00(q) − T00(1/q) > 0 (#10443).
  - The chiral-odd part has rank 2, on c = 2 and 4 only (#10445).
  - The 6j matrix F is an involution (#10439, #10442).
  - The crossing eigenvalues are +q⁻⁴, −q⁻², +q²; their squares are θ_c/θ₂², and λ₂ alternates in sign (#10453).
- **Loops.** Gluing across m facets adds m − 1 cycles to the dual graph (#10453).
- **Capped snub = GC(2,1).** Its 72 vertices (12 of degree 5, 60 of degree 6), 140 triangles and chiral icosahedral symmetry give T = 7. The T = 7 options are only (2,1) and its mirror (1,2), by Coxeter's classification of icosahedral 5/6 triangulations (1971). [C, by citation; no computation]

### Open
1. **Knot operations: the main gap.** No operator yet takes a knot or braid state on ball L and one on ball R to a state on the glued complex. Undefined so far:
   - a "medial knot" on the boundary triangulation;
   - the facet convolution operator C_P;
   - the map from bond-rule chain words to triangulations.

   So claims of the form "1 facet gives a connected sum, 2 facets give prime knots" are [S] and untested.
2. **(e), ILP vs face positivity.** Shown: an admissible face does not force a non-negative word character. Open: the converse, which needs the map in item 1.
3. **Positivity of the full transfer.** T00 is positive and chiral-odd. Unknown whether the full 3×3 twisted transfer is positive or sign-indefinite on the Bring tower.
4. **Continuum limit.** The Kron-exact tower is not shape-regular (needle cells), and the shape-regular one leaks. It is unknown whether any refinement is both exact and convergent to a q-sphere, so the "approximates a q-sphere" claim is unproved.
5. **Rayleigh in the electrical sense.** `cond_mono` is stated for the Dirichlet infimum; the Dirichlet principle (infimum = 1/R) is cited, not proved.
6. **Sp_8 at m = 5, and the Furey/Gresnigt links:** [S]/[C]; to check.

### Next steps (recommended order)
- **K:** define the medial-knot state on a triangulated sphere: the darts σ0, σ1 of #10425, with edge states. Then define facet gluing as dart splicing. Prove by decide what 1 and 2 shared facets do to two unknots.
- **T:** compute the full twisted transfer on the coned icosahedron, with per-edge channels, and test its sign.
- **C:** search for a refinement that is Kron-exact and has bounded aspect ratio, or prove that none exists.

## Progress 21:10Z: K, T, C, E and the lazy model (PR #10455)
Lean file: QOU/BringsSurface/GluedSphereKnotsTransfer.lean.
- **T, solved.**
  - F T F = Θ, so the eigenvalues are 1, q⁴, q¹².
  - The D-form is a sum Σ θ_i Δ_i y_i², so T is positive definite in the D metric.
  - The entries have mixed signs; for example T_{2,4} < 0, numerically at q = 1.1, 1.5, 2. This agrees with the owner's analysis.
- **E.**
  - With QOU Hecke framing, `chain_trace` gives tr(σ₁σ₂σ₃) = q³ − q on weight one. By Schur–Weyl (cited) χ_[3,1] = −q < 0.
  - The probe confirms the photon exchange σ₂σ₁σ₃σ₂ on P₂⊗P₂ has eigenvalues q⁻², −1, q⁴, matching the owner's corrected framing.
  - **Correction to my 20:40Z note:** the values +q⁻⁴, −q⁻², +q² are in the zero-writhe Kauffman normalisation. QOU's Hecke σ carries an extra q^{1/2} per crossing, which gives q⁻², −1, q⁴.
  - So face admissibility does not imply character positivity. The converse is still open.
- **K.**
  - Model: the alternating medial diagram, where every edge is a crossing.
  - The tetrahedron's link is the Borromean rings (3 components). Two tetrahedra glued on one face give a 1-component, 9-crossing knot (`bipyramid_knot`).
  - By Menasco, every sphere triangulation's medial link is prime and non-split [C].
  - Glued icosahedra: components 7 (m=1), 6 (m=2), 3 (m=3), 3 (5-star). Determinants are the spanning-tree counts (probe medial.py).
  - The bipyramid knot has det 75; the knot-table name is to verify.
  - In the owner's model, with crossings only on interior patch edges, m = 1 keeps unknots unknotted. The two models answer different questions; choosing one is the owner's call.
- **C.**
  - Proved: in a Kron-exact step every fine tet has at most 1 new vertex (`clique_one_new`), and fine cells ≤ 2 × old triangles (`fine_cells_le`).
  - Splitting an edge whose ring is not a clique leaks (fill-in). A full no-go is NOT proved, because refinements that remove degree-3 edges are not excluded.
  - The owner's dichotomy (exact but needle cells, versus shape-regular and only exact in the limit) is plausible [C].
- **Bring selection rule, solved.** The mismatched resistance is exactly 68327565206/416338375877 ≈ 0.16412 (integer certificate). It is larger than the matched 0.15955 (`matched_lt_mismatched`).
- **Lazy (interaction-triggered) triangulation, owner 21:04Z.**
  - One branch refined k times has 1 + 3k cells (`lazy_cells`).
  - The 1->3 boundary split coned to the apex has new vertex neighbours {A,u,v,w}, a K4 clique, so `stellar_tet_exact` applies. This holds before gluing only: a split of a glued face sees both apexes, which are not adjacent, so it leaks.
  - The terminal-facet resistance on the coned icosahedron, uncompensated, at d = 0..5: 0.2765, 0.2742, 0.2846, 0.3221, 0.3290, 0.3352 (probe narrow.py). It rises as the contact shrinks.
- **Still open:** choice of knot model; the converse in (e); a full refinement no-go; positivity of word characters on Hermitian squares; the Gresnigt citation; a variational selection model with a perimeter cost, which is [S] until the cost is defined.

## Progress 21:40Z: frames, hourglass, both knot models (PR #10456)
Lean: QOU/BringsSurface/IcosahedronFrames.lean, QOU/BringsSurface/GluedKnotModels.lean.
- **Solved.**
  - Icosahedron frames: the 30 edges split into 5 frames, each a perfect matching, closed under the antipode and A5-equivariant (`frames_perfect_matchings`, `frames_antipodal`, `frames_equivariant`).
  - Hourglass: the owner's predicted monotone climb fails on the icosahedron at d = 1 (`ico_narrow_one`: 18377/67019 < 60/217). On Bring it rises at every step computed (d = 0..3: 0.15955, 0.18174, 0.24179, 0.29304; probe narrow_bring.py).
  - Model A: glued icosahedra give 7 (m=1) and 6 (m=2) components (`ico_glued_m1/m2`). The glued-tetrahedra knot has det 75 (`bipyramid_det`).
  - Model B with the hinge-twist convention (Gemini, 21:22Z). Twist weight w on the one m=2 hinge closes to the (2,w) torus link: w=1 unknot, w=2 Hopf link, w=3 trefoil (`unknot_det`, `hopf_det`, `trefoil_det`). With 0/1 crossings per interior edge the trefoil needs m ≥ 4 in a strip (`strip_interior_edges`). Two twist regions [2,2] give the figure-eight, det 5.
- **Open.**
  - Formal trefoil as a *knot* (not just det 3): needs a Lean link-diagram model; the identification is cited.
  - E converse: claim [C] (Gemini) that for real q > 1, H_n(q) is split semisimple with positive Gram forms, so χ_λ(w w*) ≥ 0. Unproved here.
  - ED (exceptional divisor = terminal Planck facet at the hourglass waist): an analogy [S]. Checkable: θ exponents c(c+2)/2 = 0, 4, 12. Undefined: Reeb phase velocity along ED, and the m ≥ 2 divisor chain.
  - Full refinement no-go; Gresnigt citation.
- **Next.** (a) m ≥ 2 divisor chain: Kron transfer of two adjacent terminal facets refined together. (b) E converse for Hermitian squares on weight one (s1, s2, s3 are symmetric). (c) wrap up G.

## Progress 21:53Z: gap 1, Hermitian squares (PR #10459, merged); audit of the owner's forwarded review
Lean: QOU/BringsSurface/HermitianSquarePositivity.lean.
- **Solved (positive direction of E).** Star = reverse the word, keep σᵢ (σᵢ† = σᵢ, real q).
  - `weight_one_positive`: tr(ρ(w)ρ(w†)) > 0 for every word on the 4-strand weight-one space; `elt_nonneg` ≥ 0 for real combinations.
  - Photon block: tr(W W†) ≥ 0 with W† = D Wᵀ D⁻¹; D > 0 for d ≥ 2; F is D-self-adjoint (`F_dagger`).
  - Mirror trap recorded: x = 1 + σ₁ against 1 + σ₁⁻¹ on the singlet gives (1 − q⁻¹)(1 − q) < 0 (−1/2 at q = 2).
- **Still open in E.** Per-irreducible positivity (needs orthogonal seminormal form; seminormalRep is on main, so a bridge may be short). The converse of E (needs the ILP → face map).
- **Hourglass dip, rechecked (probe narrow_compensated.py).** The merged dip `ico_narrow_one` is the uncompensated convention. With stellar_tet_exact compensation at w = 1 the resistance rises at every step (0.2765, 0.3019, 0.3419, 0.4115). Step 1 dips only for w > 2.323 (bisection), not w > 2 as the forwarded heuristic said. w = 2 dips at step 2. "Nucleation is favourable" is [S].
- **Gap 2 (no-go), audit.** The forwarded proof sketch is not right as stated: a single tetrahedron's vertices form K4, so there are no non-adjacent pairs and `stellar_tet_exact` is exact. The no-go must be level to level: if the eliminated new vertices form a connected set touching two coarse vertices that are not adjacent, the Schur complement adds positive conductance between them (fill-in). That lemma is provable; shape regularity forcing edge splits is the other half.
- **Gap 3, audit.** A 1-component diagram with ≤ 4 crossings and det 3 (or 5) is the trefoil (figure-eight), given the cited Rolfsen table. Needs the component count (medialOrbits can do it) and the crossing bound.
- **Gap 6, citations to verify [C].** Gresnigt, Phys. Lett. B 783 (2018) 212, arXiv:1803.02202; Furey, Phys. Lett. B 785 (2018) 84 and arXiv:1611.09182; Lam–Pylyavskyy, "Electrical networks and Lie theory", Algebra & Number Theory 9 (2015), arXiv:1103.3475 (the Sp claim to check against the paper).
- **Next.** (a) per-irreducible E via seminormal form; (b) gap 2 fill-in lemma; (c) gap 3 knot names; (d) divisor chain; (e) G.

## Notes 22:00Z: knot complement, sphere vs Bring, amphichiral waist (owner questions)
- **Knot complement: not present.** The glued space is a 3-ball (or S³); the knot is a diagram on the patch, not drilled. The 4 tets around an interior hinge form an octahedron (edge star), the same shape as Thurston's crossing octahedron, but with the roles swapped (our axis is the hinge, A and B are on its equator) and with no ideal vertices. "Volume = complement volume" is [S]; next check: match the edge stars to Thurston's octahedra for 3₁ and 4₁.
- **Sphere vs Bring.** On main: `deg3_icosahedral_cover_genus_four` (3-sheeted cover over the icosahedral sphere, (24, 90, 60), genus 4). Degree 3 itself is open (G2 degree selection). "Three sheets because the photon has three strands" is [S].
- **Amphichiral waist.** T₊ ∪_Δ T₋ is mirror-symmetric by construction; the natural decomposition is the 2-tet bipyramid. "Planck-radius sphere" is undefined in the model. The two sides meet only in the patch and the outer shells only on ∂P, by definition of gluing (Lean lemma optional). In Model B knot type changes only on hinges, so it needs m ≥ 2.
- **Corrections to the forwarded text.** The Hopf link is amphichiral (not chiral). The figure-eight came from [2,2], not w = 4. The channel reading "c = 0 pass, c = 2, 4 splice" is [S].

## Progress 22:08Z: patch locality, octahedra check, E per irreducible (PR #10460, merged)
- **(b) solved.** `simplex_in_both_sides`: the two sides meet only in the patch. `supported_comm`: off-patch moves commute with any patch operator.
- **(a) hinge octahedra vs Thurston's crossing octahedra, checked by hand.** Same octahedron with matching vertex roles: our A–B axis ↔ crossing arc, hinge ends {u, v} ↔ the two shaded regions, opposite corners {w₁, w₂} ↔ the two unshaded regions. Three differences: (1) our 4 tets share the hinge u–v, Thurston's share the crossing arc, so the two splittings differ by a 4–4 flip; (2) our hinge stars overlap (a triangle with two interior edges is in two stars), while Thurston's octahedra are disjoint, so the counts differ: 2m tets for us against 4c for Thurston (trefoil 8 vs 12 in a 4-strip, figure-eight 6 vs 16 in a 3-strip); (3) nothing is ideal or drilled. So we have the octahedra's shape, not the complement. The 2.0299 volume stays [S].
- **E per irreducible.** `seminormal_word_pos`: χ_λ(w w†) > 0 in every seminormal block on main, given a positive symmetrizer G (no square roots). `pair_factor_pos`: the one ratio G must carry is positive for q > 1. Global existence of G (Hoefsmit–Ram norm) is cited, and probe seminormal_symmetrizer.py confirms it for every shape n ≤ 7 at q = 3/2, 2, 5. Open: Lean proof of global G. Converse: a positive character alone does not give a sum of squares (diag(5, 5, −1) on [3,1]).
- **Gap 6, Lam–Pylyavskyy checked against the paper.** Theorem 3.1: el_{2n} ≅ sp_{2n}, with 2n generators acting on n + 1 boundary vertices. So 5 boundary vertices (5-star patch) give sp_8.

## Progress 22:20Z: ILP pedigree (#10461) and fill-in no-go (#10462), both merged
- **#10461 TraceRelaxation.lean.** Paired sums and twisted pairs have trace ≥ 0; PSD ⇒ trace ≥ 0; `trace_not_psd` diag(5,5,−1); `central_iff`. So the character ILP is necessary for paired states and an outer relaxation of block PSD, exact on central blocks. Bridges [S]: bound state = paired state; occupation numbers = facet/hinge counts; linear cost (energy additivity) not derived.
- **#10462 FillInNoGo.lean.** `elim_mono`, `elim_pos`, `path_fillin`: a path of eliminated new vertices between the two apexes of two face-sharing tets gives positive apex–apex fill-in, so no Kron-exact refinement has one. Open: the geometric half (shape regularity forces such a path).
- **Write-up:** https://claude.ai/artifact/U9Q3Ytw32F6SLJQYkCY3WU (proved vs [S]). Paper exposition needs owner OK per block (detangle plan first).
- **Next:** divisor chain probe (m = 2 at the waist); G wrap-up (capped snub = GC(2,1)); Lean global symmetrizer G.

## Progress 22:25Z: G closed (#10465), divisor chain probe (#10463), write-up fixes
- **G closed (probe).** The capped snub dodecahedron is GC(2,1) (or GC(1,2) for the other hand): Coxeter's (2,1) walk lands on a degree-5 vertex from all 12 in every direction (capped_snub.py). Not Lean.
- **Divisor chain (probe divisor_chain.py).** Hinge-anchored compensated narrowing saturates: m=1 0.2765, 0.3019, 0.3053, 0.3061; m=2 0.2421, 0.2803, 0.2862, then a negative weight at d=3 (shared radial edges compensated by both facets). So an m=2 chain can be refined Kron-exactly with w=1 only to depth 2.
- **Write-up fixes (owner 22:17Z).** E_int = m − 1 + i for χ = 1 (in general m − χ + i). Linear cost attributed to trace linearity, not to additive resistance (patches between the same apexes share bulk).
- **Open.** Lean global symmetrizer; geometric half of the no-go; paper bridge subsection (owner to choose structure).

## Progress 22:32Z: Gram cone vs block cone (#10467, #10468 merged), bridge remark drafted, switch criterion
- **H₂ counterexample in Lean (#10467 GramConeMismatch.lean).** `paired_blocks_nonneg`: a paired state is ≥ 0 on every block. `gram_row_negative`: x = q − σ (paired) has a negative Gram row tr_M(b_i x) < 0. So the paper's Gram cone (prop:operator-selection-lp) and the block-wise cone differ.
- **Hankel form, careful.** The block cone equals PSD of H_x(v,w) = tr_M(v† x w) only when every Markov weight w_λ > 0. At q₀ under convention D, w_[1,1,1] = 0, so the Hankel/Gram form is blind to the sign block of H₃. The probe runs both variants (all 3 blocks; [3] and [2,1] only).
- **Impact on the universal ILP (#10468 gram_vs_block_cone.py).** Selections change at every level: confinement σ₀⁻¹ → σ₁⁻¹σ₀⁻¹σ₁⁻¹ (all blocks) or σ₁⁻¹σ₁⁻¹ ([3],[2,1]); gluon σ₀⁻¹ → σ₀⁻² or σ₀⁻¹σ₁⁻¹; electron σ₁⁻¹ → σ₁⁻² or σ₀⁻¹; H–H bond σ₀⁻¹ → σ₀⁻² or σ₀. Words ≤ 4 from the quark state: 16 agree, Gram-only 324 (188), block-only 0. The block cone is strictly smaller here.
- **Paper bridge (owner cards 22:2xZ).** `rem:waist-pairing-bridge` placed before operator-selection-lp; derives the block-wise cone and says beside it that it is not the Gram cone. Drafted, validated, uncommitted (branch claude/waist-pairing-bridge-2026-11-29). No existing block changed.
- **Owner criterion for switching (22:2xZ, verbatim).** "If it keeps the low hadrons stable and or improve the calculations then we switch. If not then we investigate why."
- **Next.** (1) Which scorecard numbers depend on the cone; redo those under the block cone and diff. (2) Low hadrons (p, n, π, light mesons) and Z = 1–20 under both cones. (3) Add options and impacts to the bridge remark; owner-rulings rows; PR. (4) Publish run: gates raw-float64, authors-note-coverage, lp-dual-backend failed (post-merge QA, not blocking); deploy status being checked.

## Progress 22:40Z: switch test on low hadrons. Result: the block cone destabilises p and n
- **Scorecard dependence.** Of the 20 scorecard witnesses, only gg-hadron-datum-table uses the operator-selection LP, and only as a stability certificate on its rows. No scorecard mass number is a function of the cone. So "redo the scorecard" reduces to the stability column of that table.
- **That table already carries all three cones** (Gram LP, all-Specht, 2-row quotient) at q_p. Low-hadron verdicts (min margin; χ_[3], χ_[2,1], χ_[1,1,1]):
  - pion σ₀² : Gram ✓ 0.52; 2-row ✓ 1.02; all-block ✓.
  - nucleon bare (σ₀σ₁⁻¹)³ : all three ✓.
  - **proton uud** : Gram ✓ 0.538; 2-row ✗ (χ_[2,1] = −2.81); all-block ✗ (χ_[1,1,1] = −7.39).
  - **neutron udd** : Gram ✓ 0.386; 2-row ✗ (χ_[2,1] = −3.72); all-block ✗ (χ_[1,1,1] = −9.11).
  - vertices σ₀σ₁⁻¹ and its square: Gram ✓, block ✗ (χ_[2,1] < 0).
  - four-photon (1 − q⁻¹hV)⁴: Gram ✗ (−0.41), block ✓.
- **Owner criterion applied.** The switch does not keep the low hadrons stable (p and n fail even the 2-row cone), so: do not switch; investigate why.
- **Why (first reading, [L] facts plus one [S] question).** The block cone is necessary for paired states x x† (#10461). The p and n normal forms are one-sided words, not of that form, so failing the block cone is no contradiction. Their pairings p p†, n n† pass it automatically. Open [S] question: is the bound nucleon the one-sided word (Gram test) or its paired closure (block test)?
- **Corrections to the forwarded 22:31Z text.** (1) The 2-row column was already run in #10468 and still differs from Gram (confinement σ₁⁻², electron σ₀⁻¹, H–H σ₀), so the jump is not only [1,1,1] parity. (2) The closure of Δ₃ = σ₁σ₀σ₁ is the Hopf link, not the trefoil (conjugate to σ₁σ₁σ₀, destabilise). (3) The zero weight on [1,1,1] means tr_M factors through the TL₃ quotient (Jones), which is correct.
- **Plan.** Keep the Gram LP as the primary rule; report the block cone beside it as a diagnostic in rem:waist-pairing-bridge with this table. Next: test p p† and n n† and the hadron table under "paired closure" to answer the [S] question.

## Progress 22:45Z: nucleons, light nuclei and Z = 1–20 under the three cones (#10469 merged)
- **Correction.** χ_[2,1](p) = −0.281 and χ_[2,1](n) = −0.372 (earlier −2.81 / −3.72 was a misread exponent). The verdicts are unchanged.
- **Probe atoms_block_cone.py (q₀ = q_p).**
  - Unpaired. Gram keeps π, p, n, ²H, ³H, ³He and Z ≤ 8 (8 of 20). The 2-row block cone fails p, n, ²H (χ_[2,1] = −1.24) and ³He (−1.21), and Be-9, B-11, N-14, F-19. It keeps 16 of 20, among them every even–even nucleus (He-4, C-12, O-16, Ne-20 … Ca-40). The all-block cone keeps 10 of 20.
  - Paired x†x. All 20 atoms pass both block cones, as the theorem requires. p p† and n n† pass Gram too, but Gram rejects the paired atoms for Z ≥ 8 (7 of 20).
  - So neither cone contains the other on physical states.
- **Paper.** rem:waist-pairing-bridge merged (#10469), with the three-choice comparison and two owner-rulings rows.
- **[S] readings, not in the paper.** The block failures fall on odd-A and odd–odd nuclei and on isolated nucleons; every even–even nucleus passes. Reading that as "the [2,1] defect drives pairing" is a physics interpretation.
- **Next.** Why Gram rejects every atom from Ne-20 up (12 of 20 unstable under the production rule). Lean: global symmetrizer.

## Progress 22:52Z: why the Gram rule calls Z ≥ 9 unstable (option A)
- **Already known in production.** pyhecke `molecular.py` (lines ~150–165) says: "For atoms where the full NF is Frobenius-unstable (A > 3 generally), this falls back to molecular_binding_nf", which uses per-generator vertex volumes. So the instability of heavy atoms under the Gram rule is expected by the code. No scorecard mass uses the verdict.
- **Mechanism (probe, 60 dps, not float error).** The atom NF is a product of A(A−1)/2 pairwise crossings. Its [2,1] component grows fastest: χ_[3]/χ_[2,1] is 0.06 at Ne-20 and 1e-12 at Ca-40. An element dominated by one 2×2 block has Gram rows tr_M(b_i x) ≈ w_[2,1] tr(ρ(b_i) ρ(x)), which test the matrix entries of ρ(x), not its trace. These are of mixed sign (Ca-40: L₋ row −1.0, σ₀ −0.37, σ₁ −0.43 in units of the largest row). The block cone checks only χ_[2,1], which is large and positive, so it passes.
- **Reading.** For A ≥ 9 the Gram test is a test of the [2,1] matrix shape, not of positivity. That is a reason (L-level, from the Wedderburn decomposition) why the two cones diverge more as A grows.
- **Next.** B: Lean global symmetrizer.

## Progress 22:55Z: global symmetrizer proved in Lean (#10470 merged). Item E's positive direction is closed
- **GlobalSymmetrizer.lean** (sorry-free, standard axioms). g(T) = ∏_{i<j} φ(c_j(T) − c_i(T)), φ(d) = 1 + a(d)a(−d) for d < −1, else 1. `gsym_swap`: s_k permutes contents by (k k+1), so only the pair (k, k+1) changes and its difference flips. `gsym_symmetrizes`: diag g · genMat_k = genMat_kᵀ · diag g for all k, all shapes. `gsym_pos`: g > 0 for q > 1. `seminormal_word_pos'`: χ_λ(w w†) > 0 in every seminormal block, unconditionally.
- The Hoefsmit–Ram citation in rem:waist-pairing-bridge is replaced by the construction.
- **Central-idempotent identity (to add to the remark on OK).** tr_M(p_λ x) = w_λ χ_λ(x): the 2-row block cone is the Gram-row test in the basis of central idempotents. L₋ = σ₁σ₀ has χ_[2,1] = −1 (the forwarded claim; check before use), which is why that row fails first for [2,1]-dominated atoms.
- **Still open.** The converse of E (ILP → face map). The geometric half of the fill-in no-go. Known post-merge QA: base-ring-audit counts one [Field K] binder (genMat is over a field).

## Progress 23:00Z: polish merged (#10471); d moved to qou-n93b
- **#10471 BlockConeIdempotents.lean.** `trace_idempotent_mul`: tr(p_λ x) = w_λ χ_λ(x). `idempotent_rows_iff`: the idempotent rows ≥ 0 iff the block cone on the blocks with w_λ > 0. `zero_weight_row`: a weight-0 block is invisible to every trace row. `edge_split_not_exact`: a single split vertex joined to both apexes breaks Kron-exactness. The bridge remark states the two cones as one test in two bases.
- **Central converse.** Already `central_iff` (#10461). The general converse (block PSD ⇒ sum of squares over ℚ(q)) needs Wedderburn surjectivity and is not attempted.
- **Still open here.** The geometric half of the no-go in general (connectivity of new vertices through the shared face).
- **Next.** d (local Hamiltonian vs per-generator volumes) is bean qou-n93b.


## 2026-12-03 — tracker drain (thread "Drain the bean tracker", session https://claude.ai/code/session_0151ZZJypLeTKo9DvKHHZBmx)

Status in-progress -> todo. No update since 2026-11-30 or earlier and no live owner in the 2026-12-03 swarm status (/mnt/project-files/swarm-status/status.md, section 4). Not closed: the bean's own open items still stand. Nothing in the body was changed. Re-claim with `beans update <id> --status in-progress` when working it.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: Bring graph theory (card G1).

## 2026-12-20 — triage (thread "Build a hyperbolic 3-space library in Lean", backlog drain)
Bring / photon-gluing theme (card G1), not hyperbolic-library work. Left open for the Bring lane.
