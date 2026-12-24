# Strand tracking, the braided structure of (C, τ), and laws from braided structure: literature survey

Issue #11236. Owner chose (2026-12-04, decision card): this audit doc plus 13 reference entries, then Lean targets B3 and A4. Literature first; no content block changes.

Thread "Find literature on strand-tracking under braids", 2026-12-04. Literature first, no content changed.
Labels: **Derived** = proved in the corpus (Lean, sorry-free). **Present** = the literature is already cited/used.
**Candidate** = a cited theorem that would give a new Lean statement or computation; not done. **Reading** = interpretive only.
No physics claim below is new; nothing here enters a formal proof as a measured value.

## 0. Short answers

- **Yang–Baxter from physics?** No. It is Derived from the hexagon axioms (`QuasiYangBaxterFromHexagon.lean`,
  `quasiYBE_of_hexagon`; Mathlib `BraidedCategory.yang_baxter`), and in `HeckeCat` it is input through the
  presentation (`gen_braid`). The physical reading (three-body S-matrix factorisation, pairwise vortex
  reconnection) is a Reading in `two-particle-sufficiency.md`. No observable tests it.
- **What is (C, U)?** Read here as the quantum universe (C, A, τ) of `def:quantum-universe`, with U = τ the fibre
  (forgetful) functor, C = Rep(SU_q(2)). If you meant something else, say so.
- **Is it braided monoidal?** C: braided is an *axiom* (`QuantumUniverse.braidedInst`,
  `QOU/Core/CategoricalFoundations.lean:~265`), plus a balancing twist. There is no Lean instance for
  Rep(SU_q(2)) itself. Proved braided instances: `HeckeCat R q` (strict associator, hexagons proved),
  Drinfeld `D_ℏ` (KZ associator, hexagons proved, ℏ transcendental), and three model witnesses
  (`FrobeniusHopfNilpotentAndNonFieldModel`, `QFaithfulObservableUniverseWitness` `CartanCat`,
  `ChenMultiplicativeIntegralBridge` `FinMatObj`).
  τ: monoidal, faithful, linear; **not braided**, and it cannot be unless C is symmetric (item B1).
- **Braided vs associativity.** Different structures, linked by the hexagons. `HeckeCat`: associator trivial
  (`isoOfStrandsEq`), braiding non-trivial. `D_ℏ`: both non-trivial.

## A. Strand tracking: what the literature systematises

