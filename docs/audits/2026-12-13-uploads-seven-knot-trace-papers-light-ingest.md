# Seven uploads (knot polynomials and trace monoids): light ingest (2026-12-13)

Owner rule 2026-12-04: light ingest (bibliography entry with an ACCESS line, no PDF in `library/`) unless one result is relied on. Scope (a): a verdict says what a paper offers to open work, not that anything is excluded. Nothing is wired; no model number changed. arXiv licences of the uploaded copies were not checked; venue fields marked UNVERIFIED in each entry were not confirmed. Tracking issue: litlfred/qou#14209.

| Upload | Paper | Held before? | Action |
|---|---|---|---|
| seifertcircles.pdf | Morton, Seifert circles and knot polynomials, Math. Proc. Camb. Phil. Soc. 99 (1986) 107-109 | yes, `morton1986` | none |
| 1104115581.pdf | Alvarez-Gaumé, Moore, Vafa, Theta functions, modular invariance, and strings, CMP 106 (1986) 1-40 | yes, `alvarez-gaume-moore-vafa1986` and `library/alvarez-gaume-moore-vafa-1986-theta-functions-modular-invari` | none |
| final.pdf | Diekert, Métivier, Partial commutation and traces, Handbook of Formal Languages 3 (1997) | no | new `diekert-metivier1997` |
| 2306.16341v1 | Earnshaw, Sobociński, String Diagrammatic Trace Theory, MFCS 2023 (LIPIcs, open access) | no | new `earnshaw-sobocinski2023` |
| 2111.00507v6 | Abbes, Introduction to probabilistic concurrent systems, Fund. Inform. 187 (2022) 71-102 | no | new `abbes2022` |
| 1308.1250v1 | González-Meneses, Manchón, Closures of positive braids and the Morton-Franks-Williams inequality | no | new `gonzalez-meneses-manchon2013` |
| 0608765v1 | Brittenham, Jensen, Canonical genus and the Whitehead doubles of pretzel knots | no | new `brittenham-jensen2006` |

Franks-Williams 1987 (`franks1987`) is already held and was not among the uploads. Searched: `folio/references/` by title, surname and arXiv number; `library/` directory names.

## Usefulness to open work (verdicts)

| Open item | Paper | What it offers |
|---|---|---|
| N26 MFW trace-degree bound in the Hecke tower (bean qou-7lyl; step 2 bound proved in `MFWBraidedTraceDegree.lean`, step 3 equality open) | Morton 1986 | The original diagram form: for any diagram D, w(D) - s(D) + 1 <= v-degree span endpoints <= w(D) + s(D) - 1, with s(D) the number of Seifert circles; the braid-index and exponent-sum bounds are the closed-braid special case. Primary citation for the bound. |
| N26 step 3, equality on homogeneous/positive words | González-Meneses, Manchón | Thm 2 (Kálmán): simple (positive permutation) braids are an orthonormal basis for the Hecke-algebra inner product; MFW is sharp on simple braids. Thm 3 and Cor. 5-7: MFW strict on a closed positive braid exactly when a simple resolution tree has a leaf with fewer strands (stated precisely in the paper). Thm 9: the positive 3-strand words with braid index 3. This is the literature answer to the equality question; it is stated for positive words, which is narrower than "homogeneous". |
| Same | Brittenham, Jensen | A worked use of Morton's inequality as a lower bound on Seifert circles (canonical genus of Whitehead doubles = c(K) for alternating pretzels). Example only. |
| Aether / QU presheaf on a trace monoid, general non-commuting case (PR 14117: commuting-event case proved) | Diekert, Métivier | Prop. 2.1 Projection Lemma: a trace is determined by its projections to the cliques of the dependence alphabet (trace monoid embeds in a product of free monoids). Prop. 2.2 Levi's Lemma; Prop. 2.3 Levi plus a positive weight characterises free partially commutative monoids; Prop. 2.5 unique Foata normal form; Sec. 2.5 Möbius functions. The Projection Lemma is the natural tool for gluing traces along a cover by cliques. |
| Same; braided-monoidal axis of the structural-gap synthesis (PR 14200) | Earnshaw, Sobociński | Mazurkiewicz trace languages = symmetric monoidal languages over monoidal distributed alphabets: traces are string diagrams in a free symmetric monoidal category. Gives the monoidal-category reading of the trace monoid that the presheaf work assumes informally. Symmetric, not braided. |
| Same; canonical state or measure on executions | Abbes | Irreducible deterministic concurrent systems have a unique probabilistic dynamics, built from the Möbius polynomial and Cartier-Foata normal form. A candidate canonical measure on trace-monoid histories; not compared with any QOU state. |
| alpha-em Quillen-curvature probes | Alvarez-Gaumé, Moore, Vafa | Already held and cited; no new action. |
