# Morrison papers: light ingest, and are the planar-algebra methods Groebner-style?

Issue #12212. 2026-12-05. Literature first; nothing here is a derivation, and no QOU number moves.

## 0. Answer in five lines

1. **Planar (graph) algebra papers are not Groebner-basis arguments, but half of each is rewriting.** Each gives a presentation (generators and relations) and an *evaluation algorithm*, which is a terminating rewriting system. That is the "termination" half of Bergman's diamond lemma. The other half, "confluence" (every overlap resolves), is the actual theorem in these papers (existence of the planar algebra, `dim P0 = 1`, positivity) and they prove it by embedding into a graph planar algebra or by constructing a model, not by checking overlaps.
2. **The classification papers (index at most 5 1/4, 6 1/5) are not algebra-first at all.** They are principal-graph enumeration (the "odometer") with obstruction theorems, plus case-by-case equation solving. One paper says it outright (1302.5148, line 142): "Groebner basis algorithms, unsupervised, can not draw the necessary conclusions."
3. **Where Groebner/diamond-lemma recovery is easy:** skein parts with a finite presentation and finitely many overlaps, namely Temperley-Lieb, Hecke, Kauffman/Dubrovnik (BMW), and Kuperberg's SL3 spider. Those are known classical results, not results of these papers.
4. **Shorter proofs?** Only there (see Section 3 column "Shorter?"). For the main theorems of the Morrison papers, a Groebner-style recovery would not be shorter, because the hard content is existence and positivity, or a graph search.
5. **My reading of "cleaner or craft algebra" is "planar graph algebra"** (the owner confirmed it was a voice-recognition slip, 21:51Z). Clifford and Kauffman-bracket readings are dropped.

Depth of reading, stated plainly: abstracts, introductions and the passages quoted below were read in the PDF text; I did not check proofs line by line. Per-paper "what it gives" is from those passages. Verdicts in Section 3 are **my judgement from what the papers say, not a measured recovery**: I ran no Groebner computation.

## 1. Light ingest

Rule: owner 2026-12-04, "Light ingest unless a particular result then snapshot". No PDFs placed in `library/`. arXiv and Crossref are blocked in this container, so journal, volume, pages and DOI are **UNVERIFIED** in every note (recalled venues are marked as recalled). Each new file under `folio/references/` is also listed in `ORDER` in `folio/schema/references.ts`; the module loads (1900 entries at this commit).

| arXiv | Entry | State |
|---|---|---|
| 1701.00567 | `morrison-penneys2017` | already ingested (crawler thread) |
| 2101.02602 | `buzzard-hughes-lau-livingston-mir-morrison2022` | already ingested (crawler thread) |
| 2108.06561 | `chen-mcphail-snyder-morrison-snyder2021` | already ingested (crawler thread) |
| 1002.0168 | `morrison-snyder2012` | already present, library stub `arxiv-1002.0168v2` |
| 1210.6437 | `cautis-kamnitzer-morrison2014` | already present |
| math/0701339 | `clark-morrison-walker2009` | **new** |
| 0909.4099 | `bigelow-morrison-peters-snyder2012` | **new** |
| 1003.0022 | `morrison-peters-snyder2011-knot-identities` | **new** (not the same as `morrison-peters-snyder2017`, trivalent categories) |
| 1108.5386 | `morrison-walker2011-blob` | **new** |
| 1208.3637 | `morrison-penneys2015-spoke` | **new** |
| 1302.5148 | `morrison2013-obstruction` | **new** |
| 1310.8566 | `liu-morrison-penneys2015-1st` | **new** |
| 1404.3955 | `morrison-walker2014-haagerup-centre` | **new** |
| 1406.2389 | `izumi-morrison-penneys-peters-snyder2015` | **new** |
| 1509.00038 | `afzaly-morrison-penneys2015` | **new** |
| 1606.07165 | `gannon-morrison2016` | **new** |
| 1808.05060 | `gruen-morrison2018` | **new** |
| 1809.09782 | `morrison-penneys-plavnik2018` | **new** |

