---
name: paper-importer
roles: [collaborator, owner]
description: >
  qou overlay of the folio-assistant-sci `paper-importer` skill: import a
  paper from PDF, LaTeX or arXiv as content blocks. Holds only qou's triage
  step, its rule on third-party PDFs, its folders and what one full import
  into Lean taught.
allowed-tools: Read Write Edit Bash Grep Glob Agent WebFetch
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/change-set.schema.json
---

# Paper Importer (qou overlay)

**Follow the sci skill first:**
[`folio-assistant-sci/skills/content/folio-paper-adapter/paper-importer.md`](../../folio-assistant-sci/skills/content/folio-paper-adapter/paper-importer.md)
(`skill_fetch("paper-importer")`).
It has the import pipeline, the Lean rules for cited results and errata, the
cross-paper references and the checklist. This file holds only what is qou's;
where the two differ on a qou rule, this file wins. Read `content/` in the sci
skill as `folio/`.

## Before importing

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

- **Folder.** Read `uploads/<paper-id>/` in the sci skill as
  `library/<paper-id>/`. A PDF is there only while it is being extracted.
- **Human review** of the reference is
  [`bib-human-review`](bib-human-review.md); uploaded page photos go through
  [`bib-photo-ingestion-watcher`](bib-photo-ingestion-watcher.md).

**Sandboxed cloud sessions: fetch arXiv through `export.arxiv.org` (owner, 2026-11-30).**
It is reachable where `arxiv.org` is not; see
[`sandbox-egress.md §arXiv via export.arxiv.org`](sandbox-egress.md#arxiv-via-exportarxivorg-owner-2026-11-30)
for the recipe (API metadata, `/pdf/`, `/src/`, 3 s between requests).
Use it before queueing anything on a normal-network machine.

Other sources that the session cannot reach are queued as
[`bib-qa.md`, Batch intake pipeline](bib-qa.md#batch-intake-pipeline) says.

### Phase 2: Environment & Claim Extraction (Math + Logic vs Science + Empirical Evidence)

Stage-B extraction (`cat-harness-tools/scripts/extract-candidates.py` with `folio-assistant-sci/scripts/extractors/math-environments.py`) scans `sections/*.md` to populate `library/<paper-id>/candidates.json` (`ingest-candidates/v1`) and typed `blocks/*.jsonld` nodes. Every extracted candidate records its **epistemic domain** (`claim_domain`), **warrant kind** (`evidence_kind`), and **where the supporting proof or evidence lives** (`evidence_location`, `evidence_locator`, `external_refs`, `proof_excerpt`, `quantitative_values`):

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

## A whole paper into Lean: what the Foth–Leitner 2003 run taught

Issue #11246, 2026-12-04, at the owner's request. The input is a
`library/<doc-id>/` entry, its TeX source if held, and the author's permission
to publish the PDF if the author is the requester (record it in the `note`
field of `library/<doc-id>/licence.json` and in
`docs/coordination/owner-rulings.md`; it is a permission note, never a licence
change). The output is a Lake package `folio/<key>-<slug>/lean/`, bibliography
entries for every cited work and a list of proposed errata for the author.

1. **Check mechanically before formalising.** Recompute every table, sign and
   small example numerically (a short script is enough). On this paper that
   found two sign errors in the 𝔰𝔭(2) commutator table and a counterexample to
   Lemma 3.6 before any Lean was written.
2. **Errata are pairs**, as Phase 4b of the sci skill says. Never silently
   correct the paper in Lean; the author adjudicates.
3. **Cited results.** That run put every one in a single `Cited` module as a
   `sorry` with a `-- Ref:` line. The rule is now Phase 4 of the sci skill: a
   named hypothesis first, then a proof. A claim that the paper makes without
   proof or citation is cited to the paper itself and flagged.
4. **Generic base ring** ([`qou-lean-rules`](qou-lean-rules.md) §7c). Matrix
   algebra over any `Ring R`; quaternion identities over `ℍ[R]` with
   `[CommRing R]`; `ℝ` only where the paper needs it. Mathlib's
   `Matrix.unitaryGroup` needs a commutative ring, so `Sp(n)` is
   `unitary (Matrix n n ℍ[ℝ])`.
5. **Register the package** in four places: root `lakefile.toml`
   `[[require]]`, the `lake-manifest.json` path entry,
   `schemas/lean-packages.ts`, and a `lean-<key>` subgraph in `qou.json` (one
   Lean sub-KG per package, owner 2026-11-24).
6. **Verify with lean-direct**, never `lake build`, which evicts the cache.
   Missing Mathlib oleans are built from source one module cone at a time.

Two defects of the ingestion tools that the run found are recorded on that
issue: only the first byline line is read as an author, and `\newtheorem`
environments of a TeX source are not matched. Check both by hand until they
are fixed.
