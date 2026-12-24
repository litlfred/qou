---
# qou-86jb
$schema: bean/1.0.0
title: 'Formalise in Lean the cited result prop:drinfeld-kohno-theorem (provedIn kassel1995)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
parent: qou-pcit
created_at: 2026-12-12T01:15:00Z
updated_at: 2026-12-23T13:55:00Z
---

Block `prop:drinfeld-kohno-theorem` (folio/quantum-observable-universe/mass-endomorphism/drinfeld-kohno-theorem.ts) is provedIn `kassel1995` (Thm. XIX.4.2 (after Kohno 1987 and Drinfeld 1990)). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit; the block now carries `tracking: ["qou-86jb"]`.

The block has no lean.ref yet.

## Done when

A ring-first Lean theorem (generic commutative ring where the statement allows, §7c; no sorryAx; lean-direct exit 0 with `-DautoImplicit=false`) states the cited result as the block states it, and the block's lean.ref points at it. Or: the owner rules the citation sufficient for this block and the bean is closed with that ruling quoted.

- (relayed by drain manager) 2026-12-20 qou-86jb (Drinfeld–Kohno): status note in PR #16355, KZ flatness via KZHolonomy.kzOp_commute; monodromy ≅ R-matrix not started.

- 2026-12-22: qou-rzug (same block, same source) scrapped as a duplicate of this bean.