Not in the upload set: **1004.0665** (the coordinator's list names it "fusion category rank and cyclotomic integers"). I could not verify what that arXiv number is, so it is not ingested. No duplicates were found among the 18 in `library/` or `qou-private/library/` other than the stub for 1002.0168.

## 2. What the planar-algebra papers literally do

* **0909.4099 (extended Haagerup).** Presentation: one generator `S` (a `(4k+4)`-box) with relations (1) to (5) (two of them "braiding substitutes"). Evaluation algorithm (Section 4, Lemma 4.2 and its proof): pull each copy of `S` to the top edge along a geodesic; each step replaces it by a linear combination of at most three copies at smaller distance; **termination measure: the sum over generators of `4^(distance to top)`**. That is a terminating rewriting system, but with a custom measure and with intermediate diagrams that grow (the paper says so). Then `dim P0 = 1` is shown by a combinatorial argument on the resulting "jellyfish form". Existence and positivity are shown by building `S` inside a graph planar algebra (Section 6 describes the generator) and showing the relations hold there.
* **1208.3637 (spoke subfactors, jellyfish).** Relations are found by Jones' analysis of quadratic tangles: linear algebra on a finite tangle space, then a "complete set of jellyfish relations" such that repeated application floats every generator to the outer region. Abstract and intro: this automates the construction of 4442, 3333, 3311, 2221; the computer is used "in a much weaker sense" (matrix calculation, formulas entered in Mathematica). Remark in the paper: complete 1-strand sets force spoke graphs, so they cannot reach the Haagerup-type cases that need 2-strand relations.
* **1003.0022 (D2n skein theory).** Skein relations define a ribbon category (Jones, HOMFLYPT, Dubrovnik/Kauffman). Parameter identification is an eigenvalue computation: multiplication by the positive crossing `X` on the 4-boundary-point tangle space; solve for skein parameters from the eigenvalues (Section 3, items (2) to (4)). The coincidences of small modular categories (for example 1/2 D8 with Rep of `sl4` at `s = exp(2 pi i 5/14)`, per the abstract text) are proved by matching fusion and modular data, not by rewriting.
* **1210.6437 (webs, quantum skew Howe).** Generators and relations for the full subcategory of `Rep(SL_n)` on fundamental representations: free spider category modulo a pivotal ideal; relations proved complete via the functor from `U_q(gl_m)` (skew Howe duality), fully faithful, plus a "ladders" surjectivity argument. No rewriting system is claimed.
* **0701339 (Khovanov functoriality).** A cobordism category with local relations; the content is signs and functoriality under movie moves, not normal forms.
* **1302.5148.** Solves polynomial equations in the graph planar algebra; explicitly says a Groebner algorithm unsupervised fails and the order of equations must be chosen by hand.
* **1310.8566, 1406.2389, 1509.00038.** Classification by the principal graph odometer (Mathematica, Scala), triple point obstruction, then uniqueness of the planar algebra by equations.
* **1404.3955, 1606.07165, 1808.05060.** Fusion-ring and modular-data computations: induction/restriction matrices from the fusion ring and dimensions; `S`, `T` from `SL(2,Z)` representation theory (Galois unit lemma: `S_{1,s}/S_{11}` is an algebraic unit for all Galois `s`); explicit formula for the modular data of `Z(Vec_G^omega)` with Galois pruning of `S` rows.

## 3. Per-paper verdict: Groebner / rewriting recovery, and is it shorter?

Verdict scale: **easy** (finite presentation, finitely many overlaps, known), **plausible** (a rewriting half exists but the other half needs a model or search), **no**. "Shorter?" compares the paper's argument with a diamond-lemma or Groebner-Shirshov argument, **as my estimate**.

| Paper | Presentation | Terminating rewrite? | Confluence / basis | Where the paper uses something else | Verdict | Shorter? |
|---|---|---|---|---|---|---|
| 0909.4099 | one generator, 5 relations | yes, measure `sum 4^d` (not a monomial order) | not checked by overlaps; replaced by embedding in a graph planar algebra | positivity and existence by model | **plausible** for termination only; **no** for existence | No. Termination is already about one page; an overlap check has infinitely many cases (unbounded strand counts), so it is longer or needs a compactness argument |
| 1208.3637 | generators with 1-strand jellyfish relations | yes, "float to the surface" | relations found by linear algebra on quadratic tangles; completeness is the termination check | Mathematica for matrices | **plausible** | Marginally. Linear algebra is the degenerate Groebner case, so nothing is gained beyond what the paper already automates |
| 1003.0022 | skein relations (Jones, HOMFLYPT, BMW) | yes for the skein part (small crossing resolution) | known: Hecke has a Groebner-Shirshov basis (reduced words), BMW has the Morton-Wassermann basis | modular-category coincidences by fusion and S, T matching | skein half **easy** (classical); coincidence theorems **no** | Skein half: shorter and checkable, but it recovers classical facts. Coincidence half: no |
| 1210.6437 | spider generators, relations (bigon, square, etc.) | not claimed | not known confluent for `n >= 4`; for `n = 3` Kuperberg's reduction (faces of at most 4 sides) is a known confluent system; `n = 2` is Temperley-Lieb | skew Howe duality, faithfulness, ladders | **no** for general `n`; easy for `n = 2, 3` (known) | No. A confluence proof for all `n` would be a new theorem, not a shorter proof |
| 0701339 | cobordism category, local relations | closed-surface evaluation yes (neck cutting) | not the content | sign bookkeeping through movie moves | **no** | No |
| 1108.5386 | n-category axioms, colimits | none | none | homotopy colimits, chain complexes | **no** (wrong kind of statement) | n/a |
| 1302.5148 | polynomial equations in a graph planar algebra | n/a | author states Groebner fails unsupervised | hand-chosen equation order, human-readable form of a computer argument | **no, by the author's own statement** | No; the paper calls its own derivation opaque |
| 1310.8566, 1406.2389, 1509.00038 | enumeration of principal graphs | n/a | n/a | odometer, triple point obstruction, case analysis, Mathematica | **no** for the classification; **plausible** only for the final uniqueness equations | No. The size of the proof is the search, which a Groebner method does not shorten |
| 1002.0168 | generator-relation form of Haagerup categories, field of definition | n/a | n/a | Galois groups of number fields attached to the solutions | **plausible**: elimination ideals give the field | Possibly shorter for the field computation; the existence and classification are cited, not reproved |
| 1404.3955 | fusion ring, dimensions | n/a | n/a | integer constraint search over induction/restriction | **no** (integer search, closer to ILP or SAT) | No |
| 1606.07165 | modular data from `SL(2,Z)` representations | n/a | n/a | representation theory of `SL(2,Z)`, Galois unit lemma | **no** | No |
| 1808.05060 | formula for `Z(Vec_G^omega)` | n/a | n/a | explicit formula plus code | **no** | No |
| 1701.00567, 1809.09782 | enriched-category definitions | n/a | n/a | classification theorems in category theory | **not applicable** | n/a |

**Lean angle.** A diamond-lemma proof for a finite presentation is the most Lean-friendly kind of proof: each critical pair is a finite computation closed by `ring` or `simp`, and the lemma is stated once. For the papers above, the argument that would be formalised is the existence-and-positivity argument, which is long however it is done. I have not checked whether Mathlib has a noncommutative diamond lemma (UNVERIFIED); the corpus already contains Groebner-Shirshov style Lean in the Leitner thesis package (for example `Leitner2005/Thesis/DistPresentation.lean`) and a `skills/local/groebner-basis.md` workflow.

## 4. What it could give QOU

Honest scope: **scope (a)** throughout. Nothing here derives a QOU quantity.

1. **Normal forms for Hecke and TL words (real but small).** `H_n(q)` has a known Groebner-Shirshov basis (reduced words). Under convention D the block `(1^3)` is killed, which is the Temperley-Lieb quotient (the corpus already records this). TL words then have a confluent normal form (Catalan-many diagram basis). Use: canonicalise braid words, so word searches can quotient candidates by equality in the algebra before scoring. This reduces search size; it adds no selection principle.
2. **Markov trace.** A trace defined on normal forms is easy to write; the Markov property is then a check on normal forms. The corpus already proves Markov trace uniqueness on TL. The weight `z_D` is a *free parameter of the trace*, fixed in the corpus by the vanishing of `y_(1^3)`; rewriting does not select it.
3. **Symbol collision to avoid.** In 1003.0022 Section 3 the skein parameter `z` (HOMFLYPT) is `(lambda+mu)/sqrt(-lambda mu)` from the crossing eigenvalues. With QOU's eigenvalues `q` and `-q^{-1}`, `lambda mu = -1`, so this `z` equals `q - q^{-1}`. It is **not** the Markov-trace weight `z_D = q^3/(q^2+1)`. Do not identify them.
4. **Hecke full twist and `U_q(su4)` Casimir.** 1003.0022 states the twist factor `q^{<lambda, lambda+2 rho>}` from the ribbon element (a Casimir statement). That is the standard fact the corpus already uses; it gives no new binding term. The `sl4` coincidence is at a root of unity `s = exp(2 pi i 5/14)`, while QOU's `q_0` is real and greater than 1, so any link is **analogy**.
5. **Galois selection for `q^2` (S5 thread).** 1606.07165 (Galois unit lemma) and 1808.05060 (pruning `S` rows by Galois orbits) are necessary-condition tools on modular data with algebraic entries. They apply to proposed finite modular data, not to a real transcendental or unspecified `q_0`. 1002.0168 shows fusion categories need not be defined over a cyclotomic field, which only says that a root-of-unity `q` is not forced. **Analogy; no selection obtained.**
6. **Braided-enriched categories (1701.00567, 1809.09782).** Classification by braided oplax functors `V -> Z(T)`; no cartesian product; interchange only up to braiding. This is a natural language for "hom objects live in a braided category", compatible in spirit with the corpus note that the observation functor `tau` is monoidal but not braided. **Analogy.** No rule for any gap follows; the crawler thread's verdict on 1701.00567 is the same.
7. **Colimits and the blob complex (1108.5386).** The 0th blob homology is the skein module (a colimit). This is a language bridge for "limits and colimits" in QOU (gluing as colimit), Language-tier only.
8. **Generation labels.** Nothing found. 1310.8566 "braided up to a sign" is an index-6 curiosity, no link.

## 5. Open items (not decisions needed now)

* Whether to commission a measured test of item 1 (does GS normal form shrink a specific word search?). It would be preregistered first; no run has been done.
* 1004.0665 identity unverified; the other thread may know it.
