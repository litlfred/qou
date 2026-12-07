---
name: document-intake
roles: [collaborator, owner]
description: >
  Process uploaded documents (PDFs, scans, LaTeX, WHO L1/L2 guidelines, etc.)
  from library/ into structured content objects. Handles OCR extraction,
  environment detection, structural analysis, and content-object generation.
  Supports multi-stage pipelines: raw upload → extracted text → structured
  blocks → .ts/.md content objects.
allowed-tools: Read Write Edit Bash Grep Glob Agent WebFetch
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
---

# Document Intake

> **Bib human-review integration (2026-06-09).** Track per-upload ingestion
> status in `library/intake.json` (identified passage, formalised?, matched?) and
> link each upload to the `references.ts` entry it sources. An upload that
> supplies a cited source moves that ref to `source-in-repo` (agent-identified
> passage; no human photo) and then through the
> [`local/bib-human-review`](bib-human-review.md) ladder to `validated`. Existing
> `library/` follow the same agent-sourced path (design §5).

> **Per-upload state now lives in the source ledger (2026-08-08).** The
> `library/<id>/intake.json` convention below covers 1 of the corpus's 284
> documents; the per-document row — reference join, examination status, and
> relevance verdict — is now
> the source ledger (`source-ledger/v1`, now `test/attestations/bib-verification/`), populated by
> [`local/paper-relevance-triage`](paper-relevance-triage.md). Use the ledger
> for "what is this document, is it cited, does it matter"; keep `intake.json`
> for the multi-stage *extraction* state of a document actually being
> converted (OCR → blocks → content objects). Do not record a title, author,
> or year in the ledger — bibliographic metadata belongs in
> `folio/schema/references.ts` alone.

## Overview

This skill manages the `library/` directory as an intake pipeline for
converting raw documents into structured content objects. It handles:

1. **Scanned PDFs / images** — OCR extraction → text → blocks
2. **LaTeX source** — environment extraction → blocks
3. **WHO L1 → L2 guidelines** — normative structure → blocks
4. **arXiv papers** — fetched source → blocks (delegates to paper-importer)
5. **Arbitrary documents** — best-effort structural analysis

The key distinction from `paper-importer`: this skill owns the full
lifecycle of `library/`, including tracking processing state, partial
extractions, and multi-pass refinement. Paper-importer focuses on the
final content-object generation step.

## When to Use This Skill

- User says "upload", "scan", "process document", "intake"
- User drops a file into `library/`
- User mentions WHO, L1, L2, guideline, normative
- User wants to convert a raw document into content objects
- Files appear in `library/` that haven't been processed yet

## library/ Directory Convention

```
library/
  <document-id>/
    intake.json                  ← processing state + metadata
    original.pdf                 ← raw upload (PDF, scan, etc.)
    original.tex                 ← or LaTeX source
    extracted-text.md            ← OCR or parser output (intermediate)
    extracted-blocks.json        ← structured extraction (intermediate)
    mapping.json                 ← label/section mapping decisions
    README.md                    ← human notes about the document
```

### intake.json schema

```json
{
  "id": "who-anc-2016",
  "title": "WHO Recommendations on Antenatal Care",
  "source": {
    "type": "pdf",
    "url": "https://...",
    "fetchedAt": "2026-03-25T..."
  },
  "format": "pdf|latex|scan|html|docx",
  "pipeline": {
    "stage": "uploaded|extracted|structured|mapped|generated",
    "extractedAt": null,
    "structuredAt": null,
    "generatedAt": null,
    "errors": []
  },
  "classification": {
    "type": "guideline|paper|report|standard",
    "domain": "health|physics|math|...",
    "normativeLevel": "L1|L2|L3|null"
  },
  "chapters": [],
  "blockCount": 0,
  "targetPaper": "content/<paper-id>/"
}
```

## Pipeline Stages

### Stage 1: Upload (→ `uploaded`)

Place raw files in `library/<document-id>/`. Create `intake.json`
with source metadata. Files are committed to git for reproducibility.

Supported formats:
- **PDF** — academic papers, scanned guidelines, reports
- **LaTeX** — `.tex` source bundles
- **HTML** — web-published guidelines, standards
- **DOCX** — Word documents (WHO often distributes as Word)
- **Images** — scanned pages (PNG, JPG, TIFF)