| # | Literature (exact citation) | Status in corpus | QOU objects it touches | What it would enable | Label |
|---|---|---|---|---|---|
| A1 | Okounkov–Vershik, *A new approach to representation theory of symmetric groups*, Selecta Math. 2 (1996) 581–605; Ram, *Seminormal representations of Weyl groups and Iwahori–Hecke algebras*, Proc. LMS 75 (1997) 99–133; Isaev–Ogievetsky (2005); Mathas, *Iwahori–Hecke algebras and Schur algebras of the symmetric group*, AMS ULS 15 (1999) | **Present, heavily**: `QJucysMurphyEigen`, `SeminormalRep`, `OVBaseSeminormalVector`, `SYTBranchingRule`, `GeneralNJucysMurphyAndBernsteinCenter` | Gelfand–Tsetlin basis = Bratteli path = standard tableau. "Which strand lit up" at step k = the box added, read off by the content c(k) | The Hecke JM element L_k = σ_{k−1}⋯σ₁σ₁⋯σ_{k−1} is the pure braid that loops strand k round strands 1..k−1, and it acts on the GT vector by q^{2c(k)} (Ram 1997; Mathas 1999 Ch. 3). Rewriting the pure-braid parts of nucleon and bond words as JM products turns their traces into content sums. **Check first** that `QJucysMurphyEigen` already states the loop form. | Present / Candidate |
| A2 | Burau; Gassner (Birman, *Braids, Links and Mapping Class Groups*, Ann. Math. Stud. 82, 1974); Jones, Ann. Math. 126 (1987) 335–388 (reduced Burau = Hecke hook rep) | **Present**: `QOU/Observations/LeptonColouredBurau.lean` (one colour t_i per component, Torres) | One variable per strand or component = per-strand label tracking before any trace | Extend the coloured Burau to the nucleon words (three components) and to the bond letters: the multivariable Alexander polynomial says which components are coupled, as it did for e/μ/τ | Candidate |
| A3 | Lawrence, *Homological representations of the Hecke algebra*, CMP 135 (1990) 141–191; Krammer, *Braid groups are linear*, Ann. Math. 155 (2002) 131–156; Bigelow, JAMS 14 (2001) 471–486 | **Absent** (Bigelow cited; Lawrence, Krammer not) | Tracks *pairs* of points (forks), so it sees two-strand data that the Burau (one-point) rep loses; faithful on B_n | A pair-label representation for G5 exchange and bond letters. Lean cost is high (homology of configuration spaces); start with the explicit Krammer matrices on B₃. | Candidate (low priority) |
| A4 | Milnor, *Link groups*, Ann. Math. 59 (1954) 177–195; Milnor, *Isotopy of links* (1957); Habegger–Lin, *The classification of links up to link-homotopy*, JAMS 3 (1990) 389–419; Kohno, CMP/Contemp. Math. on pure braids and KZ (cited as kohno1987) | **Present in part**: Milnor (9 files), Magnus/Chen (`MagnusChenAndAssociatorConjugation.lean`), `BorromeanBrunnianMarkovClosure.lean` | Pure braid → Magnus expansion → Milnor μ̄: μ̄(ij) = pairwise linking, μ̄(123) = the triple invariant that no pairwise count sees | A finite Lean computation: μ̄(123) of β_Bor = (σ₀σ₁⁻¹)³ via the Magnus expansion over ℤ. This is the exact statement behind "Part 3" of `two-particle-sufficiency` (some interactions are genuinely three-strand). | **Derived** (2026-12-04): `HeckeTemperleyLieb/BorromeanMilnorTriple.lean` — all six linking coefficients 0, μ(120)=μ(201)=μ(012)=1 (μ̄(123)=1), sorry-free |
| A5 | Kashiwara, Duke 63 (1991) 465–516 (crystal bases) | **Present, heavily**; PROBE-4 prunes the KL/crystal route for the Δ_λ *sign* | At q→0 the tensor-product rule is bracket matching: it says exactly which strand an operator f̃_i acts on | Useful as the q = 0 skeleton of A1; does **not** reopen the pruned sign route | Present |
| A6 | Goodman–de la Harpe–Jones, *Coxeter Graphs and Towers of Algebras*, MSRI Publ. 14 (1989); Ocneanu path algebras; Jones (1983) | **Present** (Bratteli 184 files, Ocneanu weight branching) | Bratteli diagram of the H_n tower = all strand-addition histories | Nothing new beyond A1 | Present |
| A7 | Cautis–Kamnitzer–Morrison, *Webs and quantum skew Howe duality*, Math. Ann. 360 (2014) 351–390; Kuperberg, *Spiders for rank 2 Lie algebras*, CMP 180 (1996) 109–151 | **Present as citations** (8 files), not used as a tool | Ladder webs: E_i, F_i of U_q(gl_m) move a label from one vertical strand to its neighbour. This is the literal "label lights up on a strand" calculus. For sl₂ it reduces to Temperley–Lieb | Write nucleon and bond words as ladder webs. Skew Howe then gives a presentation-level dictionary between moving labels and the Hecke/TL generators already in Lean. | Candidate (best fit to the question) |
| A8 | Jimbo, LMP 11 (1986) 247–252 (quantum Schur–Weyl) | **Present** (92 files) | V^{⊗n} commutant = H_n(q) | The bridge for B4 below | Present |
| A9 | Faddeev, *How algebraic Bethe ansatz works for integrable model* (Les Houches 1995, hep-th/9605187); Pasquier–Saleur, Nucl. Phys. B 330 (1990) 523–556 | XXZ = TL proved (`QOU.Confinement.TLIsXXZChain`); Bethe/QISM **absent** | R-matrix as transfer matrix; strand = spin site | Already surveyed in "Survey discrete-physics literature" (PR 11036): binding ratios were a scope-(a) negative. **Nothing new here.** | Present (done) |
| A10 | Colour-ordered amplitudes: Del Duca–Dixon–Maltoni, Nucl. Phys. B 571 (2000) 51–70; Kleiss–Kuijf, Nucl. Phys. B 312 (1989) 616; Bern–Carrasco–Johansson, PRD 78 (2008) 085011 | **Absent** | Colour factors in the trace basis are permutations of strands, so the bookkeeping is Schur–Weyl (A8) | **Not applicable** to formal math: these are relations among gauge-theory amplitudes, and QOU has no amplitudes. At most a Reading for the colour-flow pictures. | Reading only |

