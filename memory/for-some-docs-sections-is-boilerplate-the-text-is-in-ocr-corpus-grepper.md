---
$schema: folio-memory/v1
id: for-some-docs-sections-is-boilerplate-the-text-is-in-ocr-corpus-grepper
label: trap
summary: "for some docs `sections/` is BOILERPLATE; the text is in `ocr/`"
createdAt: 2026-12-26
processes:
  - Process_QouEvidenceGatheringAndProvenance
references:
  - kind: agent
    id: corpus-grepper
---
Path 5 as written (`grep library/*/sections/`) reads a file that, for scanned
/ JSTOR-style docs, contains only the download banner. The real text is under
`library/<doc-id>/ocr/page-NNN.txt`, which **no documented path searches**.

Measured 2026-08-30 on `origin/main`: 536 library dirs, **25 carry an `ocr/`
dir**, 11 of those have exactly one `sections/` file, and **10 of the 11 hold
under 15 % of their OCR bytes in `sections/` — six under 3 %**:

| doc | sections B | ocr B | ratio |
|---|---:|---:|---:|
| `centsim` | 275 | 45574 | 0.006 |
| `bm-markov-j` | 268 | 31396 | 0.009 |
| `mcmullen-braids-hodge-2013` | 390 | 34760 | 0.011 |
| `1992evansberger` | 437 | 20305 | 0.022 |
| `procrsoclondona92` | 1916 | 46511 | 0.041 |

Worked case, and it is why this was found: **`procrsoclondona92` = Moffatt &
Ricca 1992, *Helicity and the Calugareanu invariant*** — the canonical source
for `Lk = Wr + Tw` and `H = nΦ²` (helicity of one knotted flux tube = its
SELF-linking × flux²). Its `sections/sec-000-document.md` is 1916 B of JSTOR
banner; the decomposition is in `ocr/page-002.txt` and is invisible to path 5.

**Add a fourth tier when the topic could be in an older / scanned paper:**

```sh
grep -rln <topic> library/*/ocr/
```

Cheap discriminator that a doc is affected: `structure.json` reports 1 section
titled "Document" while `ocr/` has many pages.

_Converted 2026-12-27 from `.claude/agent-memory/corpus-grepper/library-and-staleness-traps.md` (owner card "Traps and stable facts only")._