## 2026-12-22 — claimed (thread "Prove cited quantum-group results in Lean"); plan for general V, by cabling
Known: `KohnoTypeA d N` (lane 2, branch lane2-wave8): the theorem for V = C^d. For V a summand of W = (C^d)^{tensor k} (all of sl_2's modules), non-resonant coupling:
1. KZ on N = nk points in n clusters z_a + e*zeta_s. Along a path moving the clusters rigidly the cluster-internal terms of the form vanish, so as e -> 0 the coefficient converges uniformly to the KZ form of W on n points (`MathlibExt/KZHolonomy/BlockFourT.blockSum`).
2. In e the flat section is Fuchsian: F = H(e) e^D, D = sum over clusters of the Casimir, H(0) = 1 (`FuchsianAnalytic`). D commutes with the limit holonomy. The conjugate of the N-point holonomy is e^D K e^-D, analytic in e and so constant when no two eigenvalues of D differ by a nonzero integer. So the cabled N-point holonomy is conjugate to the n-point holonomy on W, exactly.
3. The cluster path and the product of half-turns of the block permutation are homotopic by a straight line: each inverted pair passes through the upper half plane.
4. Cluster-internal half-turns converge in the same way, so the q-symmetriser goes to an equivariant idempotent, conjugate to the classical one; restrict to V.

## 2026-12-22 - step 2 done: Kohno-Drinfeld for (C^d)^{tensor (k+1)} at every point
`KZHolonomy.Cabling.kzBlock_conj_cabledJimbo` (QOU/Transcendental/MassTheory/KZHolonomy/Cabling/CabledJimbo.lean, branch claude/project-thread-ulzdgk at de54469, waiting for the owner's card). For every d, m, k, c and every kappa with q = e^{2 pi i kappa} not a root of unity, one unit conjugates the KZ monodromy of the modules to Jimbo's R-matrix on the cabled braids, and the monodromy inside each block to R there. Axioms: propext, Classical.choice, Quot.sound.
General form: `exists_conj_cable`, any 4T residues with a permutation action, non-resonant collision residue. `nonResonant_clusterSum` gives non-resonance over any commutative ring when k - n kappa is a unit (k >= 1, n integer).
Size: about 45 files, 3,000 lines. One archimedean step per file, no strangler admit.
Left: the corner. The same unit must carry each block symmetriser to the q-symmetriser, then restrict to Sym^k. Taken by the thread on branch claude/dk-cluster-scalar-2026-12-22.
Seen on main, not from this branch: `QOU.Transcendental.BraidsAndKnots.KZShift` and `KZHexagonCentral.EPiAdd` do not compile with lean-direct from freshly rebuilt oleans ("environment already contains kzM0.eq_1" from FuchsianConvergence.KzSummable and KZShiftFormal).

## 2026-12-23 - next layer claimed: R-matrix for every finite type
PR 17838 merged (tensor powers of C^d at each point, type A). Outside type A the missing input is the R-matrix of U_q(g). Plan: quasi-R-matrix from dual bases of Lusztig's form (WordForm, CanonicalElement in MathlibExt/QuantumCasimir), weight part q^{(mu,nu)}, then intertwining, coproduct rules, Yang-Baxter, braid group action on tensor powers.

## 2026-12-23 (01:55Z) - R-matrix layer proved for every finite type
Branch claude/project-thread-ulzdgk f357984bc69, owner's card posted. 8 new files, about 2,300 lines: MathlibExt/QuantumCasimir/{WordCoproduct, QuasiR, RMatrix, YangBaxter, RMatrixFiniteType, TensorAssoc, DoubleBraiding}.lean and BraidKnotOctonion/QuantumGroupBraidAction.lean. Over any commutative ring where q_i - q_i^-1 and [m]_{q_i} are units: R intertwines the two coproducts, both coproduct rules, Yang-Baxter, invertibility, braid group action on M^{(n+2)} commuting with U_q(g), and Drinfeld's formula for the double braiding (rCheckWt_double). QWt.exists_rmatrix gives the hypotheses over a field, for q not a root of unity with a b-th root of q. Strangler debt: the simply-laced tensor lemmas in MathlibExt/QuantumWeightIntertwiner.lean (tensor, intertwines_assoc) are special cases of tensorOf and intertwines_assocOf.
Still open here: every finite-dimensional sl_2-module V on the KZ side, after the corner step (branch claude/dk-corner-conj-2026-12-22).

## 2026-12-23 - Drinfeld-Kohno proved for every finite-dimensional sl_2-module
Branch claude/project-thread-ulzdgk 9b5f4b4afe8, owner's card posted (with qou-07pq and the R-matrix). `KZHolonomy.Cabling.drinfeld_kohno`: for q = e^{2 pi i kappa} not a root of unity there is one U_q(sl_2)-module tau on the space V, with the weight spaces of V, such that on every V^{(m+1)} the KZ monodromy is conjugate to sigma_j -> P_j R_{j,j+1}. Axioms: propext, Classical.choice, Quot.sound. The proposition prop:drinfeld-kohno-theorem points at it; its statement changed to q = e^{pi i lambda} for d Phi = omega Phi, with no scalar factor.
Layer size: about 6,000 lines. Analytic side: 32 files in KZHolonomy/Cabling, one theorem each. Algebra over any commutative ring: BraidKnotOctonion/{SiteEmbedding, GhostStrands, SiteRMatrix, SiteFamily, SymPowerModel, WeightCorner, ModulePieces, CasimirSites, GhostCasimir, ClusterAssembly, BlockSites, GhostArrays, ModuleResidues, WordContent, FlipAlgebra} and others.
Strangler debt: kzBlock_conj_cabledJimbo and kzBlock_conj_alg are close to special cases of ghostBlock_conj; exists_conj_of_continuous repeats the connectivity step of kz_conj_jimbo_complex; the old spin steps are special cases of drinfeld_kohno. Close after the merge.

## 2026-12-23 — PR #18094

`KZHolonomy.Cabling.drinfeld_kohno` (every finite-dimensional sl_2-module) is in PR #18094. Owner card tap 2026-12-23 07:22Z: "Open it, merge when checks pass" (DR-2417). Close after the merge.

## 2026-12-23 - closed
PR #18094 merged at 13:50:48Z (69fd273de97). Evidence: `KZHolonomy.Cabling.drinfeld_kohno`, the ref of `prop:drinfeld-kohno-theorem`, validation leanok; axioms propext, Classical.choice, Quot.sound; no sorry.