## B. Braided-category results not yet used

| # | Result (exact citation) | Status | Maps to | What it enables | Label |
|---|---|---|---|---|---|
| B1 | A faithful **braided** monoidal functor into a symmetric category forces c_{Y,X}∘c_{X,Y} = id (elementary; symmetric Tannakian setting: Deligne, *Catégories tannakiennes*, 1990) | Not stated | τ : C → R-Mod in `QuantumUniverse` | A short sorry-free lemma: if τ were braided, C would be symmetric (q = 1 boundary). This records *why* τ is only monoidal. | Candidate (elementary) |
| B2 | Majid, *Foundations of Quantum Group Theory*, CUP 1995, Ch. 9 (reconstruction): braided C + fibre functor gives a **coquasitriangular** Hopf algebra | majid1995 cited 3× | A = O_q(SU(2)) and the braiding of C | Shows the Frobenius–Hopf object and the braiding are not independent data: the universal R-form on A *is* the braiding. Lean: needs reconstruction, which Mathlib lacks, so state it as a cited conditional class. | Candidate (conditional) |
| B3 | Joyal–Street, *Braided tensor categories*, Adv. Math. 102 (1993) 20–78: the braid category is the **free braided monoidal category on one object**; coherence (every braided monoidal category is equivalent to a strict one) | joyal1993 cited 5× | `HeckeCat`, `D_ℏ`, every strand word | A braided functor from the braid groupoid to `HeckeCat` (and to `D_ℏ`) sending ⟨1⟩ to the generator. Then any strand-tracking identity proved once in the braid groupoid holds in every braided C. The permutation functor B → S is the universal "which strand ends where". | **Derived, three-strand case** (2026-12-04): `HeckeTemperleyLieb/BraidedStrandAction.lean` — `braidPerm` (general n), `borromean_isPure`, `braidAut3` in any braided C, instantiated on `HeckeCat`. General-n freeness not proved |
| B4 | Drinfeld, quasi-Hopf algebras (1990/91); Kohno (1987): **Drinfeld–Kohno**, KZ monodromy = U_q braid action | Cited (drinfeld1990 23×, kohno1987 48×), not in Lean as an equivalence | `D_ℏ` vs `HeckeCat` / TL on V^{⊗n} | A braided functor from the TL quotient of `HeckeCat` to the V^{⊗n} part of `D_ℏ`, via Jimbo (A8). Ties the two proved braided instances together. | Candidate |
| B5 | Shum, *Tortile tensor categories*, JPAA 93 (1994) 57–110: framed tangles form the **free ribbon category** on one object | **Absent** | `MathlibExt/Ribbon.lean` (`BalancedCategory`, `RibbonCategory`), framing remark in `QuantumUniverse` | Makes "tr_M is a framed invariant and the twist corrects framing" a consequence of a universal property, not a remark | Candidate |
| B6 | Kazhdan–Wenzl, *Reconstructing monoidal categories*, Adv. Soviet Math. 16 (1993) 111–136: a monoidal category with sl_N fusion rules is Rep U_q(sl_N) twisted by a cocycle | Cited 2× (surreals appendix) | The docstring claim that q is *read off* the structure (`balancedInst`) | The literature behind "q is determined by C", up to the finite ambiguity KW records. **Check** that the N = 2 case is covered as stated before citing it for SU_q(2). | Candidate (citation) |
| B7 | Drinfeld centre Z(C), modular when C is fusion: Müger, JPAA 180 (2003) 159–219; EGNO, *Tensor Categories*, AMS Surveys 205 (2015) | **Absent** (mueger2001, egno2015 in refs) | Any monoidal C gives a braided Z(C) | At generic q, C is not fusion, so the modular statements do not apply. Matches the existing `tv-rt-string-net-root-of-unity-only` boundary. **Low value.** | Not applicable at generic q |
| B8 | Reshetikhin–Turaev, CMP 127 (1990) 1–26; Turaev, *Quantum Invariants* (1994) | Present (26 files) | Ribbon functor from tangles to C | Combined with B3/B5, gives the knot invariants as functor values rather than trace formulas | Present |

