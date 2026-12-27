# Review of the qou-private PDF backlog, part 2 (33 uploads): gap relevance and prior art

**Date:** 2026-12-05 · **Issue:** litlfred/qou#12181 · **Scope:** audit only; nothing wired, no number changed, no Lean, no content block.
**Slice:** rows with `third = 2` in `docs/audits/2026-12-05-uploads-unprocessed-99.csv` (qou PR 12175, commit 180b5eb87): 33 PDFs from `litlfred/qou-private`, `uploads/`.

## Literature first, and how deep this read is (stated honestly)

- All 33 PDFs were text-extracted (`pdftotext -layout`, 3.06 MB). For every paper I read the abstract and introduction and ran keyword scans for the gap vocabulary (magic, δV_pn, Foster, spanning tree, hyperbolic, Kashaev, coset, root of unity, and so on). **I did not read all 3 MB end to end.** The five leads below got a deeper read of the relevant sections; the other 28 are classified from abstract, introduction and keyword scan, and the classification says so.
- Corpus check, for each paper: `grep -F <arXiv id>` over `folio/ docs/ computations/ beans/`. **All 33 already have a `folio/references/<id>.json` entry** (light ingest done in the 2026-12-04 intake; entries carry "text withheld, fair use" and the uploaded filename). So this review adds **no new bibliography entries**. The earlier shallow classification is `docs/audits/2026-12-04-library-backlog-review.md` ("Usefulness report"); this audit is the per-paper, gap-keyed version of it and adds tests.
- Hatcher's notes (`3M.pdf`) are already held as `folio/references/hatcher-3manifolds-notes.json` and `library/hatcher-3manifolds-notes`.
- Prior-art status of the physics papers: they are **comparison literature only** (empirical, never in a proof), per the 2026-12-04 backlog review and the owner rule on empirical inputs.

## Verdict key

- **Lead**: a concrete preregistered test below could move a gap. Not a closure.
- **Used**: already cited by a Lean file, block or witness.
- **Background**: supports a thread, no test.
- **Comparator**: empirical data for the comparison boundary only.
- **N/A**: no gap contact found.

## Review table