**For academic papers, prefer the MCP fetch path** (added 2026-05-22):
when the session network allows the upstream host, use
`paper-search-mcp` (arxiv / PubMed / bioRxiv / medRxiv) or
`openalex-paper-search` (alex-mcp; OpenAlex catalog) rather than
`curl`/`WebFetch`. The MCP tools return canonical metadata and the
PDF in one call, eliminating the OCR-then-extract-then-name dance.
See [`paper-importer.md §Phase 1`](paper-importer.md#phase-1-acquisition)
for the per-tool routing table. Sandboxed Claude-Code-on-the-web
sessions (github-only allowlist) cannot reach those hosts. **For arXiv
papers, fetch from `export.arxiv.org`** (owner, 2026-11-30; recipe in
[`sandbox-egress.md §arXiv via export.arxiv.org`](sandbox-egress.md#arxiv-via-exportarxivorg-owner-2026-11-30)):
metadata, PDF and LaTeX source all answer there. For other hosts in
those sessions, queue the fetch onto a normal-network machine
per [`bib-qa.md §Batch intake pipeline`](bib-qa.md#batch-intake-pipeline).

### Stage 2: Extraction (→ `extracted`)

Convert raw format to `extracted-text.md`:

> **🛑 THIS SECTION WAS 82 LINES BEHIND ITS SOURCE UNTIL 2026-09-16, and the
> stale version named tools instead of programs.** It said *"PDF (text) |
> `pdftotext` or PDF.js"* and *"PDF (scan) | Tesseract OCR / Claude vision"* —
> which is precisely the aspirational text `scripts/pdf-extract.py` was written
> to replace. That script's own docstring records the cost: *"`document-intake`
> advertises 'Handles OCR extraction' and its routing table sends scanned PDFs
> to 'Tesseract OCR / Claude vision' — but nothing implemented that, so in
> practice an agent reached for a Python PDF library, got an empty string or an
> import crash, and had to guess what went wrong."*
>
> The folio-assistant copy was fixed then; this one was not, and **qou is where
> all 715 ingested documents live**. The drift gate
> (`gen-skill-docs.ts --check`) covers the published docs site only — nothing
> checks this file against its source, so assume it can go stale again and
> diff it against
> [`skills/folio-paper-adapter/document-intake.md`](https://github.com/litlfred/folio-assistant-core/blob/main/skills/library/ingestion/document-intake.md)
> before trusting it.

**The scripts live in the `folio-assistant` clone, not in qou.** Invoke them
across the boundary, as `scripts/migrate-uploads-to-library.py` already does.
The PDF rungs moved to `cat-harness-tools/scripts/` (mounted at the qou root and
at `folio-assistant/cat-harness-tools/`); `folio-assistant/scripts/pdf-structure.py`
no longer exists (checked 2026-12-04):

| Format | Extraction method |
|--------|-------------------|
| PDF (text) | `folio-assistant/scripts/pdf-extract.py` — a 5-rung ladder, not one tool |
| PDF (scan) | `pdf-extract.py` exits **2**, then `folio-assistant/scripts/pdf-ocr.py` (Tesseract) or Claude vision |
| PDF (sections) | `cat-harness-tools/scripts/pdf-structure.py` → `structure.json` + `sections/*.md` |
| PDF (tables/figures) | `folio-assistant/scripts/pdf-tables.py` → `tables.json`, multipage stitching included |
| LaTeX | Direct parse (strip preamble) |
| HTML | Readability + turndown |
| DOCX | Pandoc → markdown |
| Images | Claude vision API |

```bash
python3 folio-assistant/scripts/pdf-extract.py FILE.pdf -o extracted-text.md
python3 folio-assistant/scripts/pdf-ocr.py FILE.pdf --outdir library/<doc-id>/   # scans only
python3 cat-harness-tools/scripts/pdf-structure.py FILE.pdf --outdir library --ocr
python3 folio-assistant/scripts/extract-candidates.py library/<doc-id>/
```

Four things that matter here and are not guessable from the table:

* **The exit code is the diagnosis.** `pdf-extract.py` returns `0` text · `2`
  no text layer, i.e. a scan · `3` a parser problem on a file that *does* have
  text · `4` bad usage. So "swap libraries" and "you need OCR" are decided by
  evidence rather than by trying things.
* **`pdf-structure.py` READS the OCR cache; it never runs OCR.** On a scan the
  order is `pdf-ocr.py` first, `pdf-structure.py --ocr` second. The other way
  round the sections come out empty.
* **An OCR'd document whose structure was never re-run is invisible to a
  `sections/` grep** — which is corpus-grep path 5. Measured here: **26**
  `library/*/ocr/` trees against only **11** `structure.json` recording
  `"text_source": "ocr"`, so ~15 documents have their text on disk and a stub
  in `sections/`. `library/procrsoclondona92/` is the worked case: 1,916 bytes
  of JSTOR download banner in `sections/` against 46,511 bytes of real text in
  `ocr/`. This is the same "fourth tier" AGENTS.md describes — and the producer
  it could not name is `pdf-ocr.py`, whose output path is literally
  `page-{i:03d}.txt`.
* **The OCR and table backends are NOT in the shipped image.** Measured
  2026-09-16: `grep -ci tesseract Dockerfile` → **0**, `pdfplumber` → **0**. So
  `pdf-ocr.py` refuses with an install hint and `pdf-tables.py` writes
  `status: "n/a-no-backend"` there. Check before assuming, with
  `python3 folio-assistant/scripts/pdf-ocr.py --check` and
  `python3 folio-assistant/scripts/pdf-tables.py --check`; a `n/a` is the
  contract working, not a failure to diagnose.

**Output**: `extracted-text.md` — raw markdown with preserved structure.

### Stage 3: Structural & Claim Analysis (→ `structured`)

Analyze extracted text for formal environments, scientific claims, and document structure:

#### For academic papers (Math + Deductive Logic vs Science + Empirical Evidence):
Stage-B extraction (`folio-assistant/cat-harness-tools/scripts/extract-candidates.py`, loading `folio-assistant-sci/scripts/extractors/math-environments.py` scoped to `qou`'s `needs` closure) populates `library/<doc-id>/candidates.json` (`ingest-candidates/v1`) and typed `blocks/*.jsonld` nodes. It explicitly differentiates:

1. **Math Claim + Deductive Logic (`claim_domain: "math"`)**:
   - Multi-line formal declarations (`Theorem`, `Proposition`, `Lemma`, `Corollary`, `Definition`, `Conjecture`, `Claim`, `Axiom`, `Postulate`, `Property`, `Fact`, `Criterion`, `Hypothesis`, `Remark`, `Example`), supporting both `Theorem 2.1.` and Bourbaki `2.1. Theorem.` headers and filtering out prose cross-references (`"Theorem 2.1 has..."`).
   - `evidence_kind`: `"deductive-proof"`, `"axiomatic-definition"`, `"conjectural"`, or `"explanatory"`.
   - `route_to`: `"formalizer"` for formalizable mathematical claims.
2. **Science Claim + Empirical / Computational / Analytic Evidence (`claim_domain: "science"`)**:
   - Extracted from physics, lattice-QCD, phenomenological, and experimental papers where load-bearing results are stated outside `Theorem N` blocks.
   - `evidence_kind`:
     - `"empirical-measurement"` (experimental observations, detector measurements, physical values with uncertainties `±`, `(stat)(syst)`, `σ`, `% C.L.`) -> `route_to: "compute-check"`.
     - `"computational-simulation"` (lattice QCD+QED, Monte Carlo, *ab initio* numerical determinations) -> `route_to: "compute-check"`.
     - `"analytic-derivation"` (theoretical physics derivations, dispersion relations such as Cottingham's formula, Compton sum rules, effective Lagrangians) -> `route_to: "formalizer"` (or `"compute-check"` when numerical).
   - **Rule**: Empirical and numerical claims (`route_to: "compute-check"`) are cross-checked against computation witnesses and comparison paragraphs, never wired into formal Lean theorems as axioms.
3. **Evidence Location Provenance (`evidence_location`: `"in-paper" | "elsewhere" | "both" | "none"`)**:
   - `"in-paper"`: proved, derived, computed, or measured in this document (captures `proof_excerpt` from following `Proof.` blocks, deferred proof pointers `"proved in Section 4"`, or in-paper measurements/simulations).
   - `"elsewhere"`: attributed to an external paper or dataset (`Theorem 2.2 (Rumer, Teller, Weyl)`, `Proof. See [14, Thm. 3.1].`, `"A previous publication [4] gave the values..."`), with citations listed in `external_refs`.
   - `"both"`: combines an external theorem/measurement with an in-paper proof or calculation.
   - `"none"`: stated without proof (`"proof omitted / routine"`) or an open conjecture.

#### For WHO guidelines (L1 → L2):
WHO guidelines have a specific normative structure:

| WHO element | Content block kind | Notes |
|------------|-------------------|-------|
| **Recommendation** (numbered, boxed) | `definition` | Normative statement |
| **Evidence summary** | `prose` | Supporting narrative |
| **Remarks** | `remark` | Implementation notes |
| **Good practice statement** | `proposition` | Consensus-based |
| **Research priority** | `conjecture` | Open questions |
| **Background** | `prose` | Context sections |
| **GRADE table** | `diagram` | Evidence quality |

**L1 vs L2**:
- **L1** = Recommendation (what to do) — maps to `definition` blocks
- **L2** = Implementation guidance (how to do it) — maps to `prose`
  blocks tagged `["implementation", "L2"]`

The structural analysis identifies these elements and maps them to
the content-object type system.

**Output**: `extracted-blocks.json` — array of detected blocks with
provisional kinds, titles, and content.

### Stage 4: Mapping (→ `mapped`)

Interactive step — present extracted blocks to user for review:

1. Show block count by kind
2. Let user rename, reclassify, skip, or merge blocks
3. Let user define chapter/section structure
4. Let user set the target paper ID
5. Generate `mapping.json` with confirmed decisions

### Stage 5: Content Generation (→ `generated`)

Generate content objects under `content/<paper-id>/`:

1. **`.ts` manifests** via `folio/schema/builders.ts`
2. **`.md` content** in project markdown conventions
3. **Chapter `.ts` manifests** with section structure
4. **Paper `.ts` manifest** (new or updated)

Tag all generated blocks with:
```typescript
tags: ["imported", "source:<document-id>"]
```

Add `meta.source` referencing the upload:
```typescript
meta: {
  source: "library/<document-id>",
  originalSection: "3.2",
  importedAt: "2026-03-25T..."
}
```

## WHO-Specific Processing

### Detecting WHO guideline structure

WHO guidelines follow predictable patterns:

```
RECOMMENDATION N:
<recommendation text in bold/box>

Remarks:
- Implementation note 1
- Implementation note 2

Summary of evidence:
<narrative text>

GRADE table:
<quality assessment>
```

### Label conventions for guidelines

| Element | Label pattern | Example |
|---------|--------------|---------|
| Recommendation | `def:who-<guideline>-rec-<N>` | `def:who-anc-rec-1` |
| Evidence summary | `prose:who-<guideline>-evidence-<N>` | — |
| Remark | `rem:who-<guideline>-remark-<N>` | `rem:who-anc-remark-1` |
| Good practice | `prop:who-<guideline>-gps-<N>` | `prop:who-anc-gps-1` |
| Research priority | `conj:who-<guideline>-research-<N>` | `conj:who-anc-research-1` |

### Cross-referencing WHO recommendations

WHO recommendations often reference each other and external evidence.
Map these to `uses[]` in content objects:

```typescript
export default definition({
  label: "def:who-anc-rec-3",
  title: "Recommendation 3: Daily iron supplementation",
  uses: ["def:who-anc-rec-1"],  // references Rec 1
  tags: ["imported", "source:who-anc-2016", "L1", "normative"],
  meta: {
    source: "library/who-anc-2016",
    strength: "strong",
    quality: "moderate",
    gradeLevel: "⊕⊕⊕◯",
  }
});
```

## Licence check: full text or fair use (owner 2026-12-04)

**Decide what the KG may hold before running any rung that writes text.** Owner,
2026-12-04: "want propoer attribution... this is not fothleitner where we can
have full paper in KG. only fair use for lean w/ links back to source". So a
copyrighted paper (most arXiv papers: the arXiv licence lets arXiv distribute,
not us) is **recorded by reference**, not copied. Only a source whose licence
allows redistribution (CC BY, CC0, public domain, or the owner's written
permission, as for the Fothleitner corpus) gets `sections/` and `blocks/`.

| licence | what the entry holds |
|---|---|
| CC BY / CC0 / public domain / written permission | the full paged ingest: `structure.json`, `sections/`, `blocks/`, `candidates.json` |
| anything else, **or unknown** | the `referenced` kind: `referenced.json` (identity, sha256, outline, why withheld), `candidates.json` as a result index, `licence.json`, `manifest.jsonld`. No `sections/`, no `blocks/`, no `structure.json`, no images |

Unknown means fair use: when the licence cannot be read (export.arxiv.org
refuses this sandbox with a 403), record `licence.json` status `unknown` and take
the referenced path.

The referenced recipe:

```bash
# identity: read off the PDF's first page, never guessed
#   {title, version, document_number, date, publisher, url (the arXiv abs page), withheld}
python3 cat-harness-tools/scripts/referenced-source.py -o <tmp> FILE.pdf --identity ID.json
mv <tmp>/<slug>/referenced.json library/<doc-id>/     # keep the doc id the reference already names
bun run cat-harness-tools/pipeline/gen-library-jsonld.ts --doc <doc-id>
bun run cat-harness-tools/scripts/check-l1-complete.ts library/<doc-id>   # referenced-record must be met
```

`candidates.json` stays as the **result index**: kind, the source's number,
section title, pages, `evidence_location`, `external_refs`. A `statement` is
kept **only for a result the folio formalises or cites**, as a short statement
in our own words (or an excerpt of at most a sentence or two), with a
`fair_use` note; every other statement is `null`. Never a proof, an example or
a remark. `section_file` is `null` (there are no sections). A result the
extractor missed is added by hand with `added_by_hand` and, when stating it in
Lean shows the printed statement has a typo, an `extraction_note`. The
`library/INDEX.md` row is our own one-line description plus the source URL,
never the abstract.

Requires `pymupdf` (`pip install pymupdf`) for the outline.

## Ledger rows and regenerators without churn (2026-12-04)

* **A relevance row joins its reference only through an upload source**:
  `source: {kind: "upload", file: "library/<doc-id>/<pdf name>"}`, written with
  `writeSourceLedger` from `folio-assistant/cat-harness-tools/schemas/library/bib-attestations.ts`.
  An `external` source does not join, and `sync-references-library.py` then
  reports the reference as unexamined.
* **The repo-wide regenerators are stale on main.** `sync-references-library.py
  --apply` and `summarize-library.py --apply` rewrite 400+ unrelated files.
  Run them, then `git checkout --` every file that is not yours, and keep only
  your references and your `INDEX.md` rows. The ledger writer also renumbers
  `position` in neighbouring files: restore those too.

## Each paper's Lean, documented on its own page (owner 2026-12-04)

Once a paper's cited results have Lean, the paper gets a **"this paper's Lean"
overview page**, the way the mathlib4 site documents Mathlib: built from the
entry's `referenced.json` (identity, outline, source link), its
`candidates.json` result index, and the realisation file that
`python3 folio-assistant-sci/scripts/cited-result-audit.py --root . --realisations <dir>`
writes. Per result it shows the L1 short excerpt with section and pages, the L2
doc comment, the L3 declaration with its rung (`stated`, `proved`), and the
folio blocks that cite it. Attribution at the top (authors, title, venue, the
arXiv link) and no text beyond fair-use excerpts.

A theorem that proves only **part** of a cited result (one case of a
multi-part proposition, the arithmetic half of an existence theorem) does not
carry `Cited result:`: the audit would read it as the whole result proved. Put
the link on the named hypothesis that states the rest, and say in the doc
comment which part the theorem proves.

## Ingest requested for a cited result (owner 2026-11-28)

An ingest request often exists because a QOU block or Lean file **cites a
specific result** of the work: an open-access ingest bean (tagged `for-agy`
or not), an issue, a chat request. The platform rule is
[`cited-result-escalation`](../../folio-assistant-sci/skills/content/folio-paper-adapter/cited-result-escalation.md)
§"For an ingest agent"; in qou that means:

1. **The request names the result, not only the work.** A bean asking for an
   ingest lists, per paper, the locator (`Theorem 3.2, p. 14`) and the citing
   file (`QOU/…/X.lean:41` or the block). Whoever writes the bean adds them;
   whoever works it asks for them when they are missing.
2. **Ingest the whole work as usual** (Stages 1–3 above).
3. **Check the named result was extracted** in `candidates.json`, with the
   source's number, and that its statement keeps the hypotheses its section
   states. Add or correct it by hand when extraction missed it.
4. **Report, in the bean's result, each named result's `claim_id`, its
   `evidence_location` and `external_refs`, and its rung** from
   `python3 scripts/library-claim-citation-audit.py`.
5. **The Lean statement is the next rung.** State it as a named hypothesis
   with `Cited result: <claim_id>` when you can; otherwise leave the claim at
   `extracted` and say so, so the formalising thread starts from the node.
   A result the source proves elsewhere names the external work, which gets
   its own ingest request.

## Usefulness report (owner 2026-12-04)

Owner, 2026-12-04: "ingestion agent should report back when part of research project - was
anything useful". Every ingest done for a research project ends with a **usefulness report**,
sent to the project (the coordinator, which posts it in the project chat) and written into the
PR's audit doc (`docs/audits/<date>-<topic>-intake.md`). Per paper, one short entry:

1. **Verdict**: useful now, useful later, or not useful. Say "not useful" plainly; a list that
   finds every paper useful is not a report.
2. **What it proved or unblocked**: the Lean declarations and PRs it produced, the named `Prop`
   or hypothesis it discharged, or the derivation step it supplies. "Recorded only" if nothing.
3. **Which open gaps and threads it helps**: name the gap (bean, register row, named `Prop`) and
   the thread, and send that thread a message with what it can use.
4. **Impact**: one line. Does it close a gap, narrow one, or only give literature support?
   Name any result that would need a measured value or an analytic input that cannot enter a
   formal proof, and leave it out of the proofs.

Lead with the papers that changed something. Group the papers that changed nothing in one line
at the end. Check the open threads (`list_threads`) and the open gaps (register, beans) before
writing, not only the thread that asked for the ingest.

## Re-scan the library for every new question (owner 2026-12-04)

Owner, 2026-12-04: "some of it ingested long ago w/o 'is it useful' and for only very
specific context. Update the research skills ... so that the Library can be re-looked at
whenever there is a new question to see if there's anything relevant."

A document is ingested for one question; it must stay findable for the next. So:

1. **On every new question** (a research thread, a gap, a derivation route), run
   `scripts/library-question-scan.py "<question terms>"` before any new ingest. It scores
   every held document, full or referenced, on what the library already holds about it, with
   no network. Batch form: `--questions FILE`, one `label: terms` per line.
2. **Open the top hits and give each a verdict** (on point / background / not relevant) in
   the audit doc's literature section. The score is topical proximity, not relevance.
3. **Write for the next question at ingest time.** The scan can only find what the record
   says, so give each new entry a brief, a manifest narrative or candidate statements written
   in the general terms of its results, not only in the words of the question that brought
   it in. A referenced (fair-use) entry carries its result index for the same reason.
4. **Report what the re-scan found** in the usefulness report below, as "re-found": an old
   document that helps the new question counts the same as a new one.

The process is `processes/content/evidence-gathering-and-provenance.bpmn`
(`Task_RescanLibrary` first, `Task_UsefulnessReport` last).

## Integration with Other Skills

| Skill | Integration point |
|-------|-------------------|
| `paper-importer` | Delegates Phase 5 generation for academic papers |
| `content-validation` | Validates generated content objects |
| `editor` | Reviews generated narrative content |
| `scientific-accuracy` | Checks extracted statements |
| `ontologist` | Maps terminology to glossary |

## Resuming Partial Processing

The `intake.json` pipeline stage tracks where processing stopped.
To resume:

1. Read `intake.json` → check `pipeline.stage`
2. Skip completed stages
3. Continue from the current stage
4. Update `intake.json` after each stage

This allows multi-session processing of large documents.

## Checklist

Before marking intake complete:

- [ ] Licence checked: full ingest only for CC BY / CC0 / public domain / written permission; otherwise the `referenced` kind
- [ ] Raw files committed to `library/<document-id>/` (redistributable sources only; PDFs of others stay in qou-private)
- [ ] `intake.json` has complete metadata
- [ ] `extracted-text.md` reviewed for OCR errors
- [ ] `extracted-blocks.json` reviewed and confirmed by user
- [ ] All content objects generated with correct builders
- [ ] Blocks tagged with `["imported", "source:<document-id>"]`
- [ ] Chapter/section structure matches document
- [ ] Cross-references mapped to `uses[]`
- [ ] `intake.json` stage set to `generated`
- [ ] Content validation passes (`content_validate`)
- [ ] Research-project ingest: usefulness report sent to the project and written in the audit doc (§Usefulness report)
