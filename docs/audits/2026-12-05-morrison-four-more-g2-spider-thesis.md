# Morrison papers, second batch: 0907.0256, 0704.1503, 1004.0665, 1710.07362

Follow-up to `2026-12-05-morrison-planar-algebra-groebner-assessment.md` (PR 12219, issue 12212). Literature first; scope (a) throughout, no QOU number moves.

## 1. Ingest (light, owner rule 2026-12-04)

No PDFs in `library/`. arXiv and Crossref are blocked here, so venue, volume, pages and DOI are UNVERIFIED. Each new file is also in `ORDER` in `folio/schema/references.ts`; the module loads (1906 entries, all four ids resolve).

| arXiv | Entry | Reading depth |
|---|---|---|
| 0907.0256 | `morrison2009-g2-surjects` | **full** (7 pages) |
| 0704.1503 | `morrison2007-thesis` | summary, Chapters 1 and 5 conjecture, relation families, related-work list; proofs in Chapters 4 and 5.7 not checked line by line |
| 1004.0665 | `calegari-morrison-snyder2011` | abstract, introduction, main theorems only; the S5 thread reads it for the Galois question |
| 1710.07362 | `edie-michell-morrison2017` | abstract, classification section, Galois-orbit statements; same, with the S5 thread |

No duplicates in `library/`, `qou-private/library/` or `folio/references/`.

## 2. 0907.0256, the braid group surjects onto G2 tensor space

* **Statement.** For `V` the 7-dimensional `U_q(g2)` module, `A B_n -> End(V^{otimes n})` is onto (Lehrer-Zhang; this note gives a diagrammatic proof).
* **Method.** Uses Kuperberg's G2 spider: Theorem 1.1 (web basis: loop-free trivalent diagrams whose internal faces all have at least 6 edges) and Theorem 1.2 (equivalence with `Rep'(G2)` as braided categories), both cited, not reproved. Then (i) a commutation lemma, (ii) a computer check that the braid group hits a finite list of small graphs (a basis of 35 braids for `End V^{otimes 3}` found with a Mathematica package), (iii) induction on the number of vertices using Euler measure: a connected component with at least two vertices has a face touching 2 or 3 boundary edges (`b2/3 + b3/6 >= 1`), so a bigon or triangle attaches at the top or bottom and is a Laurent polynomial in a positive crossing.
* **Rewriting reading.** The web basis theorem is a normal-form theorem: every diagram reduces to loop-free diagrams with faces of at least 6 edges. That is the shape of a terminating reduction system (small faces are rewritten). The note's own induction is a *discrete curvature* argument, not a diamond-lemma one. A Groebner-style route to surjectivity would need the reduction system's confluence (this is Kuperberg's theorem) and would still need the finite base-case check; I judge it **not shorter** than 7 pages. Verdict: **plausible** and Lean-friendly for the induction step, with the 35-braid base case staying a computer check.
* **QOU relevance.** None found. It matters only if a QOU strand carried the G2 7-dimensional module, and nothing in the corpus does (I did not grep exhaustively). Open question 1 of the note (does the spider at a root of unity equal tilting modules) is not a QOU question.

## 3. 0704.1503, Kim Morrison's thesis on U_q(sl_n)

* **Content.** Free pivotal category `Piv_n` of trivalent graphs with tags; a functor to `Rep U_q(sl_n)` on fundamental representations (full, by quantum Schur-Weyl duality, Section 3.5). To find the kernel, a *branching functor* `dGT: Piv_n -> Mat(Piv_{n-1})` (restriction to `U_q(sl_{n-1})`) reduces kernel membership to the case below it. Three relation families lie in the kernel: **I = H** (6-j symbols), **square-switch**, **Kekule**. **Conjecture 5.5:** these generate the kernel; evidence: true for at most four boundary points, true for one polygonal face, and computer search for `n` up to 8 or 9 found nothing new on two adjacent hexagons. The abstract of `cautis-kamnitzer-morrison2014` says it affirms this conjecture; not rechecked here.
* **Rewriting reading.** The thesis does **not** claim a confluent rewriting system for `n >= 4`. The kernel is detected by linear algebra on representation matrices, then proved complete (later) by skew Howe duality. For `n = 2` (Temperley-Lieb) and `n = 3` (Kuperberg) a reduction exists; for general `n` its confluence would be new. Verdict: **no** for `n >= 4`, and a Groebner recovery would not be shorter.
* **QOU relevance.** The relations give a diagrammatic calculus for `Rep U_q(sl_4)`, which is the group named in the Hecke full twist and `U_q(su4)` Casimir gap. A diagram evaluation can compute a trace on webs; the Casimir and twist are scalars on irreducible blocks (standard, already in the corpus). No new binding term follows. The corpus is at real `q_0 > 1`, the thesis at generic `q` and roots of unity: **analogy** for any numerical use.

## 4. 1004.0665 and 1710.07362 (for the S5 Galois question)

Light read only, to leave the detailed reading to the S5 thread (message sent there).

* **1004.0665.** Dimensions of objects in fusion categories are cyclotomic integers. Theorem 1.0.1: the only Frobenius-Perron dimensions in `(2, 76/33]` are `(7+sqrt3)/2` (about 2.1889), `sqrt5`, `1+2cos(2pi/7)` (about 2.2470), `2cos(pi/20)+2cos(9pi/20)` (about 2.2882, which the paper also writes as a nested radical) and `(1+sqrt13)/2` (about 2.3028). Method: Cassels-type small-norm analysis in `Q(zeta_N)` with `N = 420`. A constraint on dimensions of objects in categories at roots of unity, not on a real `q_0`.
* **1710.07362.** Categories with `A_{k+1}` fusion rules: monoidal ones are `C_{k,m}`, `m` in `Z/(k+2)` coprime to `k+2`, minimal field `Q(q)`, `q = exp(m pi i/(k+2))`; `q + q^{-1}` is a complete invariant; Galois orbits are listed (two for odd `k`, one for even `k` in the monoidal case). This is the exact statement that the Galois conjugates of a Temperley-Lieb/Jones-Wenzl category are the other admissible `q`. For QOU it is **analogy**: `q_0` is real and above 1, so no root-of-unity Galois orbit applies to it.

## 5. Update to the Groebner table of PR 12219

Add two rows. 0907.0256: **plausible** (uses a normal-form theorem, curvature induction, finite computer base case; not shorter). 0704.1503: **no** (kernel by branching and linear algebra, completeness conjectural at the time, later by other means).

## 6. Not done

No computation was run.