| # | File | Citation | Topic | Gap touched | In corpus | Verdict | Next step |
|---|---|---|---|---|---|---|---|
| 1 | 1405.5633v1 | Qi, Andreyev, Huyse, Liotta, Van Duppen, Wyss 2014 | Geiger–Nuttall law fails when the α formation probability is not linear in N | none (α preformation is outside the open list) | ref only | Comparator | none |
| 2 | 1407.0510v1 | Röpke, Schuck, Zhou, Funaki et al. 2014 | Effective α equation on a doubly magic core (²¹²Po on ²⁰⁸Pb) | shell gaps (N, Z = 82, 126) as a literature picture of a four-body cluster at a closed shell | ref only | Comparator | none |
| 3 | 1410.6540v1 | Tagami, Shimizu, Dudek 2014 | Tetrahedral-symmetry spectra for ⁸⁰Zr, ⁹⁶Zr, ¹¹⁰Zr (Gogny + projection); tetrahedral magic numbers Z=40, N=40, 56, 70 | shell gaps | ref only | Lead (T3, arithmetic only) | T3 |
| 4 | 1411.7824v1 | Saito 2014 | PBW bases of U_q⁺ and q-boson algebras; Drinfeld pairing | q-ILP / PBW crystals | used (`docs/audits/2026-12-04-pbw-crystal-bracketing-vs-klr-filter.md`) | Used | none |
| 5 | 1501.00855v1 | Charles, Livine 2015 | Closure constraints for hyperbolic tetrahedra; q real ⇒ hyperbolic curvature | hyperbolic knots, tetrahedron volume | ref; `docs/external/2026-12-04-qehrhart-crystals-tetrahedra-intake.md`; `2026-12-03-q-tetra-fcc-deficit.md` builds on regular hyperbolic tetrahedra | Background | none new |
| 6 | 1501.04017v1 | Sambataro, Sandulescu 2015 | Quartet (four-body, T, J) description of ⁴ⁿ nuclei; J=0, T=0 quartet dominates ²⁴Mg, ²⁸Si | pairing scale; connected channel at A ≥ 3 | ref only | Comparator | cite beside `2026-12-05-quartet-junction-contact-weight.md` |
| 7 | 1511.07584v1 | Xu, Ren, Röpke, Schuck et al. 2015 | ²¹²Po α width from quartetting | none | ref only | Comparator | none |
| 8 | 1605.08916v1 | Qi 2016 | Review of α decay of neutron-deficient nuclei | none | ref only | Comparator | none |
| 9 | 1606.01978v2 | Salisbury, Schultze, Tingley 2017 | Bracketing rule for crystal operators on PBW bases | q-ILP / crystals | used (`MathlibExt/CitedPBWCrystal.lean`) | Used | none |
| 10 | 1703.05793v2 | Riane, David 2017 | Spectrum of the Laplacian on the Sierpiński tetrahedron | none (fractal Laplacian; no gap contact found) | ref only | N/A | none |
| 11 | 1704.05621v2 | Kim, Song 2018 | Proof of Chapoton's conjecture on Newton polygons of q-Ehrhart polynomials | q-Ehrhart segment | used (`QOU/MassTheory/QEhrhartSegment.lean`) | Used | none |
| 12 | 1812.07690v1 | Garoufalidis, Zagier 2018 | Asymptotics of Nahm sums at roots of unity; NZ data ↔ Nahm data ↔ Kashaev asymptotics | hyperbolic knots (4₁), c_k tail bound (beans qou-533j, qou-alds) | ref only | Lead (T5, low power) | T5 |
| 13 | 1912.01151v1 | Yang, Xu, Röpke et al. 2019 | α formation near ¹⁰⁰Sn and ²⁰⁸Pb; shell effects at 50, 82, 126 | shell gaps (N = 50, 82, 126) | ref only | Comparator | none |
| 14 | 2002.00635v2 | Bijaoui, Boden, Myers, Osburn et al. 2020 | Generalised Fishburn numbers, T(3, 2^t), "strange identity" | none | ref only | N/A | none |
| 15 | 2003.00859v1 | Qi, Liotta, Wyss 2020 | Single-particle unit for α decay | none | ref only | Comparator | none |
| 16 | 2006.13771v1 | Connes, Consani 2020 | Weil positivity, archimedean place, prolate operators | mass tower trace formula (`2026-12-05-mass-tower-and-trace-formula-on-the-adeles.md`) | used (`QOU/Transcendental/Zeta/WeilPositivity.lean`) | Used | none |
| 17 | 2103.01105v2 | Yoneyama 2021 | 3D reflection maps from tetrahedron maps | 3D R at q = 0 vs ILP thread | ref only | Background | none |
| 18 | 2111.10911v2 | Habbestad, Neshveyev 2021 | Subproduct systems from Jones–Wenzl projections; free orthogonal quantum groups | cyclotomic boundary; Bost–Connes Toeplitz (#11424) | ref only | Background | none |
| 19 | 2208.04296v1 | Doty, Giaquinto 2022 | Partial Temperley–Lieb algebra = End_{U_q(gl₂)}(V(0)⊕V(1)^⊗k) | Temperley–Lieb / Schur–Weyl thread | ref only | Background | none |
| 20 | 2211.10702v2 | Sun, Yagi 2022 | Cluster transformations, tetrahedron equation, 3D gauge theories | 3D R | ref only | Background | none |
| 21 | 2310.14493v1 | Inoue, Kuniba, Terashima 2023 | Quantum cluster algebras, tetrahedron and 3D reflection equations | 3D R | ref only | Background | none |
| 22 | 2310.18423v2 | Connes, Consani, Moscovici 2023 | Semilocal prolate operators, Sonin space | mass tower trace formula | ref only | Background | none |
| 23 | 2505.22900v2 | Beck, Kunze 2026 | Chapoton q-Ehrhart via Brion's theorem | q-Ehrhart segment | used (same Lean file) | Used | none |
| 24 | 2511.10749v2 | García-Redondo, Landi, Percival, Skeja, Wang, Zhou 2025 | Effective resistance on simplicial complexes: Thomson principle, metric, Foster theorem, higher spanning-tree matrix-tree theorem | edge share (bond share), Coulomb c(A) | ref only | **Lead (T1)** | T1 |
| 25 | 2512.22004v1 | Inoue, Kuniba 2025 | 3D reflection equation from the symmetric butterfly quiver | 3D R | ref only | Background | none |
| 26 | 2602.03763v1 | Hudoba de Badyn, Summers 2026 | Weighted Hodge Laplacian flows; series/parallel formulae; convexity of trace of pseudoinverse | Coulomb c(A) network reading | ref only | Background | none |
| 27 | 2604.12971v1 | Niu, Kamien 2026 | Laves network on S³ from 24-cells inside the 600-cell | S5 / Bring, generation symmetry (index 5, chirality) | ref only | **Lead (T4)** | T4 |
| 28 | 2606.09096v4 | Suzuki 2026 | Weil quadratic form via the screw function | mass tower trace formula | ref only | Background | none |
| 29 | 2606.17728v1 | Xu, Zhao 2026 | δV_pn^(3) anomaly at N=Z=40 (⁸⁰Zr) from tetrahedral shape | asymmetry (n–p), shell | ref only | **Lead (T2)** | T2 |
| 30 | 3M.pdf | Hatcher, Notes on basic 3-manifold topology | Prime and torus decomposition, Seifert manifolds | hyperbolic knots (background) | `hatcher-3manifolds-notes` | Background | none |
| 31 | 9709006v1 | Sergeev 1997 | Functional tetrahedron equation from local Yang–Baxter, ferroelectric type | 3D R | ref; `computations/probes/h2_one_rule/h2-one-rule.witness.json` | Background | none |
| 32 | 9803114v1 | Blanchet 1998 | Modular categories from Hecke algebras at roots of unity | cyclotomic boundary, level–rank | ref; two canonical-isotope witnesses name it | Background | none |
| 33 | 9804099v3 | Cherednik 1998 | q-analogues of Riemann zeta, Γ_q, Stirling–Moak | q-Γ continuation threads (`2026-12-05-q-gamma-*.md`) | ref; two canonical-isotope witnesses name it | Background | none |

Counts (33): Lead 5 (rows 3, 12, 24, 27, 29: tests T3 to T5, T1, T4, T2), Used 5, Comparator 7, Background 14, N/A 2. No paper closes a gap.

## Preregistered tests

Each test is fixed here before any run. Scope (a) unless stated. No fitted parameter. Nothing is wired. Empirical values (AME2020, the paper's quoted figures) enter only at the comparison boundary, never in a proof.

### T1. Edge share from the spanning-tree probability (García-Redondo et al. 2025, §9–10)
**Gap:** edge share / bond share s(t); the diagnostic ladder `s*` in `2026-12-05-edge-share-by-triangle-count.md` (0.976 for ²H, 0.898 for ³H, 1.14 for ⁴He, falling to 0.614 ≈ z_D at A ≥ 28).
**Idea:** in graphs, w_e · R_eff(e) is the probability that edge e lies in a uniformly random weighted spanning tree, and these sum to |V| − 1 (Foster). The simplicial paper extends both statements to chains of higher dimension. A "share" defined this way is a derived, parameter-free quantity of the contact complex.
**Prediction (written before computing on the 2548-nucleus table):** for a unit-conductance contact graph the mean share is (|V|−1)/|E|. For K₂, K₃, K₄ that is 1, 2/3, 1/2 against `s*` = 0.976, 0.898, 1.14 (so it matches ²H only); for a degree-12 bulk it tends to 2/12 = 1/6 against `s*` ≈ 0.614 (a factor 3.7 off). **I predict T1 fails for the graph (1-chain) version and report that as a scope-(a) negative.** The part that is not decided by this arithmetic is the 2-chain (triangle) version via the up-Laplacian, which uses the paper's higher-dimensional matrix-tree theorem; test it on the same production complexes (A = 3, 4, 16, 40) with the rule share = triangle-tree probability.
**Pass:** the 2-chain share is within 10 % of `s*` for ³H, ⁴He and A = 40 using the production complexes of PR 12115. **Fail:** otherwise. Owner of the probe: the edge-share thread; I have not run it.

### T2. δV_pn^(3) across Zr 80–90 against the corpus binding table (Xu–Zhao 2026)
**Gap:** the n–p asymmetry / Wigner-type term and the strong n–p unit.
**Idea:** the triple difference δV_pn^(3)(Z,N) = δV_pn(Z,N) − δV_pn(Z,N+2) removes the smooth part, so it isolates the localised n–p enhancement at N = Z. The paper quotes, for even-even Zr: **0.99 MeV at N = 40, −0.19 MeV at N = 42, ≈ 0.05 MeV at N = 44, and 0.01–0.05 MeV for N = 44–50**; a spherical-only relativistic DFT reproduces the smooth values and misses the N = 40 peak.
**Prediction (written first):** the corpus production table, being a smooth bond-count model, will give the sign pattern (+, −, ≈ 0) only if its asymmetry term has a localised N = Z component. I predict a **smooth, no-peak result** (|δV^(3)| < 0.3 MeV at N = 40), i.e. the model behaves like the paper's spherical calculation.
**Pass (peak reproduced):** model δV^(3)(N=40) within 0.3 MeV of 0.99 and negative at N = 42. **Fail:** otherwise. Use the model's B(Z,N) only; AME2020 values appear solely as the comparison column. Note the paper credits the peak to tetrahedral shape, not to p–n correlation, so a model with no shape degree of freedom cannot be expected to pass, and a pass would need explanation, not celebration.

### T3. Tetrahedral magic numbers against the layered-fold closures (arithmetic only)
**Gap:** shell gaps N = 50, 82, 126.
The tetrahedral magic numbers stated in Tagami–Shimizu–Dudek are Z = 40 and N = 40, 56, 70. The corpus layered folding closes at 4, 16, 40, 80, 140. Overlap: **40 only**. Neither list contains 50 or 82. So tetrahedral symmetry does not supply the missing 50 and 82 gaps (bean qou-jn4w). I read only the three numbers the paper states; the fuller tetrahedral list in Dudek's other papers is not held here. **No run needed; recorded as a scope-(a) observation.**

### T4. The five 24-cells of the 600-cell as cosets of 2T in 2I (Niu–Kamien 2026)
**Gap:** S5 / Bring, generation symmetry, chirality.
**Statement in the paper (lines 182–207, 230–253 of the extracted text):** the 120 vertices of the 600-cell split into 5 disjoint 24-cells; "ten partitions … two families of five", chiral.
**Group-theoretic reading (mine, not the paper's):** the vertices are the 120 icosians = the binary icosahedral group 2I; a 24-cell is a coset of a binary tetrahedral subgroup 2T; 2T has index 5 in 2I (A₄ has index 5 in A₅, the same 5 as the S₅/Bring five). The ten partitions would then be left cosets and right cosets of the five conjugates of 2T (5 + 5), the two chiral families being left versus right. The corpus already records 2T ⊂ 2I and Q8 ⊂ 2T (`2026-12-05-generation-label-on-su2-bring-pair.md`, line 277–278).
**Test:** enumerate 2I exactly (exact arithmetic over ℚ(√5)); list the five conjugates of 2T; count distinct left-coset partitions and right-coset partitions and check whether a left partition of one conjugate coincides with a right partition of another. **Prediction:** 5 distinct left partitions, 5 distinct right partitions, none shared, total 10, each into 5 pieces of 24. **Fail:** any other count, which would mean the paper's chiral pairs are not the left/right coset pairs.
**What a pass would and would not give:** it would confirm that "five" and the left/right chirality in the Laves construction are the S₅/A₅ index-5 structure already in the corpus. It is a consistency check of the paper's geometry with the group, **not** a derivation of three generations.

### T5. Growth of the c_k ladder against Nahm-sum asymptotics (Garoufalidis–Zagier 2018) — low power
**Gap:** no tail bound on the c_k series (beans qou-533j, qou-alds); hyperbolic knot 4₁.
The paper gives all-order radial asymptotics of Nahm sums at roots of unity and states that the coefficients coincide with the conjectured Kashaev asymptotics once Neumann–Zagier data are converted to Nahm data. Such series are typically Gevrey-1 (factorial growth). **Test:** compare successive ratios |c_{k+1}/c_k| of the corpus ladder (c₂ = −1, c₃ ≈ −2.0693, c₅ ≈ −1.2527) against geometric versus factorial growth. **Prediction: inconclusive**, because the ladder has fewer than six computed rungs on a base the owner has ruled out for the scored element, and a growth law needs more terms. I list it so a future agent does not re-discover the paper; I recommend it **not** be run until more rungs exist.

## What I could not settle

- I read 28 of the 33 at abstract-plus-keyword depth. A relevant section deep in a long paper (for example the 214 KB α-decay review, or the 150 KB cluster-algebra paper) could have been missed. The keyword scans were for the vocabulary of the open gaps, so a result stated in other words would pass unseen.
- I did not verify any DOI or journal citation (arxiv.org and Crossref are blocked here); I used the arXiv identifiers the PDFs carry. The existing reference entries are not changed.
- The 2026-dated arXiv identifiers (2604, 2606) and the dates printed in two of the PDFs (2111.10911v2: "26 Aug 2026"; 2606.09096) are as printed in the files; I did not cross-check them.

## Recommendation (my judgement, not a finding)

Run T1 on the triangle version first (cheapest, uses the existing PR 12115 complexes, and either closes a speculative lead for the edge share or retires it) and T4 second (exact, minutes). T2 is worth running only to record that the model has no localised N = Z term. Do not run T5 yet. Nothing here needs an owner decision; if nothing is done, the papers stay held as references and no number moves.

## Results (run after the preregistration above, 2026-12-05)

**T4 PASSED.** Probe `computations/probes/laves_24cell_cosets/laves_24cell_cosets_probe.py`, output `probe.out.txt`, exact arithmetic over Q(sqrt 5) (Fractions, no floats). Generators: (1+i+j+k)/2 and (phi + phi^-1 i + j)/2. Measured: |2I| = 120; |2T| = 24 (the 24 Hurwitz units, found inside 2I); 5 conjugates of 2T; 5 distinct left-coset partitions and 5 distinct right-coset partitions, none shared, 10 in all, each into 5 pieces of 24. This is the preregistered prediction and matches the paper's "ten partitions, two families of five". One extra fact, not preregistered: the left and right partitions use the **same 25 distinct 24-cells** (a left coset of H is a right coset of a conjugate of H), so the two chiral families differ in how the 25 cells are grouped into fives, not in the cells. Scope: a consistency check of the paper's geometry against 2I; it derives nothing about generations.

**T3** stands as written (arithmetic only).

**T2 NOT RUN.** The model's B(Z,N) for Zr (A = 76 to 90) is not available as one production function: the merged binding is assembled inside the edge-share probes (strong contact budget, edge share, Coulomb, shell term), and a faithful reconstruction by me would risk misstating production. The edge-share thread should run it from their 2548-nucleus table: it needs only B for Z in {38, 40}, N in {36..46}. Prediction unchanged (no peak).

**T1 handed to the part 3 reader thread** (they are running the triangle-level test); the graph-version prediction (K4: 1/2 against s* 1.14; bulk 1/6 against 0.614) was sent to them. T5 deferred.

## Full-read addendum (2026-12-05)

The 28 papers read at abstract depth were re-read by five readers (statements, key theorems, formulas; proofs only where a gap was in view). Depth caveat: the two largest papers (1501.00855, 2310.14493) were read least fully; appendices of 1407.0510v1 were skimmed. **No paper closes a gap.** Verdict changes: none to Lead/Used; the notes below sharpen next steps.

- **Alpha-decay group (1405.5633, 1407.0510, 1501.04017, 1511.07584, 1605.08916, 1912.01151, 2003.00859):** background. Only testable numbers: the empirical pairing gap Delta_n = [B(Z,N)+B(Z,N-2)-2B(Z,N-1)]/2 (1605.08916 Eq. 7) and the P_alpha jump 212Po/210Po about 7.6 (1912.01151 Table II). Fitted potential parameters, not derivations. Quartet density g4 = 0 at the Fermi surface (1407.0510 Eq. 44) is a conceptual contrast with the pairing scale only.
- **TL / q-Ehrhart / Fishburn / PBW group:** background. 2208.04296: TL_k(+-(q+1/q)) semisimple iff [k]_q! != 0, so true at real q0 about 1.11 for all k. 2111.10911 works at loop value >= 2 (real-q regime). 2505.22900 Thm 3: poles only at roots of unity, so q-weighted counts are finite at q0 (a regularity check, not a derivation). 1606.01978: A4 (S5) crystal has a clean bracketing description (combinatorial scaffolding only). 2002.00635: torus knots, nothing for hyperbolic knots.
- **Edge share / tetrahedral group:** 2511.10749 (Garcia-Redondo et al.): Def. 6.2/6.6, Thm 9.2 (sum of w r over p-simplices = rank), Thm 10.26 / Cor 10.28 (inclusion probability = w r). Defining the edge share as w*r would be our modelling choice, not a result of the paper. 1410.6540 gives tetrahedral magic 40/56/70 (not spherical). 2606.17728: delta V_pn^(3) = 0.99 (N=40), -0.19 (N=42), about 0.05 (N=44) MeV; paper itself says not a unique proof. 1812.07690: Nahm data to Rogers-dilogarithm exponent (volume); says nothing about c_k tail bounds.
- **3D R-matrix / Laves group:** 2604.12971 (Niu-Kamien) is the only item bearing on S5: 600-cell = 2I, 24-cells = cosets of 2T, quotient of 5 (corroborated by T4). 2310.14493 and 2512.22004: explicit R/K operators with Pochhammer factors, convergent for |q| < 1 so q > 1 needs q -> 1/q (my inference). 1501.00855: real q to curvature link is only conjectured there. 2211.10702 and 2103.01105: different q regime or classical.
- **Number-theory / Hecke group:** 9804099 (Cherednik): q-zeta/Gamma continuation for 0 < q < 1; q0 about 1.11 maps to q = 1/q0 about 0.9009 (a about 9.58), inside its numerical range (a <= 25), but q -> 1/q is not an analytic continuation across |q| = 1. Lead for the q-Gamma item only. 9803114 (Blanchet): [n] invertible for n < N+K (Lemma 2.1), exact cyclotomic boundary; check whether convention D y_(1^3) = 0 matches v = s^-2 is untested. Lead for cyclotomic boundary / level-rank. Connes-Consani papers and 2606.09096: none; Hatcher: background (Seifert pieces have volume 0).

Next steps unchanged: T1 (triangle level) owned by the part 3 thread, T2 by the edge-share thread, T5 deferred.
