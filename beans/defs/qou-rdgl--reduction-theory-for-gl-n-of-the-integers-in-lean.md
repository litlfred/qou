---
# qou-rdgl
$schema: bean/1.0.0
title: Reduction theory for GL_N of the integers and of rings of integers, in Lean
status: in-progress
type: task
tags:
    - lean-formalisation
created_at: 2026-12-22T23:07:54Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-pcg5
---

Part 5 of the list on qou-g7f9 (Borel's rank theorem, issue #17599). Interface agreed with the lead thread; the torus coordinates and all constants stay explicit, because Borel's growth conditions on forms need them.

## Slices

- [ ] S1: Hermite and Minkowski. Let K be an Archimedean ordered field, V a K-module with a positive definite symmetric form, L the lattice spanned by finitely many linearly independent vectors. L has a basis with Gram-Schmidt coefficients at most 1/2 and d_i <= (4/3) d_(i+1), d_i the squared Gram-Schmidt lengths. Archimedean is needed: Z^2 with Q(x,y) = (x + a y)^2 + e y^2, a irrational and e infinitesimal, has no shortest nonzero vector.
- [ ] S1b: the group form GL_N(K) = (Siegel set) * GL_N(Z), on KTheory.levelGL.
- [ ] S2: only finitely many g in GL_N(Z) move a Siegel set to meet itself, with an explicit bound on the entries.
- [ ] S3: SL_N(Z)\SL_N(R) has finite volume.
- [ ] S4: the same for GL_N of the ring of integers of a number field (finitely many cusps, indexed by ideal classes).

## Done when

S1 to S4 are proved in Lean with no sorry and no new axioms, and merged. No slice is a finished result on its own.

## 2026-12-22T23:07:54Z — claimed
Session https://claude.ai/code/session_01Qmmkt9J5MeiMNVLvKaDomP, project thread "Prove reduction theory for integral GL_N". Any math PR waits for an owner card.

## 2026-12-23T00:10:00Z — progress
S1, S1b, S2 proved (no sorry, standard axioms) on branch claude/siegel-reduction-2026-12-22, waiting on the owner's card: exists_basis_isSiegel, exists_equiv_isSiegel, exists_det_one_isSiegel (SL_n(Z)), exists_mul_mem_siegelSet, finite_siegelSet_inter, finite_coeff_isSiegel with explicit entry bound. S3 proved on branch claude/siegel-covolume-2026-12-23 (stacked): exists_isFundamentalDomain_SLZ, fundamental domain inside a Siegel set with finite measure for every Haar measure. Not merged, so none of these slices is done.
S4 scope from the lead thread: G^1 inside prod_v GL_N(F_v), Siegel sets relative to the upper triangular group over F, a finite set C in GL_N(F) with G^1 = GL_N(O_F) C S, finiteness per c, finite Haar measure; torus coordinates explicit. Route: reduction for O_F-lattices of rank N in (F ⊗ R)^N, with class group finiteness and Dirichlet's unit theorem.

## 2026-12-23T00:50:00Z — S4 design
Literature: Borel, Introduction aux groupes arithmetiques (1969); Humphreys, Arithmetic Groups (LNM 789); Fieker-Stehle 2010, Short bases of lattices over number fields (pseudo-bases); Weil, Adeles and algebraic groups (adelic reduction for GL_N). Plan, each a separate Lean slice with no sorry:
- S4a unit balancing: for y in (R_{>0})^{places}, a unit u makes every y_w |u|_w^2 comparable to the mean, with an explicit constant; from Mathlib's fundamentalCone (exists_unit_smul_mem, bounded ZSpan fundamental domain).
- S4b Minkowski for O_K-lattices of rank N in (K tensor R)^N: a nonzero vector of height prod_w |v|_w^{e_w} bounded by covolume; from Mathlib's convex body theorem.
- S4c reduction: every O_K-lattice has a pseudo-basis (a_i, b_i), a_i from a fixed finite set of ideal representatives (class group), size-reduced modulo O_K at every place, torus coordinates balanced by S4a and with N(d_i) <= t N(d_{i+1}); induction by a vector of least height and the quotient by its K-line, as in exists_basis_cons.
- S4d group form G^1 = GL_N(O_K) C S, finiteness per pair in C, finite Haar measure of S in G^1, hence finite covolume.
Pushed state: S1-S3 on branches claude/siegel-reduction-2026-12-22 and claude/siegel-covolume-2026-12-23, each waiting on an owner card.

## 2026-12-23T01:40:00Z — S4 revised route (no pseudo-bases, no ideal theory)
Proved on branch claude/project-thread-snidov (commits after 3926064409), each standard axioms, ratchets clean:
- QOU/Transcendental/MathlibExt/UnitBalance.lean `exists_unit_smul_log_le` (units balance log |u x|_w to log N(x)/d within R; via fundamentalCone.isBounded_normLeOne, bornology only, no classical).
- MathlibExt/LatticeCosetFinite.lean `Submodule.exists_finite_cosets` (any comm ring: X with m L <= X L <= L lie in finitely many classes gamma o X', gamma L = L; invariant X^-1 L). Finiteness of cusps.
- QOU/Transcendental/MathlibExt/DirichletApprox.lean `exists_approx` (Dirichlet in K (x) R: gamma != 0, alpha in O with |gamma|_w <= M c, |gamma mu - alpha|_w <= c/M; pigeonhole in integral-basis coordinates).
Remaining plan: frames f : Fin N -> (Fin N -> E), E = mixedSpace K, Gram–Schmidt over the ring E with E-valued Hermitian form <x,y> = sum_i conj(x_i) y_i (denominators are units: all place components > 0). Greedy: x_k in O^N \ W_{k-1} minimising H_k(x) = mixedEmbedding.norm <P_k gx, P_k gx> (minimum exists: balance by units, size-reduce modulo O x_j, then finitely many O^N points of bounded size). Ratio bound H_k(x_k) <= C H_{k+1}(x_{k+1}) from exists_approx applied to the GS coefficient (candidate gamma x_{k+1} - alpha x_k). Bounded denominators of X^-1 O^N from exists_approx applied to coefficients c in K (candidate gamma z - alpha x_k), so D^N O^N <= X O^N; then exists_finite_cosets gives C. Then Siegel property and finite Haar measure in G^1 as in S2/S3.

## 2026-12-23T03:10:00Z — S4 cover proved
Branch claude/project-thread-snidov (head after 3652fa972f; main merged in), no sorry, standard axioms, ratchet diff vs main clean (14), KG check PASS. Owner card asked before opening the PR.
- MathlibExt/StarGramSchmidt.lean: Gram–Schmidt over any star ring (dot, coef, gs, proj; orthogonality; units from independence).
- MathlibExt/MixedStar.lean, MathlibExt/DirichletApprox.lean (moved from Transcendental; base-ring exception).
- MathlibExt/NumberFieldReduction.lean: Balanced, UnitBalance (hypothesis), greedy frame (exists_min, exists_size_reduced, greedy_succ, exists_greedy), exists_ratio, exists_denom, finite_quot, SiegelFrame, exists_siegel_cover (GL_N(E) = S F^-1 GL_N(O_K), given UnitBalance).
- QOU/Transcendental/MathlibExt/NumberFieldSiegelCover.lean exists_siegel_cover_log: unconditional, UnitBalance from exists_unit_smul_log_le via the square-root point, log-balanced torus coordinates.
- Base-change duplicate dropped: StableGLBaseChange.levelGLMap now restricts KTheory.mapUnits (PR 17813); old copy retired to fsh-guts retired-lean/MathlibExt.
Next: S4f Siegel property over K (finitely many gamma in GL_N(O_K) with S gamma meeting S'), then finite Haar measure of S in G^1. Plan for the Siegel property: at each place w the frame is Siegel over R/C with constants from rho, t (balance gives |d_j|_w^d <= rho^2 t |d_{j+1}|_w^d); redo abs_coord_le with norms N and heights hgt in place of B-lengths, so gamma's entries are bounded at every place, then finite_int_le.

## 2026-12-23T04:20:00Z — S4 Siegel property proved
MathlibExt/NumberFieldSiegelFinite.lean (branch claude/project-thread-snidov, pushed, no sorry, standard axioms, ratchet diff vs main clean, base-ring exception added): finite_siegel_coords (finitely many integral gamma between two Siegel frames of one O_K-lattice) and finite_siegel_equiv (group form: finitely many gamma in GL_N(O_K) with g e_j and g gamma e_j both Siegel). Proof per place + norm: Pythagoras/Cauchy-Schwarz at a place, lattice lower bound N(d'_L) <= N(|v_p|^2), torus comparison, triangular coordinates.
Remaining for S4: finite Haar measure of a Siegel set in G^1 = {g in GL_N(K tensor R) : |N(det g)| = 1}, then finite covolume. Plan: cone measure on frames of E^N = R^{dN} as in SiegelHaar.lean; volume of K-Siegel frames with N(prod d_j) <= Q by induction on N over E (fix v_0, E-coordinates along v_0 bounded per place, E-orthogonal complement).

## 2026-12-23T04:40:00Z — S4 finite measure plan (per place)
Owner card (revised, cmsg ...5Tmdbbi6) asks to open the PR with cover + Siegel finiteness; measure is next.
Route: cone measure as in QOU/Transcendental/MathlibExt/SiegelHaar.lean, on frames of E^N = prod_w F_w^N (F_w = R or C). The cone over (Siegel set ∩ G^1), G^1 = {|N(det g)| = 1}, lies in K-Siegel frames with N(prod_j d_j) <= 4. By balance, (d_j)_w^d <= rho N(d_j), so prod_j (d_j)_w <= Q' at every place, and SiegelFrame.nap_le_succ gives (d_j)_w <= T (d_{j+1})_w, coefficients |mu|_w <= c. So the cone lies in the product over places of per-place Siegel frame sets with bounded product, each of finite Lebesgue volume; product of finitely many finite volumes.
Needed: (a) compatibility: the component at a place of StarDot.gs/dot/coef is the per-place Gram-Schmidt (ring hom E -> F_w maps Ring.inverse of units); (b) real places: LatticeReduction.volume_siegelFrames_lt_top applies after matching StarDot-over-R GS with LatticeReduction.orth/sqLen/coeff; (c) complex places: a Hermitian version of volume_siegelFrames_lt_top for frames in C^N (same induction: split off v_0 with a unitary basis extension, coefficient along v_0 in a disc of radius u|v_0|, scaling); (d) Haar measure on G^1 from the cone measure (left invariance: g in G^1 acts on (E^N)^N with real determinant N(det g)^{2N}... = 1), then finite covolume via orbitSelect as in SiegelCovolume.lean using exists_siegel_cover_log and finite_siegel_equiv.

## 2026-12-23T05:10:00Z — measure steps (a), (b) groundwork pushed
StarGramSchmidt.map_dot/map_coef/map_gs (GS commutes with star ring homs, e.g. the projection E -> F_w); MathlibExt/StarGramSchmidtOrth.lean: dotForm, orth_eq_gs, sqLen_eq_dot, coeff_eq_coef (StarDot GS = LatticeReduction.orth over a field with trivial star; transport to EuclideanSpace R by LatticeSiegelGram.sqLen_gram/coeff_gram with c = 1). Next: (c) Hermitian Siegel volume over C^n as one Transcendental theorem mirroring SiegelVolume.lean (needs a StarDot lemma: GS of the frame proj v 1 (v (j+1)) is gs v (j+1); unitary split of C^{n+1} by OrthonormalBasis extension; coefficient along v in a disc of area pi u^2 |v|^2; scaling by a real r multiplies volume by r^{2n^2}); then (d) cone Haar measure on G^1 and covolume.

## 2026-12-29 tracker hygiene (qou-w3yy)
Re-pointed `parent` from task `qou-g7f9` to nearest legal ancestor `qou-pcit` (`task` cannot have a `task` parent).
