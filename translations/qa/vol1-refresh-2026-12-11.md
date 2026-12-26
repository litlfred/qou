# Translation QA report: MEQOU Vol I refresh, 2026-12-11

Scope: the four Vol I chapters in `folio/quantum-observable-universe/meqou-volumes.ts`
(`quantum-universes`, `quantum-observable-universes`, `models-of-qous`, `lifting-and-descent`),
into the five non-source UN languages (ar, es, fr, ru, zh; en is the source).
Process: cat-harness `translation-refresh` / `translation-manager` skills.
Status of every catalogue: unofficial, agent translation, `X-Translation-Status: machine-unreviewed`. Nothing is signed off.

## What changed

- Before this refresh the Vol I catalogues held only chapter and section titles (65 strings per locale).
- The templates were re-extracted with `pot-extract` (`extractFromManifest` + `extractMarkdown`, the same functions as the `translation_extract` tool). The earlier title entries that still occur in the chapter manifests were kept.
- 3,677 new strings per locale (about 146,000 English words), so 18,385 new translations in all. 8 obsolete title strings per locale are kept as `#~` entries.
- 8 strings per locale were dropped from the templates: their msgids contain NUL-delimited `MATHn` placeholders, a `pot-extract` bug with a math environment (`\begin{smallmatrix}`/`pmatrix`) nested inside inline math. Those 8 paragraphs stay in English until the extractor is fixed (cat-harness-tools `pipeline/pot-extract.ts`, `cleanMarkdownWithTokens` does not restore an inner MATH token).

## Deterministic gates

| gate | result |
|---|---|
| token fidelity: math spans, `{#anchor}`, `\cite`, `<aN>`, `{codeN}` byte-identical, per entry | 0 problems in all 18,385 entries |
| `translation:status --instance .` | 4,966/4,966 translated in every locale, 0 fuzzy, 0 empty |
| `translation:drift:check --instance .` | 0 catalogues drifted from their template |
| no NUL bytes in any catalogue | pass |

## Blind round trip

Back-translators saw only the target text, keyed by opaque ids. Adjudicators saw only the English source and the back-translation, never the target. Samples are seeded (`vol1-refresh-2026-12-11`, `vol1-refresh-2026-12-11-round2`). Payloads: `translations/qa/roundtrip/<locale>.refresh-2026-12-11.json`.

| locale | round 1 (220): minor / major drift | round 2 re-check of fixed strings: still drifting | round 2 fresh sample: minor / major drift |
|---|---|---|---|
| es | 7 / 0 | 0 of 8 | 3 / 0 of 60 |
| fr | 10 / 0 | 0 of 10 | 2 / 0 of 60 |
| ru | 9 / 2 | 1 of 10 | 5 / 2 of 60 |
| zh | 10 / 1 | 1 of 7 | 2 / 0 of 60 |
| ar | 32 / 9 | 8 of 55 | 10 / 7 of 100 |

Every drift ruling of both rounds was then fixed in the catalogue, and each fixed term was swept across the whole locale by its English source term. The round-2 fixes were not round-tripped a third time.

**Reading the numbers.** es, fr and zh sit at about 3–5% minor drift on a fresh sample, with no major drift. ru is at about 12%, with term-of-art swaps. ar was the weakest: after a full bilingual review of all 11 Arabic chunks and two cross-chunk term unifications, a fresh sample still drifted at 17%, mostly term-of-art near-misses. Expect Arabic to need a person's review before anyone relies on it.

## Addendum: the 16 strings translated after the extractor fix

Eight paragraphs were first left in English. A template-extractor bug left NUL tokens in their msgids: when a math environment (`\begin{smallmatrix}`, `\begin{pmatrix}`) sits inside `$…$`, the inner token was never restored. The fix is in cat-harness-tools PR 2658. Until qou repins to it, these templates were re-extracted locally with the fixed extractor. The same re-extraction also picked up 8 new paragraphs and dropped 3 old ones, because the source changed on main since the first pass (most of them in `adelic-reeb-restricted-product-proof.md`).

