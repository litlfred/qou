# Vol 0 (Prolegomena) translation refresh, 2026-12-11: ar, es, fr, ru, zh

This is an agent translation. Catalogues stay `official: false` and machine-unreviewed. Process: cat-harness `translation-refresh` and `translation-manager`, with the same QA as the Vol I refresh (PR #13579).

## What changed

- **Chapters.** Vol 0 is `introduction` and `authors-note`, plus its annexes `appendix-formalisation-notes`, `notation` and `appendix-classical-results` (from `meqou-volumes.ts`). `appendix-classical-results` gets its first templates and catalogues.
- **Re-extraction.** All five templates were re-extracted with the pot-extract fixes in cat-harness-tools PR #2658. That PR now carries three fixes:
  - math nested inside `$…$`;
  - titles joined with `+`;
  - a new one: `splitTableCells` masked escapes with spaces, so a `|` inside `$\lvert…$` or `{{ x | precision: 2 }}\%$` split the cell. In Vol 0 this broke 9 table cells into fragments.
- **Catalogues.** About 4,764 strings per locale.
  - 299 per locale were filled from existing catalogues by exact match, including Vol I from #13579.
  - About 1,417 per locale are `notation` definition-index cells that hold only a label link (`<a0>def:…</a0>`). They are copied unchanged.
  - Everything else was translated: about 62k English words per locale, in 25 chunk × locale jobs plus 5 for the 14 cells that were re-extracted whole.
- **Obsolete entries.** Old entries no longer in the source are kept as `#~`.

## Deterministic gates

- **Token fidelity.** Every chunk × locale file has 0 problems: math multisets, `{#anchor}`, `\cite{}` keys, `<aN>`, `{codeN}` and `{lqd_…}`.
- **`translation:status`.** 100% for every locale, with 0 fuzzy and 0 empty.
- **`translation:drift:check`.** 0 drifted.
- **`scripts/kg-update-check.sh --check`.** PASS.
- **NUL bytes.** None in any catalogue.

## Blind round trip

Back-translators saw only the target text, keyed by opaque ids. Adjudicators saw only the English and the back-translation. The samples are seeded: `vol0-refresh-2026-12-11` and `vol0-refresh-2026-12-11-round2`. Payloads are in `translations/qa/roundtrip/<locale>.vol0-refresh-2026-12-11.json`.

Cells give minor / major drift:

| locale | round 1 sample (ar 200, others 150) | round 2 re-check of fixed strings | round 2 fresh sample (ar 100, others 60) | re-cut cells (14) |
|---|---|---|---|---|
| es | 22 / 0 | 9 / 1 | 8 / 0 | 2 / 2 |
| fr | 33 / 3 | 18 / 1 | 10 / 1 | 4 / 0 |
| ru | 25 / 5 | 6 / 1 | 8 / 0 | 5 / 1 |
| zh | 26 / 3 | 11 / 0 | 16 / 0 | 3 / 0 |
| ar | 50 / 15 | 19 / 1 | 28 / 3 | 5 / 0 |

**Fixes.** After each round, every drift was either fixed or kept, with a logged reason. A drift was kept when the rendering already matched the Vol I catalogues or the termbase, and the back-translator had misread it. Each fixed term of art was swept across the whole locale. Strings changed after round 1: es 105, fr 83, ru 61, zh 58, ar 121. After round 2: es 27, fr 9, ru 14, zh 37, ar 97. Change logs are in the project files.

**Re-cut cells.** For es, the two majors are "named choice" rendered as "elección nominal". That is the es catalogue's term, so it was kept. The ru major ("group $H_3(q)$" for the algebra) and the ar "(modulus)" drift are fixed.

**The round-2 fixes were not round-tripped a third time.**

**Reading the numbers.** On a fresh sample, es, fr and ru show 13–18% minor drift and almost no major drift. The minor drift is mostly term-of-art near-misses such as bond/binding, ledger/register and bulk/volume, where French and Spanish have one word for both. zh shows 27% minor drift on the fresh sample. **ar** is the weakest again: 31% on the fresh sample, with 3 major. **Expect Arabic to need a person's review.**

## Terminology decisions taken in this refresh (for the owner)

- **"quantum observable universe" in fr and es.** This follows the termbase (*univers observable quantique*, *universo observable cuántico*). The older `introduction.po` strings had *univers quantique observable* / *universo cuántico observable*, so the same disagreement as in Vol I remains.
- **zh.** writhe is 拧数, where Vol I has 扭数. presentation is 表现, kept apart from 表示 (representation).
- **ru.** Hom-set is "hom-множество", following the Vol 0 defterm, where Vol I has "множество морфизмов".
- **es.** binding is "ligadura" and binding energy is "energía de enlace". twist is "giro", torsion is "torsión", and the mass "split" is "desdoblamiento".
- **fr.** wedge is "produit extérieur" and writhe is "enroulement". Ledger and register are both "registre", as in Vol I.
- **ar.** ledger is دفتر and register is سجل. retire uses the إحالة إلى التقاعد family. holonomy is هولونومي. The Arabic overrides from Vol I apply: QOU, bar involution, coend, colimit, twist, torsion, writhe, morphism.

## Source issues the translators reported (translated as written, not fixed)

- **Fixed by the extractor fix.** introduction #208, #276, #284, #487, #494, #524, #707 and #789–#793, and notation #142, #143 and #1763 were fragments of split table cells. They are now whole cells and translated.
- **Named-choice bookkeeping (on a card for the owner).** intro-sm-26-parameters.md:29 ("odd three-braid closure ladder (N5)") and intro-named-choices.md, which says N5 is both "Merged into the lepton ladder" and replaced by the even ladder in N26 ("former N5"). intro-eightfold-status.md:10 calls the even ladder "named choice N5".
- **Typos and formatting, no math.**
  - notation: `$hat{V}_ell$` has no backslashes (from a Bring-surface lepton title).
  - "QUO" for QOU, in two notation cells.
  - "[wenzl1988]" is written in place of `\cite{wenzl1988}`.
  - "the only distinct* forgetful arrow" has a stray `*`.
  - "A hopf algebra" is lowercase.
  - `T_β = S · 1_A` and `Li_{1,1}` sit outside `$…$`.
  - A stray `&` appears in "Multiplet & $N_g = 3$".
  - Most notation cells are generated (`scripts/gen-volume-indices.ts`), so these need fixing in the blocks they come from.


## Addendum, 2026-12-18: catch-up with a week of main

Main changed the source for a week after the first pass, and also refreshed some catalogues itself (titles, and for Vol 0 the introduction). The branch now merges main. Catalogues are re-extracted from the current source with the fixed extractor (cat-harness-tools PR 2658). Translations come from main first, then from this branch, so main's own Vol 0 introduction refresh wins.

125 segments per locale were new or changed. Edited paragraphs were revised from their earlier translation, the rest translated in full. Every chunk passes the token gate with 0 problems.

Blind round trip on a fresh sample (20 new segments per locale across Vol 0 and Vol I, back-translated blind and graded against the source): this volume's share is 6 ok, 0 minor, 1 major. Over both volumes: ar 15/3/2, es 18/2/0, fr 20/0/0, ru 16/3/1, zh 17/3/0 (ok/minor/major).

- ar `introduction` (major): status "selected" became "selected from a finite scan" (clause added). Kept: مُختار من مسح منتهٍ is the existing Arabic rendering of the status word "selected" in the introduction catalogue (11 uses on main).

Source notes from the translators (translated as written, for the author):
- quantum-observable-universes, remark ending "The same bracket argument is step (3) of the proof of the fibre-adjoint involution": the remark has no bracket argument; the sentence looks misplaced.
- quantum-observable-universes, "Slot totality": with $[k]_{q_0}\sim q_0^k/(q_0-1)$ and $q_0>1$ the series $\sum x^k/(k[k]_{q_0})$ has radius $q_0>1$ and converges at $x=1$; the source says radius $q_0^{-1}<1$ and divergence at $x=1$.
- introduction, named-choices paragraph: says the active choices are "numbered N1 to N68" while the same sentence lists N1 and N68 as retired.

### Resolved 2026-12-18 (owner: "resolve issues")
- Source: "15 active choices, numbered N1 to N68" now reads "with labels running up to N68", since N1 and N68 are retired. Retranslated in all five locales.
- Terms unified across Vol 0: es "elección nominal", ar جذريات for radicals.
