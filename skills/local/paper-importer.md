---
name: paper-importer
roles: [collaborator, owner]
description: >
  Import external papers from PDF, LaTeX, or arXiv into the content object system.
  Scans for theorems, definitions, propositions, lemmas, and other formal environments.
  Generates .ts manifests and .md content files, optionally creates .lean stubs with
  sorry-bridged proofs citing the original source. Integrates with proof-writer skills
  so imported theorems can inform and accelerate formalization of the main paper.
allowed-tools: Read Write Edit Bash Grep Glob Agent WebFetch
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/change-set.schema.json
---

# Paper Importer

> **Bib human-review integration (2026-06-09).** When importing a paper whose
> results back a `references.ts` entry, place the formalisation in a **per-paper
> Lean package** (wrap, don't duplicate, any overlap with QOU results) and drive
> the ref's status through [`local/bib-human-review`](bib-human-review.md)
> (`source-in-repo` once the cited passage is identified → `validated` after
> source-match + bib validation). The on-photo automation lives in
> [`local/bib-photo-ingestion-watcher`](bib-photo-ingestion-watcher.md).

> **Triage first (2026-08-08).** Most uploads should not become content
> blocks. Before importing, run
> [`local/paper-relevance-triage`](paper-relevance-triage.md) to decide
> whether the paper is worth importing at all and what it would attach to.
> Import is the action a triage *proposes* (`new-block`), not the default
> disposition of an upload. The triage's verdict and proposed actions live in
> the source ledger, `test/attestations/bib-verification/`.

> **Public-repository PDF policy (owner ruling 2026-11-24).** Third-party
> copyrighted `.pdf` binaries are **not** committed to `library/` in the public
> repository. After local extraction (`structure.json`, `manifest.jsonld` with its summary `narrative`,
> `sections/*.md`, `ocr/`, `candidates.json`, `blocks/*.jsonld`), remove the
> third-party `.pdf` binary (`git rm` if tracked) before opening a PR, while
> keeping 100% of the derived `library/<paper-id>/` metadata, summaries, and
> sections intact. The Recycle Bin is in the same repository, so such a PDF
> does not go there; a tracked one is deleted only under an owner consent
> entry in `docs/coordination/deletion-consent.json` (owner, 2026-12-03,
> [`fsh-guts-recycle-bin`](fsh-guts-recycle-bin.md)). A PDF that was never
> committed is not a KG deletion. **Exception:** works authored or co-authored by Frederick
> Leitner (**Leitner**, **Leitner–Pawloski**, **Foth–Leitner** — e.g.
> `library/arxiv-math-0104104v3/0104104v3.pdf`,
> `library/arxiv-math-0409565v2/0409565v2.pdf`, and
> `library/arxiv-math-0602138v1/0602138v1.pdf`) retain their `.pdf` binaries in
> `library/`.

## Overview

This skill imports external mathematical papers into the content object
system. It handles three input formats:

1. **PDF upload** — stored in `library/<paper-id>/`, OCR/text-extracted
2. **LaTeX source upload** — stored in `library/<paper-id>/`, parsed directly
3. **arXiv reference** — fetched via arXiv API, source downloaded to `library/`

The output is a new paper directory under `content/` with properly typed
content objects (.ts + .md triples), ready for formalization.

## When to Use This Skill

- User says "import paper", "add paper from arXiv", "upload PDF/LaTeX"
- User provides an arXiv ID (e.g. `2301.12345`) or URL
- User wants to incorporate external results into the formalization
- Proof-writer skills need to reference external theorems

## Import Pipeline

### Phase 1: Acquisition

| Source | Action |
|--------|--------|
| PDF file | Place temporarily in `library/<paper-id>/<name>.pdf` for extraction; **remove third-party `.pdf` binary before committing** (retain `.pdf` only for Leitner / Leitner–Pawloski / Foth–Leitner works) |
| LaTeX file(s) | Store in `library/<paper-id>/` preserving structure |
| arXiv ID | Fetch metadata via API, extract sections/candidates to `library/<paper-id>/` |

**Sandboxed cloud sessions: fetch arXiv through `export.arxiv.org` (owner, 2026-11-30).**
It is reachable where `arxiv.org` is not; see
[`sandbox-egress.md §arXiv via export.arxiv.org`](sandbox-egress.md#arxiv-via-exportarxivorg-owner-2026-11-30)
for the recipe (API metadata, `/pdf/`, `/src/`, 3 s between requests).
Use it before queueing anything on a normal-network machine.

**MCP fetch path (added 2026-05-22):** when the session
network allows `arxiv.org`, use the `paper-search-mcp` MCP server
rather than raw `curl` / `WebFetch`:

| Tool | Use for |
|------|---------|
| `paper-search-mcp.search_arxiv(query=…)` | resolve an author/title to an arxiv ID + canonical metadata (title, authors, year, abstract, primary category) — feeds `import-meta.json` |
| `paper-search-mcp.download_arxiv(arxiv_id, output_dir="library/<paper-id>/")` | fetch the PDF to `library/` with the canonical arxiv-id-named filename — single call, no shell |
| `paper-search-mcp.read_arxiv_paper(arxiv_id)` | parsed text body for downstream environment extraction (Phase 2) — useful when PDF OCR is brittle |
| `openalex-paper-search.get_work(doi=…)` | metadata-only path for papers without an arxiv preprint (paywalled or pre-arxiv era) — fills the same `import-meta.json` shape |

Sandboxed sessions (Claude-Code-on-the-web with the github-only
allowlist) cannot reach `arxiv.org` / `api.openalex.org`; the MCP
servers stay configured but fail soft. In those sessions, fetch arXiv
papers from `export.arxiv.org` (above); for non-arXiv sources only, queue
the actual fetch onto `scripts/upload-bib-papers.sh` running on a
normal-network machine (handoff documented in
[`bib-qa.md §Batch intake pipeline`](bib-qa.md#batch-intake-pipeline)).

All uploads are committed to the repo under `library/` for reprocessing.
Metadata is stored in `library/<paper-id>/import-meta.json`:

```json
{
  "source": "arxiv",
  "arxivId": "2301.12345",
  "url": "https://arxiv.org/abs/2301.12345",
  "title": "...",
  "authors": ["..."],
  "fetchedAt": "2026-03-22T...",
  "format": "latex",
  "files": ["main.tex", "macros.tex", "..."]
}
```

### Phase 2: Environment & Claim Extraction (Math + Logic vs Science + Empirical Evidence)

Stage-B extraction (`folio-assistant/cat-harness-tools/scripts/extract-candidates.py` with `folio-assistant-sci/scripts/extractors/math-environments.py`) scans `sections/*.md` to populate `library/<paper-id>/candidates.json` (`ingest-candidates/v1`) and typed `blocks/*.jsonld` nodes. Every extracted candidate records its **epistemic domain** (`claim_domain`), **warrant kind** (`evidence_kind`), and **where the supporting proof or evidence lives** (`evidence_location`, `evidence_locator`, `external_refs`, `proof_excerpt`, `quantitative_values`):

- **Math claim + deductive logic (`claim_domain: "math"`)**:
  - `evidence_kind`: `"deductive-proof"`, `"axiomatic-definition"`, `"conjectural"`, or `"explanatory"`.
  - `evidence_location`: `"in-paper"` (proved in this paper via an immediate `Proof.` block, deferred `"proved in Section 4"`, or inline argument), `"elsewhere"` (attributed to an external paper such as `Theorem 2.2 (Rumer, Teller, Weyl)` or `"Proof. See [14, Thm. 3.1]."`), `"both"`, or `"none"`.
  - `route_to`: `"formalizer"`.
- **Science claim + empirical / computational / analytic evidence (`claim_domain: "science"`)**:
  - `evidence_kind`: `"empirical-measurement"` (experimental observations and physical constants with error bars), `"computational-simulation"` (lattice QCD+QED, Monte Carlo, *ab initio* numerical evaluations), or `"analytic-derivation"` (dispersion relations, sum rules, effective Lagrangians, 1-loop radiative formulas).
  - `evidence_location`: `"in-paper"`, `"elsewhere"` (citing external datasets/papers `[4]`, PDG, CODATA), or `"both"`.
  - `route_to`: `"compute-check"` for empirical and numerical claims (cross-checked against witnesses and comparison paragraphs, never wired into formal Lean theorems as axioms) and `"formalizer"` for analytic derivations.
- **Claim-level citation & Lean proof mandate (`block_iri`, `claim_id`, `lean_status`, `needs_lean_proof`)**:
  - Every candidate carries `block_id`, `block_iri` (`library/<doc-id>/blocks/<block-id>`), and `claim_id` (`<doc-id>#<kind>:<number>`). When citing an ingested paper in QOU, link to the specific result/claim (`block_iri` / `claim_id`), not just the paper.
  - Every formalizable `"math"` claim carries `lean_status`, `lean_decls`, and `needs_lean_proof`. When QOU **cites** a math claim, escalate it ([`cited-result-escalation`](../../folio-assistant-sci/skills/content/folio-paper-adapter/cited-result-escalation.md), owner 2026-11-28): state it in Lean as a named hypothesis (`class …Hypothesis : Prop`) whose doc comment says `Cited result: <claim_id>` at minimum, then prove it (a theorem with the same link). Never a `sorry`, never an `axiom`. A claim whose `evidence_location` is `elsewhere`/`both` builds on the external result's own node, escalated too. Report the rung of every cited result with `python3 scripts/library-claim-citation-audit.py` (runs the platform Tool `cited-result-audit`).

Scan LaTeX source (or extracted text from PDF) for formal environments:

```
\begin{theorem} ... \end{theorem}       → TheoremBlock
\begin{definition} ... \end{definition} → DefinitionBlock
\begin{proposition} ... \end{proposition} → PropositionBlock
\begin{lemma} ... \end{lemma}           → LemmaBlock
\begin{corollary} ... \end{corollary}   → CorollaryBlock
\begin{conjecture} ... \end{conjecture} → ConjectureBlock
\begin{example} ... \end{example}       → ExampleBlock
\begin{remark} ... \end{remark}         → RemarkBlock
\begin{proof} ... \end{proof}           → ProofBlock
```

Also extract:
- `\label{}` → used for cross-references
- `\ref{}` / `\cite{}` → mapped to `uses[]` dependencies
- Sectioning (`\section{}`, `\chapter{}`) → chapter/section structure
- Custom theorem environments (`\newtheorem{thm}` etc.)

**Important**: This phase requires user interaction. Present extracted
blocks to the user for review before committing:
- Show count of each kind found
- Let user preview, rename, skip, or re-classify blocks
- Let user define the paper ID and chapter structure

### Phase 3: Content Object Generation

For each confirmed block, generate:

1. **`.ts` manifest** — using `folio/schema/builders.ts`:
   ```typescript
   import { theorem } from "../../schema/builders";
   export default theorem({
     label: "thm:imported-main-result",
     title: "Main Theorem (Smith 2024)",
     uses: ["def:imported-widget"],
     tags: ["imported", "arxiv:2301.12345"],
     meta: {
       source: "arxiv:2301.12345",
       originalLabel: "thm:main",
       originalSection: "3.2",
       importedAt: "2026-03-22T..."
     }
   });
   ```

2. **`.md` content** — the environment body converted from LaTeX to
   project markdown conventions:
   - Inline math: `$...$` (preserved)
   - Display math: `$$...$$`
   - Complex TeX: fenced ` ```tex ` blocks
   - Cross-refs: `[text](#label)` with imported prefix

### Phase 4: Lean Stub Generation (Optional, User-Confirmed)

User selects which blocks to formalize. For each:

1. Generate `.lean` file with declaration stub + `sorry`:
   ```lean
   -- Imported from: arXiv:2301.12345, Section 3.2
   -- Ref: [smith2024] https://doi.org/10.xxxx/xxxxx

   /-- Main theorem from Smith (2024). -/
   theorem imported_main_result : ... := by
     sorry
   ```

2. Update `.ts` manifest (use the package-qualified `ref` URI; see
   `folio-assistant/schemas/lean-packages.ts` for package names):
   ```typescript
   lean: { ref: "qou:QOU.Imported.Smith2024.imported_main_result" },
   status: "stated"
   ```

3. Every `sorry` MUST have a `-- Ref:` comment citing the source paper.

### Phase 5: Todo Suggestions (NOT Auto-Created)

The importer **suggests** todos to the user but does NOT create them
automatically. Suggestions are presented in the UI for user confirmation:

- "Formalize proof of [thm:imported-X]" — when a theorem has no .lean
- "Verify statement of [def:imported-Y]" — for all imported definitions
- "Connect [thm:imported-Z] to existing [thm:main-result]" — when
  dependency analysis suggests a relationship
- "Add CSL-JSON entry for [source]" — if citation not in references.ts

Only when the user explicitly confirms a suggestion does it become a todo
in the feedback system.

## Integration with Proof-Writer Skills

### How proof-writers use imported papers

The `formalizer`, `proof-triage`, and `category-theory` skills can:

1. **Search imported blocks** via `tags: ["imported"]` filter
2. **Reference imported theorems** in `uses[]` of main paper blocks
3. **Look up original context** via `meta.source` and the upload files
4. **Cite sorry'd proofs** with the imported paper's reference

### Cross-paper dependency tracking

When a block in one paper `uses` a block from another paper, use
**qualified references** with the target paper's directory name:

```typescript
// In quantum-observable-universe paper, referencing unital-groebner-bases
export default proposition({
  label: "prop:pawlowski-leitner-basis",
  uses: [
    "rem:spin-half-representation",           // same paper (bare label)
    "unital-groebner-bases:cor:pbw",          // cross-paper (paper-dir:label)
  ],
});
```

**Syntax:**
- Same paper: bare label (`"def:foo"`)
- Same folio: `"paper-dir:label"` (`"unital-groebner-bases:cor:pbw"`)
- External folio: full URL (`"https://folio.example.org/viewer/#/view/paper-id"`)

The validation pipeline (`uses-resolve` in `constraints.ts`) skips
qualified refs — they are resolved at folio level, not per-paper.

### Folio registration and viewer URL

Every imported paper must be registered in `folio/folio.ts`:

```typescript
paperRef({
  dir: "unital-groebner-bases",
  title: "Unital Gröbner Bases over Arbitrary Commutative Ground Rings",
  url: "/viewer/#/view/unital-groebner-bases",  // viewer route
  tags: ["algebra", "groebner-basis"],
}),
```

The `url` field enables:
- Cross-paper link resolution in the viewer
- CSL-JSON `URL` field for folio-hosted citations
- Read-only import of external folios for referencing

### Bibliography integration for imported papers

When the imported paper has a folio viewer URL, include the URL
in its CSL-JSON entry in `folio/schema/references.ts`:

```typescript
ref({
  id: "leitnerpawloski2004",
  type: "article-journal",
  author: [
    { family: "Leitner", given: "Fred" },
    { family: "Pawlowski", given: "Jan" },
  ],
  title: "On the morphisms of non-commutative formal groups",
  issued: { "date-parts": [[2004]] },
  URL: "https://arxiv.org/abs/math/0409565",
}),
```

The dependency graph links across papers. Proof-writers can traverse
this to understand what external results are being relied upon.

### Imported theorem discovery

Proof-writers should check imported papers when:
- Stuck on a sorry → search imported blocks for relevant lemmas
- Planning formalization → check if imported results provide shortcuts
- Writing proofs → `uses[]` chain may lead to an imported theorem

Use the tag filter: `tags.includes("imported")` on any block search.

## arXiv Integration

### Fetching papers

```
GET https://export.arxiv.org/api/query?id_list=2301.12345
```

Returns Atom XML with title, authors, abstract, categories.

### Source download

```
GET https://export.arxiv.org/src/2301.12345
```

(`/e-print/` on export.arxiv.org redirects to `/src/`; `arxiv.org` is blocked in cloud sessions.)

Returns `.tar.gz` of LaTeX source (when available).

### Metadata extraction

Parse the Atom response for:
- Title, authors, abstract
- DOI (if available)
- Categories (math.AG, hep-th, etc.)
- Published/updated dates

## Bibliography Integration

When importing, check `folio/schema/references.ts` for existing entry:
- If found, use that citation key
- If not found, add a `ref()` entry (user confirms)
- After adding, run `bun run export-bibtex` to regenerate `references.bib`

Generated CSL-JSON entry in `references.ts`:
```typescript
ref({
  id: "smith2024",
  type: "article-journal",
  title: "On the Structure of Quantum Widgets",
  author: [
    { family: "Smith", given: "Alice" },
    { family: "Jones", given: "Bob" },
  ],
  "container-title": "arXiv preprint",
  issued: { "date-parts": [[2024]] },
  note: "arXiv:2301.12345",
}),
```

## File Organization

```
library/
  <paper-id>/
    import-meta.json          ← source metadata
    original.pdf              ← uploaded PDF (if applicable)
    main.tex                  ← LaTeX source (if applicable)
    *.tex                     ← additional source files
    extracted-blocks.json     ← extraction results (cached)

content/
  <paper-id>/
    <paper-id>.ts             ← paper manifest
    imported-<source>/
      imported-<source>.ts    ← chapter manifest
      <block-name>.ts         ← content object manifests
      <block-name>.md         ← content markdown
      <block-name>.lean       ← Lean stubs (when requested)
```

## Checklist

Before completing an import:

- [ ] Source files stored in `library/<paper-id>/` with `import-meta.json`
- [ ] User has reviewed and confirmed extracted blocks
- [ ] All `.ts` manifests use correct builders and label prefixes
- [ ] All `.md` files follow project markdown conventions
- [ ] All blocks tagged with `["imported", "<source-ref>"]`
- [ ] `meta.source` populated on every imported block
- [ ] CSL-JSON entry exists in `folio/schema/references.ts` (or suggested to user)
- [ ] Any `.lean` files have `sorry` with `-- Ref:` citations
- [ ] `.ts` manifests have `lean.ref` URI set for definition blocks
- [ ] Todo suggestions presented to user (NOT auto-created)
- [ ] Chapter manifest references all blocks in order
- [ ] Paper manifest added to `folio/folio.ts` (or existing paper updated)

## Paper → Lean: steps proved on Foth–Leitner 2003 (2026-12-04, issue #11246)

Owner request: take one paper fully into Lean, with every external citation a
cited `sorry`, and the Lean in its own package and Lean sub-KG. The run that did
it, and what to repeat.

**Input:** a `library/<doc-id>/` entry, its TeX source if held, and the author's
permission to publish the PDF if the author is the requester (record it in
the `note` field of `library/<doc-id>/licence.json` and `docs/coordination/owner-rulings.md`;
a permission note, never a licence change). **Output:** a Lake package
`folio/<key>-<slug>/lean/`, bibliography entries for every cited work, and a list
of proposed errata for the author.

1. **Check mechanically before formalising.** Recompute every table, sign and
   small example numerically (a short script is enough). On this paper that found
   two sign errors in the 𝔰𝔭(2) commutator table and a counterexample to Lemma 3.6
   before any Lean was written.
2. **State errata as theorems.** Prove the corrected statement, and prove the
   printed one false under an explicit hypothesis (`(4 : R) ≠ 0`), e.g.
   `paper_comm_S_E_false`. Never silently correct the paper in Lean; the author
   adjudicates.
3. **One `Cited` module holds every `sorry`.** Each states the cited result
   exactly as the paper uses it, with `-- Ref: [key]`. A claim the paper makes
   without proof or citation is cited to the paper itself and flagged. Check
   `#print axioms`: `sorryAx` must appear only under `Cited`.
4. **Generic base ring (§7c).** Matrix algebra over any `Ring R`; quaternion
   identities over `ℍ[R]` with `[CommRing R]`; `ℝ` only where the paper needs it.
   Mathlib's `Matrix.unitaryGroup` needs a commutative ring, so `Sp(n)` is
   `unitary (Matrix n n ℍ[ℝ])`.
5. **Register the package** in four places: root `lakefile.toml` `[[require]]`,
   `lake-manifest.json` path entry, `schemas/lean-packages.ts`, and a
   `lean-<key>` subgraph in `qou.json` (one Lean sub-KG per package, owner
   2026-11-24).
6. **Verify lean-direct**, never `lake build` (it evicts the cache). Missing
   Mathlib oleans are built from source one module cone at a time.

**Defects found in the upstream ingestion tools** (not in this repo; recorded
on #11246 for the owning repos):

- `cat-harness-tools/scripts/pdf-structure.py` keeps only the **first** byline
  line (`author_lines.append(l); break`), so a paper with one author per line
  records one author. Here `authors_raw` is "Philip Foth"; Leitner is missing.
- `folio-assistant-sci/scripts/extractors/math-environments.py` matches only
  PDF-style "Proposition 3.1." paragraph heads. When sections are TeX source it
  misses `\begin{prop}` and every other `\newtheorem` environment: 17 such
  environments here, 0 candidates extracted. A fix reads the source's
  `\newtheorem{env}{Name}` declarations and maps each `env` to its kind.