All 16 strings were translated into every locale and passed the token-fidelity gate with 0 problems. Every string then went through a blind round trip in every locale (80 pairs; payloads are round 3, kind `addendum-c11`). Results: 70 ok, 8 minor, 2 major.

- **Major, fixed.** In ar, "the standard coproduct" read back as "the standard product". In ru, строгий read back as "strict"; the standard gloss (т. е. инъективный на морфизмах) was added, as in quantum-universes.po.
- **Minor, fixed.** In ar, "tensor automorphism" became تشاكل ذاتي تقابلي.
- **Minor, left as is.** "Squeeze coherence" read back as "compression" or "bracketing" in 5 locales. Each translation reuses the term its catalogue already uses, so it was left consistent.

Segment ids in this report and in the payloads now follow the catalogue order after this re-merge.

## Terminology decisions taken in this refresh (for the owner)

- **ar, "quantum observable universe":** the Arabic glossary gives الكون الكمومي المرصود ("observed"). It read back wrongly every time, so Vol I now uses الكون الكمومي القابل للرصد, matching `ar/introduction.po`. The glossary entry should follow.
- **ar, "bar involution":** the glossary's التفاف الشريط reads as "ribbon involution". Vol I uses التفاف البار (bar).
- **fr, es, ar, "quantum observable universe" word order:** the glossary (followed here) and `introduction.po` disagree. For example fr "univers observable quantique" vs intro "univers quantique observable".
- **es, twist vs torsion:** the noun "twist" is now "giro" throughout and "torsión" is kept for torsion. This is because this paper uses both words side by side.
- **fr, summand:** "terme (de la somme directe)", while "direct summand" stays "facteur direct".
- Others: kite span (fr "span en cerf-volant", es "tramo en cometa", ar "سبان طائرة ورقية"); zh interior product 内乘; ru faithful functor kept as "строгий" with a gloss.

## Source mistakes the translators reported (translated as written, not fixed)