## C. Recommended order (my judgement, not a finding)

1. **B3**: Joyal–Street universal braided functor into `HeckeCat`. This is the structural home for every "which strand" result.
2. **A4**: μ̄(123) of β_Bor by the Magnus expansion. Cheap and finite, and it pins the genuinely three-strand part of the Borromean word.
3. **A7**: ladder-web form of the nucleon and bond words, the closest literature match to "labels lighting up on strands".
4. **B1**: the short lemma that τ cannot be braided.
5. Then B4, B5, A2, B2, B6. A3, A10 and B7 are low value or not applicable.

## D. References to ingest (not yet in `folio/references/`)

Lawrence 1990 (CMP 135:141–191); Krammer 2002 (Ann. Math. 155:131–156); Habegger–Lin 1990 (JAMS 3:389–419);
Shum 1994 (JPAA 93:57–110); Müger 2003 (JPAA 180:159–219); Pasquier–Saleur 1990 (Nucl. Phys. B 330:523–556);
Faddeev 1996 (hep-th/9605187); Del Duca–Dixon–Maltoni 2000 (Nucl. Phys. B 571:51–70, hep-ph/9910563);
Goodman–de la Harpe–Jones 1989. Ingested in the PR that adds this doc (13 entries, incl. the §E list below).
Kleiss–Kuijf and BCJ are not recommended for ingestion (A10).

Sources checked online: Lawrence 1990 (projecteuclid CMP 135(1)); Krammer 2002 (annals.math.princeton.edu/2002/155-1/p03);
Habegger–Lin (ams.org JAMS 1990-03-02); Del Duca–Dixon–Maltoni (arXiv hep-ph/9910563); Pasquier–Saleur (scilit).
Shum 1994 was not located online in this pass; its volume and pages are from memory, so **verify before ingestion**.

## E. Deriving physical laws from braided structure: precedents and the QOU analogue

The question is the reverse direction: can structural laws of the framework (hexagons, Hecke relation,
associator/KZ, Markov invariance, ribbon twist) be used to *derive* physical laws, the way Yang–Baxter
underlies integrability? In every precedent below, the categorical law gives the **form** of a physical law,
and a physical identification supplies its **meaning**. That identification is always extra input.

