---
# qou-t3cm
$schema: bean/1.0.0
title: Formalise the cited Kohno-Drinfeld theorem behind the colour-tube monodromy
status: completed
type: task
priority: normal
tags:
    - braid-pullback-t3
    - cited-result-formalisation
created_at: 2026-12-15T17:45:00Z
updated_at: 2026-12-23T16:45:00Z
parent: qou-pcit
---

prop:colour-tube-monodromy-quantum-weyl cites Toledano Laredo, Duke Math. J. 112 (2002), Theorem 7.1 (arXiv math/0009181): for sl_n, the monodromy of the Casimir connection, with h formal, is equivalent to the quantum Weyl group action of B_n, with ħ = 2πih.

Done when: (1) the Casimir connection on h_reg for sl_3 and its monodromy over C[[h]] exist in Lean, or a smaller verified step is recorded (for example, flatness via Kohno's lemma 2.1); (2) the cited statement is a Lean theorem, or the remaining gap is named; (3) conj:colour-tube-monodromy-braided records the open steps that are left (the strand compatibility of the intertwiner, the specialisation to numerical q, and the Lusztig identification).

Issue #14939; owner card tap 17:28:49Z 2026-12-15.

## 2026-12-19 — step 1 done (thread "Finish eightfold SU(3) and GMO", branch claude/project-thread-jd15qb, commit 88ea848c0)

`QOU/BraidsAndKnots/CasimirConnectionFlatness.lean` (sorry-free, standard axioms, lean-direct exit 0):
the algebraic half of flatness of the type-A Casimir connection. In any ring with elements x_ij
satisfying the gl commutation relations (`GLRelations`), with K_ij = x_ij x_ji + x_ji x_ij:
- `casimir_commute`: the gl_s Casimir commutes with x_kl, k, l ∈ s;
- `casimirK_commute_of_disjoint`: [K_ij, K_kl] = 0 for disjoint {i,j}, {k,l} (A1×A1);
- `casimirK_commute_A2`: [K_ij, K_ij + K_jk + K_ik] = 0 for distinct i, j, k (A2);
- `ugl_relations`: the relations hold in U(gl_n) (non-vacuity).
Still open for done-when (1): the one-form half (Arnold relations), the connection over C[[h]], its
monodromy; (2) the Toledano Laredo theorem itself; (3) the conjecture-block update.
Toledano Laredo 2002 and Millson–Toledano Laredo 2005 are not in folio/references/ (ingest needs arxiv).
PR not opened: math PR waits on the owner's approval in the thread.

## 2026-12-19 — step 2 done (commits 17186c410, 50d9a1cf6, same branch)
- Core file is now ring-first; the U(gl_n) witness (basis-free e_ij) moved to `CasimirConnectionFlatnessUgl.lean`.
- `omega_sq_eq_zero`: Kohno's lemma on three strands, Ω∧Ω = 0 from Arnold + A2 relations (generic ring).
- `casimirOmega_sq_eq_zero`: realised pointwise in Λ(R³) ⊗ U(gl₃) with ω_ij = (z_i−z_j)⁻¹(dz_i−dz_j).
Remaining: dω = 0, assembly for n > 3, the connection over configuration space, monodromy / Toledano Laredo.
Strangler: one crossing, Ugl file pre-transcription 0→3 (admit line in the PR body; owner card pending).

## 2026-12-19 — bean hygiene (qou-w3yy)

Had no parent (orphan). Parent set to `qou-pcit` by the owner-approved 2026-11-22 rule (orphans get a topical epic): formalise a cited result (Kohno-Drinfeld). Old parent: none.

## 2026-12-22 — taken over by thread "Prove cited quantum-group results in Lean" (quiet since 2026-12-19; lane R5-N1)
Queued after qou-saiv and qou-07pq.

## 2026-12-22 — flatness proved for every number of strands (branch claude/project-thread-ulzdgk, ab3fb1d80, issue #17388)
`QOU.BraidsAndKnots.CasimirFlatness.nabla_commute` (QOU/BraidsAndKnots/CasimirConnectionFlat.lean): [∇_i, ∇_j] = 0 for the type-A Casimir connection in any ring of operators over functions on configuration space; `Conf.nabla_commute_defining` is the case of functions with values in R^n, for every n. Includes dω = 0 and the assembly for n > 3. The holonomy relations were brought over from claude/project-thread-jd15qb; `CasimirConnectionFlatnessUgl.lean` (U(gl_n) witness) stays there because it crosses the pre-transcription ratchet.
Not proved: parallel transport and the monodromy representation over C[[h]], and Toledano Laredo's Theorem 7.1.

## 2026-12-22 — monodromy over C[[h]] built (thread "Prove cited quantum-group results in Lean"; local, not pushed)
Done-when (1) is met in Lean. The commits sit in the bundle /mnt/project-files/quantum-group-lane/weight-multiplicities.bundle (on top of `40db9f875`) and go up after PR #17416 merges, for a second pull request with its own card. Standard axioms only (propext, Classical.choice, Quot.sound).
- `QOU/BraidsAndKnots/TitsLift.lean`: `T_j = exp(e_j) exp(-f_j) exp(e_j)` in any integrable gl_n-module over a Q-algebra; `tits_mul` (acts on generators by s_j up to sign), `tits_braid`, `tits_comm`.
- `QOU/BraidsAndKnots/CasimirMonodromyData.lean`: `casimirK_fourT`, the Casimir coefficients satisfy the infinitesimal braid relations (any ring).
- `QOU/Transcendental/BraidsAndKnots/CasimirMonodromy.lean`: `monodromyRep`, B_{m+1} -> units, for every complex coupling; `halfTurn_eq`, `commute_monodromyRep`.
- `QOU/Transcendental/BraidsAndKnots/CasimirMonodromyFormal.lean`: `formalRep`, `casimirFormalRep`, the representation over A[[h]], sigma_j -> T_j times the series of iterated integrals.
- `MathlibExt/PowerSeriesToeplitz.lean`: A[X]/(X^N) as Toeplitz matrices (used to reduce the formal case to the numerical one).
- `QOU/BraidsAndKnots/CasimirKZDuality.lean`: Toledano Laredo Prop. 3.3, `K_ij = 2 Omega_ij + x_ii + x_jj` (any ring), so the Casimir connection of gl_n is the KZ connection of gl_k plus commuting weights.
Layer size: about 1,250 lines; reuses the KZ transport files (`MathlibExt/KZHolonomy`, `KZHolonomy/BraidRep`).

Gap left for done-when (2), read from the proof in arXiv math/0009181 section 7:
1. Compare the two monodromies, not only the two connections (Cor. 3.6: scalar factor on each weight space). Next here.
2. Kohno-Drinfeld for gl_k on tensor products of symmetric powers of C^k over C[[h]]. This is bean qou-86jb's subject; the higher-spin plan calls its cluster-collision step research-scale.
3. The quantum dual pair: on quantum k x n matrices the R-matrix of U_q(gl_k) equals the quantum Weyl operator of U_q(gl_n) up to a weight factor (Theorem 6.5). Algebraic, ring-first.

## 2026-12-22 — twist (Cor. 3.6) done, monodromy files rearranged (thread "Prove cited quantum-group results in Lean"; local, same bundle)
Replaces the file list of the note above. Standard axioms only.
- `QOU/BraidsAndKnots/CasimirMonodromyData.lean`: `BraidedResidues.Cocycle` and `Cocycle.rep`: the exchange rule `T_j S Phi(sigma) = S Phi(s_j sigma)` alone gives the representation of B_{m+1}, over any ring.
- `QOU/BraidsAndKnots/TitsLift.lean`: `RootUnits`, `tits_mul`, `tits_braid`, `tits_comm`, over any ring, no denominators, no matrices.
- `QOU/Transcendental/BraidsAndKnots/CasimirMonodromy/` (21 modules, one archimedean theorem each): `cocycle`, `halfTurn_eq`, `monodromyRep`, `commute_monodromyRep`, `formalRep` over A[[h]], `formalHalfTurn_eq`, `expRootUnits` (exp(x_ij) in any Banach algebra, no nilpotency), `casimirFormalRep`.
- `casimir_twist`: Toledano Laredo Cor. 3.6. Adding `-x_aa - x_bb` to the residues conjugates the monodromy by one unit and multiplies sigma_j by `exp(-2 pi i kappa (x_jj + x_{j+1,j+1}))`. With `CasimirKZDuality` this closes gap item 1 below Theorem 7.1.
- `MathlibExt/PowerSeriesTruncation.lean` replaces the Toeplitz matrices by operators on A^N.
Gap items 2 (Kohno-Drinfeld, qou-86jb) and 3 (quantum dual pair, Theorem 6.5) stay open; item 3 is next here.

## 2026-12-22 — quantum dual pair, step 1 (local, same bundle)
`BraidKnotOctonion/QuantumDualPair.lean` (about 390 lines, any commutative ring with a unit q), Toledano Laredo section 5 for k = n = 2:
- `Osc`, `Osc.monomials`: a q-oscillator, and the one on powers of a variable; `Osc.rep`: two oscillators give U_q(sl2).
- `Osc.dual_pair`: the row action and the column action on functions of a quantum 2 x 2 matrix commute.
- `Osc.quasiR_eq`: the series `sum_n c_n E^n (x) F^n` of the two actions are the same operator, term by term. The paper instead compares both sides on singular vectors (Prop. 6.2, 6.4).
Left for Theorem 6.5 with two rows: (a) the Cartan factor and the signs on monomials; (b) the coproduct of the quantum Weyl element, `Delta(S) = quasi-R (S (x) S)` up to convention [Kirillov-Reshetikhin, Levendorskii-Soibelman], which is not in the repo. Left for k rows: the universal R-matrix of gl_k as a product over positive roots.
Checks at `ddd13bf76f4` (local): 14 strangler ratchets clean, KG check pass.

## 2026-12-22 — Theorem 6.5 for two rows and two columns: proved (local, commit f9023d848e7)
`BraidKnotOctonion/QuantumWeylEqRMatrix.lean`, theorem `weylOp_eq_rMatrix`: on every monomial of a quantum 2 x 2 matrix, Lusztig's triple sum `sum (-1)^j q^(j-ik) E^(i) F^(j) E^(k)` for the action on the rows equals `(-q)^(a+c) flip q^(ab+cd) sum_n c_n E^n (x) F^n` for the action on the columns. Base: any commutative ring where q and all [n], n >= 1, are units. Axioms: propext, Classical.choice, Quot.sound.
Layer size: 1171 lines in 5 files (`QuantumDualPairDet`, `QuantumBinomialSums`, `QuantumBraidCoefficients`, `QuantumWeylOnMonomials`, `QuantumWeylEqRMatrix`).
The proof is shorter than the paper's: both sides commute with the quantum determinant and with F of the columns, and agree on one column. No singular vectors and no coproduct formula for the Weyl element are needed.
Consequence to use next: the space of two columns is the sum of all V_p (x) V_r, so this theorem is the coproduct formula `Delta(S) = R-part (S (x) S)` on simple modules. Iterating it over k columns, with `r13_mul_r23` (already proved), gives Theorem 6.5 for k. After that Theorem 7.1 needs qou-86jb (Kohno-Drinfeld).

## 2026-12-22 — coproduct of the quantum Weyl element: proved (local, commit e5d01887336)
`BraidKnotOctonion/QuantumWeylCoproduct.lean`, theorem `weyl_coproduct` (Lusztig 1993, 5.3.4): for weight modules M, N of U_q(sl2) with finitely many weights, over any commutative ring where s, q - 1/q and all [n], n >= 1, are units (q = s^2): `T_(M (x) N) = (T_M (x) T_N) sum_k c_k E^k (x) F^k`. Also `strings_eq_top`: the strings of the highest-weight vectors span a weight module over such a ring.
Layer size: 656 lines (`QuantumWeylCoproductString`, `QuantumWeylCoproduct`). Axioms: propext, Classical.choice, Quot.sound. 14 strangler ratchets clean, KG check pass. Paper preflight not run yet.
Bundle: /mnt/project-files/quantum-group-lane/weight-multiplicities.bundle (applies on 848369808d7).
Gap to Theorem 6.5 with k columns: the universal R-matrix of gl_k as a product over positive roots is not in the repo. The left side now follows by iterating `weyl_coproduct`; identifying the resulting product with that R-matrix is what is missing. Gap to Theorem 7.1: that, and qou-86jb.

## 2026-12-22 — Theorem 6.5 for two rows and any number of columns: proved (local, commit 1e37f62e7f4)
Second batch (two columns, coproduct, Casimir monodromy) is PR #17618, approved by the owner's card, waiting in the merge queue.
New, in `BraidKnotOctonion/`, over any commutative ring where s, q - 1/q and all [n] are units (q = s^2):
- `weylOp_eq_columnR` (`QuantumMatrixWeylEqRMatrix`): on quantum matrices with two rows and n+1 columns, Lusztig's Weyl element of the rows is `tau R (-q)^D`, with R the R-matrix of U_q(gl_(n+1)) in product form over the positive roots.
- `weyl_cols` (`QuantumWeylProduct`): the quantum Weyl element on any number of weight modules.
- `columnR_colActE`, `columnR_colActF`, `rootVec_succ` (`QuantumMatrixColumnAction`): this R intertwines the coproduct and its opposite on the generators E_p, F_p; the root vectors are iterated q-commutators of the generators.
Limits: R is defined by the product formula, on polynomials, not as an element of a completion of U_q(gl) (x) U_q(gl). More than two rows is not stated: the paper reduces it to two adjacent rows.
Layer size: 4 files, about 1930 lines. Axioms: propext, Classical.choice, Quot.sound. Strangler, KG and preflight not yet run on this commit.
Bundle: /mnt/project-files/quantum-group-lane/k-columns.bundle (applies on b9d14a27b29).
Remaining for Theorem 7.1: Kohno-Drinfeld for higher spin (qou-86jb, PR #17531 in progress in another thread).

## 2026-12-23 - plan for the last step of Theorem 7.1
`KZHolonomy.Cabling.ghostBlock_conj` (qou-86jb, branch claude/project-thread-ulzdgk 9b5f4b4afe8) holds for every d and every element of the span of the permutations, so it applies to the symmetrisers. Next: Kohno-Drinfeld for gl_k on S^{mu_1} C^k (x) ... (x) S^{mu_n} C^k, then the comparison with `weylOp_eq_columnR`.

## 2026-12-23 - Theorem 7.1 PROVED for numerical q, every finite-dimensional sl_n-module, every n
Local branch rmatrix-local (backup bundle in /mnt/project-files/quantum-group-lane/t3cm-wip/), not yet on GitHub: it waits behind the open card for the Drinfeld-Kohno PR.
`KZHolonomy.casimir_weyl`: for q = e^{2 pi i kappa} not a root of unity, V a finite-dimensional module of sl_{m+1} and W one of U_q(sl_{m+1}) with the same weight multiplicities, one linear isomorphism V = W carries the monodromy of the Casimir connection with coupling kappa/2 to Lusztig's operators. Axioms: propext, Classical.choice, Quot.sound.
This is stronger than the citation at a number q; the block colour-tube-monodromy-quantum-weyl states the version over C[[h]], which is not proved yet.
Layers: `polynomial_weyl` (polynomials in a matrix with fixed row degrees, from Drinfeld-Kohno for gl_n), `DirectSumCancellation.cancel` (cancellation of a summand of finite length, not in Mathlib), `MatrixDominance`, `MatrixMinors`, `MatrixPrimitive` (highest weights in polynomials), `QuantumCasimir/Comparison`, `RowsComparison` (from polynomials to all modules).
Plan for C[[h]]: (1) a family of intertwiners that is continuous at kappa = 0, with an invertible limit; the cable part comes from `exists_conj_cable` in the Banach algebra of continuous functions of kappa; (2) linear algebra (Artin-Rees) turns the family into a formal intertwiner; (3) complete reducibility over C[[h]] and the same comparison argument.
Strangler notes: `conj_all` and `conj_of_big` replace any separate argument for symmetric powers or for sl_2; candidates to retire after the merge: the sl_2-only route in DrinfeldKohnoSl2.

## 2026-12-23 — the theorem is proved (thread "Prove the quantum Weyl group monodromy theorem")

Toledano Laredo, Theorem 7.1 for sl_{m+1} is a Lean theorem, on a local branch stacked on PR #18094; its own PR waits for the owner's card. `KZHolonomy.quantumWeyl_monodromy` (`QOU/Transcendental/BraidsAndKnots/CasimirMonodromy/QuantumWeylMonodromy.lean`), axioms propext, Classical.choice, Quot.sound:
- over C[[h]]: for every finite-dimensional representation V of sl_{m+1} there is a U_h-module W, free over C[[h]], with the weight ranks of V; for every such W the monodromy of the Casimir connection on V[[h]] is isomorphic to the quantum Weyl group action on W;
- at a number h with e^{2 pi i h} not a root of unity: the same for V and W over C.

Route used (replaces the older plan): polynomials in a matrix (skew Howe / gl_k x gl_n duality) turn the Casimir connection into the KZ connection; Drinfeld-Kohno for polynomials (PR #18094) gives the numeric case for the modules `rows`; an intertwiner over convergent power series gives the formal case; complete reducibility and a lifting argument give every V.

Layer sizes (lines of Lean): polynomials and minors in a matrix 2,900 (`BraidKnotOctonion/Matrix*`, `Polynomial*`, `Rows*`, `SymmetricRange`, `InitialWords`); q-symmetric words and skew sums 860; gl-modules, Casimir and Lusztig operators at q = 1 720; intertwiners over power series and over a PID 1,100 (`MathlibExt/`); analytic files 1,750 (`CasimirMonodromy/`); existence of the deformed module, all finite types, 160.

Done-when (1) and (2) are met once the PR merges. For (3), only the strand compatibility of the intertwiner is left in conj:colour-tube-monodromy-braided.

Strangler debt (owner's rule of 2026-12-23, "If a proof is over a field, reprove COMMRING r"): reproved over a commutative ring, with weakest hypotheses: weight decomposition of sl_2- and gl_n-modules (any finitely generated module over a ring that contains Q), weight projections, generic rows modules (q^r - 1 units), minors, divided powers, formal extension and intertwining. Still over a field: `MatrixPrimitive`, `RowsSeparate`, `RowsComparison`, `SymmetricRange`, `InjectiveIntertwiner`, `QuantumCasimir/Comparison`. For these the statement over a general ring is false for torsion modules (R/I with trivial action has no nonzero map to a free module over a domain R); the candidate true form is for submodules of free modules over a ring that contains Q.

## 2026-12-23 (later) — split into single-theorem analytic files; debt 0

On the local branch (backup: `/mnt/project-files/quantum-group-lane/t3cm-wip/rmatrix-local.bundle`), merged with main 4e4e70b88f: every affected module compiles, the 14 strangler ratchets and the KG check pass. The per-theorem transcendental debt of the new analytic files went from 66 to 0: 23 files were split into one theorem each, and their algebra moved out to files over a commutative ring (`MathlibExt/Intertwiner`, `QOU/BraidsAndKnots/CasimirRest`, `BraidedResiduesCommute`, `BraidKnotOctonion/LusztigOneRows`, `GlBaseChange`, `LusztigPowerSeries`, `GlWeightRanks`).

Commutative-ring rule, second pass: the reflection invariance of weight ranks (`finrank_reflection`) now holds for finitely generated modules over any nontrivial commutative ring in which the quantum integers [m], m nonzero, are units; the weight ranks of a tensor product (`finrank_tensorOf`) for free modules of finite rank over a principal ideal domain of characteristic 0. What stays over a field, with the reason, is listed in `docs/audits/base-ring-exceptions.json`.

Next: owner card (open and merge), once PR #18094 is on main and the branch is free.

- 2026-12-23 (R5-N1): in PR #18374, head e67891a5d3, owner card tap 13:57Z (DR-2418); handed to the merge steward. Close after the merge.

- 2026-12-23 16:45Z: CLOSED. PR #18374 merged 16:25:14Z as bf58af1439 (DR-2418). Proved in Lean: theorems for the colour-tube monodromy on three strands and the Casimir connection against the quantum Weyl group for every finite-dimensional sl_n-module. No sorry; axioms propext, Classical.choice, Quot.sound.