| segment | flagged by | note (first translator's words) |
|---|---|---|
| quantum-universes#277 | ar | quantum-universes#277: ":refterm[fundamental object]{#fundamental-object} $A$" - elsewhere in the chunk the fundamental object is $V$ (e.g. #133, #222) and $A$ is the Frobenius--Hopf aether; the symbol $A$ here looks wrong. Translated as written. **Resolved:** fixed in the source by the owner's decision (math slips PR). |
| quantum-universes#153 | ar, es, ru, zh | quantum-universes#153: "The Frobenius form $\lambda$ satisfies $\mu \circ \Delta = (\Delta \otimes \mathrm{id}) \circ \alpha \circ (\mathrm{id} \otimes \mu)$" - the relation involves $\mu$ and $\Delta$, not $\lambda$, and the two sides have different source/target types ($A \to A$ vs. a map out of $ |
| quantum-universes#395 | ar, ru, zh | quantum-universes#395: source says "coordinate-free substrate"; the project terminology prefers "aether" over "substrate". Translated as it stands (ركيزة), flagged for the author. **Resolved:** the source is fixed in this PR, and the msgid and translations are updated to match. |
| quantum-universes#583 | ar, ru, zh | quantum-universes#583: source says "conflate the substrate with an observer's algebraic ledger"; same "substrate" vs "aether" terminology point. Translated as it stands (الركيزة). **Resolved:** the source is fixed in this PR, and the msgid and translations are updated to match. |
| quantum-observable-universes#240 | ar, es, fr, ru, zh | quantum-observable-universes#240: the phrase "volume constraint" appears twice in a row ("the volume constraint $\epsilon \colon \Lambda^2 V \to \mathbf{1}$ <a0>volume constraint</a0>"), likely a duplicated link label; translated as it stands. **Resolved:** the source is fixed in this PR, and the msgid and translations are updated to match. |
| quantum-observable-universes#555 | ar, es, fr, ru | quantum-observable-universes#555: "restricting the gauge group from GL(2,C) to at least SL(2,C)" -- preserving the volume form forces det(g)=1, i.e. G is contained in SL(2,C) ("at most"/"within"); "at least" looks inverted. Rendered literally as "على الأقل". **Resolved:** fixed in the source by the owner's decision (math slips PR). |
| quantum-observable-universes#501 | ar, fr, ru | quantum-observable-universes#501, #555, #587: source math spans contain unresolved extraction placeholders (NUL-delimited MATHn, likely nested matrices); kept byte-identical in the translation. **Resolved:** this was the extractor bug; the string is now re-extracted and translated. |
| quantum-observable-universes#1009 | ar, es, fr, ru, zh | quantum-observable-universes#1009: "When $S^2 V$ is simple as well, so $c_{V,V}$ acts on it by a scalar $\lambda_+$, and $c_{V,V}$ satisfies ..." — ungrammatical clause ("When ..., so ..., and ..."); the main clause is missing. Translated as the evident intended meaning (when S^2V is simple, c acts  **Resolved:** fixed in the source by the owner's decision (math slips PR). |
| quantum-observable-universes#1247 | ar, es, fr, ru, zh | quantum-observable-universes#1247: "This section proves ... and exhibit the non-commutative drag" — subject-verb agreement error ("exhibit" should be "exhibits"). Translated with the intended meaning. **Resolved:** the source is fixed in this PR, and the msgid and translations are updated to match. |
| quantum-observable-universes#1804 | ar, es, fr, ru, zh | quantum-observable-universes#1804 — title "The $q$-Laplacian spectral tower $...$ and its" is truncated in the source (ends with "and its"); translated as it stands. **Resolved:** the source title is whole. A second extractor bug (strings joined with `+`) cut it short; fixed in cat-harness-tools PR 2658, and the title is re-extracted and translated. |
| quantum-observable-universes#1820 | ar, es, fr, zh | quantum-observable-universes#1820 — title "The categorical-coordinate ring $...$ of" is truncated in the source (ends with "of"); translated as it stands. **Resolved:** the source title is whole. A second extractor bug (strings joined with `+`) cut it short; fixed in cat-harness-tools PR 2658, and the title is re-extracted and translated. |
| quantum-observable-universes#1396 | ar, es, ru, zh | quantum-observable-universes#1396, #1470, #1474 — subject–verb agreement slips in the source ("This section defines ... and treat", "It constructs ... and realize", "It first establishes ... and define / confirm / specialize"); meaning unambiguous, translated as intended. **Resolved:** the source is fixed in this PR, and the msgid and translations are updated to match. |
| models-of-qous#28 | ar, es, fr, ru, zh | models-of-qous#28 (chunk idx 169): "resolution of aKleinian quotient" — missing space ("a Kleinian"); translated as intended. **Resolved:** the source is fixed in this PR, and the msgid and translations are updated to match. |
| models-of-qous#52 | ar | models-of-qous#52 (chunk idx 193): "Crystal cohomology" — standard term is "crystalline cohomology"; translated as علم التماثل المصاحب البلّوري. **Resolved:** the source is fixed in this PR, and the msgid and translations are updated to match. |
| quantum-observable-universes#1970 | ar, ru, zh | quantum-observable-universes#1970 (chunk idx 68): cite locator "\cite[\S§3--4]{besser-dejeu2008}" has a doubled section sign (\S and §); kept byte-identical. **Resolved:** the source is fixed in this PR, and the msgid and translations are updated to match. |
| lifting-and-descent#72 | ar, es, zh | lifting-and-descent#72: item "Archimedean picture. In the archimedean setting, $\partial \mathcal{S}_0$ ..." (chunk index 146) — the source identifies $\partial \mathcal{S}_0 \cong (\mathrm{U}(1) \times S^2) \sqcup (\mathrm{U}(1) \times S^2)$ and calls it "a disjoint union of two solid tori boundari **Resolved:** fixed in the source by the owner's decision (math slips PR). |
| lifting-and-descent#432 | ar, es, ru | lifting-and-descent#432: "since $H^2(\mathbb{CP}^1, \mathcal{O}^{\times}) \cong \mathbb{Z}$ is cyclic" contradicts #585 and #336, which say $H^2(\mathbb{CP}^1, \mathcal{O}^{\times}) = 0$ by the exponential sequence; $H^2(\mathbb{CP}^1, \mathbb{Z})$ was probably meant. Translated as written. **Resolved:** fixed in the source by the owner's decision (math slips PR). |
| lifting-and-descent#301 | ar, es | lifting-and-descent#301 / #309: the jet level is written as a tensor product $A_{n+1} = A_n \otimes \Omega^1(A_n)$, while #474 and #588 give $J^1(A) = A \oplus \Omega^1$ (a direct sum). Translated as written. |
| lifting-and-descent#531 | ar, es, fr, ru | lifting-and-descent#531: says $\mathrm{End}_{\mathbf{C}}(A_1)$ "has 6 dimensions (3 from the base, 3 from the cotangent fibre)". That cannot hold, because $A_1$ is a free module of rank 4 over the infinite-dimensional $\mathcal{O}(\mathrm{SU}(2))$ (#588), and the dimensions of End multiply rather th |
| lifting-and-descent#556 | ar, es, fr | lifting-and-descent#556: "while $k!$ grows like $k!$" is a tautology; another quantity was probably meant. Translated as written. **Resolved:** fixed in the source by the owner's decision (math slips PR). |
| lifting-and-descent#317 | ar, ru | lifting-and-descent#317: "non-trivial ... for every $n$" / "perpetuity at every cyclotomic place" conflicts with #316 ("for almost every $n$") and #586 (the class vanishes at $n \mid \|\chi(\mathcal{S})\|$). Translated as written. **Resolved:** fixed in the source by the owner's decision (math slips PR). |
| lifting-and-descent#577 | ar | lifting-and-descent#577: "every downstream construction is stated conditionally on this aether" probably means "conditionally on this axiom" or "this axiomatic input". Translated as written. **Resolved:** fixed in the source by the owner's decision (math slips PR). |
| lifting-and-descent#834 | ar, es, fr, ru | lifting-and-descent#834: the variety is introduced as $S$ and the criterion is stated with $H^2(S, \mathcal{B})$, but the final sentence uses $H^2(\mathcal{S}, \mathcal{B})$ ($\mathcal{S}$ vs $S$); translated as written. **Resolved:** fixed in the source by the owner's decision (math slips PR). |
| quantum-universes#29 | es, zh | quantum-universes#29: "So the example verifies all four axioms", whereas #74 and #167 speak of "the three axioms of a quantum universe" (and #294 "the following three axioms"). Possibly a count inconsistency (or refers to a different axiom list); translated as it stands. |
| quantum-universes#520 | es, fr | quantum-universes#520	Title "Table 1 from ex:quantum-universe-su2" contains a raw internal label (ex:quantum-universe-su2) rather than a readable caption; translated as it stands ("Tabla 1 de ex:quantum-universe-su2"). |
| quantum-observable-universes#70 | es | quantum-observable-universes#70	Uses $\Lambda^2 V \cong \mathbb{1}$ (blackboard-bold 1) where the rest of the text writes the unit object as $\mathbf{1}$; likely a notation slip. Math kept verbatim. |
| quantum-observable-universes#431 | es, fr | quantum-observable-universes#431: the math span contains a raw extraction placeholder (NUL-delimited "MATH0") in place of the matrix after \frac{1}{2}. Kept byte-identical. **Resolved:** this was the extractor bug; the string is now re-extracted and translated. |
| quantum-observable-universes#454 | es, fr | quantum-observable-universes#454: the math spans for $B_2(q)^{-1}$ and $V(q, q^{-1})$ contain raw extraction placeholders (NUL-delimited "MATH0"/"MATH1") in place of the matrices. Kept byte-identical. **Resolved:** this was the extractor bug; the string is now re-extracted and translated. |
| quantum-observable-universes#995 | es, ru | quantum-observable-universes#995: The semiclassical anchor is attributed in the text to "Teschner and Vartanov", but the citation key is \cite[...]{terashima-yamazaki2013}; the author attribution and the cited work appear not to match (possible wrong key or wrong names). Translated as it stands. |
| quantum-observable-universes#1008 | es, ru | quantum-observable-universes#1008 (chunk idx 3): calls tau "the forgetful functor"; elsewhere in the project tau is the transcription functor. Translated as it stands ("funtor olvidadizo"). |
| quantum-observable-universes#1259 | es | quantum-observable-universes#1259 (chunk idx 251): "The inside-unit-circle convention assigns $q := \lambda_+$" but the next sentence says $\lambda_+ = q$ lies outside the unit circle; the convention's name appears inconsistent with its content (cf. idx 199 "the unit-circle convention"). Translated  |
| quantum-observable-universes#1470 | es, ru, zh | quantum-observable-universes#1470 (item 184): "It constructs ... and realize it physically" — verb agreement slip ("realize" for "realizes"); translated as intended. **Resolved:** the source is fixed in this PR, and the msgid and translations are updated to match. |
| quantum-observable-universes#1474 | es, ru, zh | quantum-observable-universes#1474 (item 188): "It first establishes ... and define the involution. It then extracts ..., confirm ..., and specialize ..." — verb agreement slips; translated as intended. **Resolved:** the source is fixed in this PR, and the msgid and translations are updated to match. |
| models-of-qous#90 | es, fr, ru, zh | models-of-qous#90	The paragraph states its setup twice (a weight-decomposition version, then a contact-projection version starting again with "Let (C, A, tau) be a quantum observable universe..."); looks like an unresolved merge of two revisions. Both versions translated as they stand. |
| models-of-qous#165 | es, fr, ru, zh | models-of-qous#165	Lean remark ending in $\square$ is fused with a following "Proof. ..." paragraph (two blocks merged into one msgid, near-duplicate of models-of-qous#164 / the preceding proof). Translated as it stands. |
| quantum-universes#268 | fr, ru | quantum-universes#268: States that the deformation parameter's numerical value is fixed by "the weak-sector lepton-to-electron mass ratio", whereas the introduction (chapter overview, Physical Observations) says the modulus q_0 is fixed by m_p/m_e (proton-to-electron). Possible inconsistency; transl |
| quantum-universes#51 | fr | quantum-universes#51 vs #342: #51 (definition of quantum universe) requires "an involutive braided anti-automorphic antipode S", while #342 says "The antipode is not required to be an involution" and cites O_q(SU(2)) (q != ±1) as non-involutive; #23/#29 also treat O_q(SU(2)) as satisfying the axioms |
| quantum-observable-universes#587 | fr, ru | quantum-observable-universes#587: source math span contains unresolved extraction placeholders (NUL-delimited MATH0/MATH1, likely a nested matrix); kept byte-identical in the translation. **Resolved:** this was the extractor bug; the string is now re-extracted and translated. |
| quantum-observable-universes#915 | fr, ru | quantum-observable-universes#915: the source math span $\bigl(<NUL>MATH0<NUL>\bigr)$ contains an unexpanded placeholder MATH0 wrapped in NUL (0x00) bytes instead of the actual q-antisymmetric 2x2 matrix; looks like an extraction artifact. Kept byte-identical in the translation. **Resolved:** this was the extractor bug; the string is now re-extracted and translated. |
| quantum-observable-universes#1109 | fr | quantum-observable-universes#1109: Writes the categorical Lagrangian as $\mathcal{L}_q = \mathcal{D}_\nabla^2 + \mathcal{D}_\nabla \circ \psi \circ \psi^*$, while #1077 defines it as $\mathcal{D}_\nabla^2 + \psi^* \otimes \mathcal{D}_\nabla\psi$. Possible notational inconsistency for the owner to ch |
| quantum-observable-universes#1469 | fr | quantum-observable-universes#1469: says "the four axioms of the quantum observable universe", while #1456 says the QOU is obtained by imposing five conditions; possible inconsistency, translated as it stands. |
| quantum-universes#286 | ru | quantum-universes#286: "tau represents the observer's proper time" — tau is elsewhere the transcription functor (notation overload); translated as it stands. |
| quantum-observable-universes#1139 | ru | quantum-observable-universes#1139 ("The categorical Lichnerowicz identity provides the gauge Hessian ..."): second sentence is ungrammatical ("Under the hypotheses of ..., the $q$-Weitzenböck identity ..., together with ..., this $q$-Laplacian ... equals ...") -- subject/verb structure broken. Trans |
| lifting-and-descent#805 | ru | lifting-and-descent#805: "The algebraic filter (<a0>algebraic filter</a0>)" repeats the name inside its own link; redundant. Translated as written. **Resolved:** the source is fixed in this PR, and the msgid and translations are updated to match. |

## Addendum, 2026-12-18: catch-up with a week of main

Main changed the source for a week after the first pass, and also refreshed some catalogues itself (titles, and for Vol 0 the introduction). The branch now merges main. Catalogues are re-extracted from the current source with the fixed extractor (cat-harness-tools PR 2658). Translations come from main first, then from this branch, so main's own Vol 0 introduction refresh wins.

539 segments per locale were new or changed. Edited paragraphs were revised from their earlier translation, the rest translated in full. Every chunk passes the token gate with 0 problems.

Blind round trip on a fresh sample (20 new segments per locale across Vol 0 and Vol I, back-translated blind and graded against the source): this volume's share is 80 ok, 11 minor, 2 major. Over both volumes: ar 15/3/2, es 18/2/0, fr 20/0/0, ru 16/3/1, zh 17/3/0 (ok/minor/major).

- ar `quantum-observable-universes` (minor): "Their quantum analogue" (of the binary dihedral groups) became "its quantum analogue", shifting the referent toward the conjecture. Logged, not changed.
- ar `quantum-universes` (minor): "two-strand volume constraint" became "two-strand size constraint". Logged, not changed.
- ar `quantum-observable-universes` (minor): "the two summands" became "the direct summands" (drops "two"). Logged, not changed.
- ar `quantum-observable-universes` (major): "range over all covectors" became "range over all conjugate vectors" (a different object in the hypothesis). Fixed: المتجهات الثنوية (covectors), both occurrences.
- es `quantum-universes` (minor): "All of $\downarrow w$ contains w" became "Every $\downarrow w$ contains w" (whole down-set read as a quantifier over down-sets). Logged, not changed.
- es `quantum-observable-universes` (minor): "parent theorem" became "main theorem". Logged, not changed.
- ru `quantum-universes` (minor): "beside the source strand of f" became "next to the original strand f". Logged, not changed.
- ru `quantum-observable-universes` (minor): technical term "shape" became "form". Logged, not changed.
- ru `quantum-observable-universes` (major): status changed: "Why the hypotheses are not derived", "the second hypothesis", "states the case ... as a hypothesis" all became "conjecture(s)". Fixed: гипотеза → предположение for "hypothesis" in this item (гипотеза is the ru term for conjecture).
- ru `quantum-observable-universes` (minor): "shapes" became "forms". Logged, not changed.
- zh `models-of-qous` (minor): "at a root of unity" became "at roots of unity"; "archimedean models" became singular "model". Logged, not changed.
- zh `quantum-observable-universes` (minor): "with the linear trace on End_R(A)" became "a linear trace" (definite to indefinite). Logged, not changed.
- zh `quantum-observable-universes` (minor): "intertwining relations" became "tangle relations". Logged, not changed.

Source notes from the translators (translated as written, for the author):
- quantum-observable-universes, remark ending "The same bracket argument is step (3) of the proof of the fibre-adjoint involution": the remark has no bracket argument; the sentence looks misplaced.
- quantum-observable-universes, "Slot totality": with $[k]_{q_0}\sim q_0^k/(q_0-1)$ and $q_0>1$ the series $\sum x^k/(k[k]_{q_0})$ has radius $q_0>1$ and converges at $x=1$; the source says radius $q_0^{-1}<1$ and divergence at $x=1$.
- introduction, named-choices paragraph: says the active choices are "numbered N1 to N68" while the same sentence lists N1 and N68 as retired.

### Resolved 2026-12-18 (owner: "resolve issues")
- Source: the "Slot totality" remark was wrong. Its series $\sum x^k/(k[k]_{q_0})$ has radius $q_0 > 1$, not $q_0^{-1}$, so $x = 1$ is inside the disc. The stated $\Xi_{48}(1) = 5.29\dots$ and $f(1) = 0.3497\dots$ were also wrong. Checked at 50 digits: $\Xi(1) = 51.2598977376\dots$ (series = product), $f(1) = 0.8230513145\dots$. The remark and its audit line are corrected.
- Source: the "same bracket argument" sentence now follows the lemma, whose proof is the bracket argument, instead of the remark.
- Translations: the changed paragraphs are retranslated. 10 of the 11 minor drifts are fixed; ar "two-strand volume constraint" already read "volume" (back-translator's paraphrase). Terms unified: es "elección nominal", fr "cofin", ar جذريات for radicals.

## Addendum 2026-12-19: re-translation after main changed four source blocks

While this branch was open, main edited four blocks in `quantum-observable-universes`: `categorical-action-notation-su2.md`, `q-gaussian-obstruction-at-q0.md`, `q-gaussian-obstruction-at-q0-proof.md` and `vertex-operator.md`. That removed 11 msgids and added 11. Each new segment pairs one-to-one with a removed one. Four were mechanical ($q_0 \to q$ in math). Seven were prose edits: the Heilermann clause, "this step is argued here and not formalised", "for every real $q > 1$", "possible substitutes, not established here", "real $q > 1$" and the vacuum vector $v_{\mathrm{vac}}$. All 55 new msgstrs (11 × ar, es, fr, ru, zh) were rewritten from the earlier translation of the paired segment, and the `.pot` and five `.po` entries were replaced in place.

Mechanical QA, run: the token gate (math, `\cite`, `{#anchor}`, `:defterm`/`:refterm` byte-identical to the source) gave 0 failures on 55. `translation-drift.ts --check` reported 0 newly drifted. `check-translation-catalogue.ts` passed. Every msgid the extractor yields for the four blocks is present in the `.pot` and translated in all five locales.

Blind round trip: a back-translator saw only the 55 target texts, with opaque ids, shuffled and with no English. An adjudicator then compared each back-translation with the English source. Result: 43 ok, 11 minor, 1 major.

- ar, `q-gaussian-obstruction-at-q0-proof` Step 4 (major): the hedge "(this step is argued here and not formalised)" came back as "proven here in prose". Fixed: يُستدَلّ عليها هنا بالحجة ولم تُصَغ صوريًا.
- ar, `categorical-action-notation-su2` (minor): "the diagonal matrix coefficients of $T$" read as "the coefficients of the diagonal matrix". Fixed: المعاملات القطرية لمصفوفة $T$.
- ar (minor): "$q$-Gaussian" and "$q$-Fock space" were paraphrased as "with $q$". Logged, not changed.
- ru (minor): "equivalently" read as "which is equivalent to", and "Fock-space construction" as "Fock construction". Logged, not changed.
- zh (minor): "Hankel determinants" came back singular, and "a measure" as "the measure". Logged, not changed.
- ar (minor): an added "So" before the moment-sequence sentence. Logged, not changed.
- es, fr, zh (minor): "wall" came back as "boundary" or "barrier". These are the catalogue's existing renderings. Logged, not changed.
- ru (minor): "at $p$" came back as "at the point $p$". Logged, not changed.
- ar, ru (minor): "translation operator" came back as "shift operator". Logged, not changed.

Every version of "for every real $q > 1$", "iff $-1 \le q \le 1$" and "not established here" came back intact in all five locales.