| # | Precedent (citation) | Law obtained | What a QOU analogue must derive | Corpus has | Label |
|---|---|---|---|---|---|
| E1 | Yang, PRL 19 (1967) 1312; Baxter, Ann. Phys. 70 (1972) 193; Zamolodchikov–Zamolodchikov, Ann. Phys. 120 (1979) 253; Faddeev, hep-th/9605187 | Factorised scattering: the n-body S-matrix is a product of two-body ones, with no particle production; the Zamolodchikov–Faddeev algebra | A spectral-parameter R(u) satisfying Yang–Baxter, plus an identification of u with rapidity | Constant Yang–Baxter (Derived, §0). Spectral R(u): Baxterisation is mentioned only in `lie-transfer-integrated.md`; there is no Lean statement | **Candidate**: Lean that the Hecke Baxterisation R(u) satisfies the spectral YBE (Jimbo 1986; Jones's Baxterisation). That is pure algebra. Calling u a rapidity is a **Reading**. |
| E2 | Witten, CMP 121 (1989) 351–399 | Wilson-loop expectations in Chern–Simons theory equal the Jones polynomial | The QOU observable built from tr_M is a knot invariant | Markov-trace invariance and `J_K(q) = tr_M` (Derived); Chern–Simons cited (12 Lean files) | Present. The physics law (Chern–Simons dynamics) is not derived; it is cited. |
| E3 | Reshetikhin–Turaev 1990/91; Turaev–Viro, Topology 31 (1992) 865–902; Moore–Seiberg, CMP 123 (1989) 177–254 | TQFT axioms, Verlinde formula, the polynomial equations of RCFT | A modular (fusion) category | Root-of-unity only (`tv-rt-string-net-root-of-unity-only`). At generic q, C is not fusion | **Not available** at the substrate q₀ (B7) |
| E4 | Kitaev, Ann. Phys. 321 (2006) 2–111 | Anyon models = braided fusion categories; topological spin θ_a fixes exchange statistics | The balancing axiom c_{X,X}² ↔ θ_{X⊗X}θ_X⁻² | `BalancedCategory`, `RibbonCategory` (`MathlibExt/Ribbon.lean`, sorry-free classes) | **Candidate**: "statistics phase determined by the twist" is a one-line consequence of the balanced axioms, so it is Derived once stated. Reading it as physical spin–statistics needs the input θ_X = e^{2πis}. |
| E5 | Doplicher–Haag–Roberts, CMP 23 (1971) 199; Doplicher–Roberts, Invent. Math. 98 (1989) 157–218; Fröhlich–Gabbiani, Rev. Math. Phys. 2 (1990) 251 | Superselection sectors form a symmetric category in ≥ 3+1 dimensions, which reconstructs the **gauge group**. Braided statistics only in ≤ 2+1 dimensions | The gauge group as Aut⊗(τ) | `QuantumUniverse.gaugeGroup = Aut⊗(τ)` (Lean). The intro (`intro-particles-as-knots.md` l.50–55) already states the 2+1 restriction | **Tension to keep visible**: in 3+1 local QFT, sector statistics are symmetric, so QOU's non-symmetric braiding cannot be read as particle exchange statistics in spacetime. It needs another reading (worldline/aether exchange). That is a **Reading**, and the corpus already flags it. |
| E6 | Centres of Hecke algebras: symmetric polynomials in JM elements (Dipper–James conjecture, Francis–Graham, J. Algebra 306 (2006)) | Central elements commute with every braid word, so they are conserved under all strand operations | A complete list of conserved quantities for strand operations | `GeneralNJucysMurphyAndBernsteinCenter.lean`; Wedderburn blocks λ (Derived) | **Candidate, realistic**: "the block label λ and every symmetric function of JM contents are invariant under every word" is a conservation law in algebraic form, and it is Derived. Calling it charge conservation is a Reading. |
| E7 | Branching / selection rules (Okounkov–Vershik; Mathas 1999) | Adding a strand moves λ to λ + box only | Selection rules for strand-adding operations | `SYTBranchingRule`, `Mathas37TranspositionSelectionRule.lean` (Derived) | Present. This is the cleanest "law" the corpus already derives. |
| E8 | Joyal–Street (1993) | Any interaction among n strands is a word in pairwise crossings, independent of how it is drawn | Pairwise sufficiency | `two-particle-sufficiency.md` (Parts 1–3) | Present (Derived structurally); the three-body remainder is A4 (Milnor μ̄(123)). |

**Realistic next targets** (all pure algebra, no empirical input):
1. E6: conservation of λ and of JM symmetric functions under every word (largely Derived; gather it as one theorem).
2. E4: twist determines the exchange phase, from the balanced axioms.
3. E1: spectral Yang–Baxter for the Hecke Baxterisation.
4. A4: μ̄(123) for β_Bor, the genuinely three-body piece that pairwise factorisation leaves.

**Not derivable without extra physical input:** numerical masses and couplings (CAL-1/2/3 only); which knot is which
particle; spacetime dimension; the meaning of u as rapidity or of θ as spin. And by E5, any claim that QOU braiding *is*
spacetime exchange statistics in 3+1 dimensions conflicts with Doplicher–Roberts unless it is read differently.
Empirical comparisons stay at the comparison boundary, never inside these proofs.

Additional citations for §E (verify before ingestion): Yang 1967, Baxter 1972, Zamolodchikov–Zamolodchikov 1979,
Francis–Graham 2006 and Jones's Baxterisation paper are not in `folio/references/`; the others are.
