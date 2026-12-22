---
name: qou-content-architecture
description: "How qou's content is laid out: content-object triples, type system, pipeline, key files, bibliography, dependency graph, cross-paper references, markdown and TeX authoring patterns, formalization status and to-dos, authorNotes, and the project structure."
roles: [collaborator]
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
---

# QOU content-object architecture

> Moved verbatim from qou `AGENTS.md` (issue #10342, 2026-11-29). Relative links are rebased to this file location.

### 3. Every result block is exactly one of three things (owner, 2026-12-07) — STRICT

A result block (`thm:`, `prop:`, `lem:`, `cor:`, and any block that asserts a
result) is exactly one of:

1. **Proved:** a narrative statement, a narrative proof, and a Lean proof that
   is consistent with both and not vacuous (no `sorry`, no self-assumption, no
   `True`, no hypothesis that restates the claim). The narrative proof explains
   (`req-narrative-proof-exposition`; skill
   [`proof-narrative-lean-equivalence`](proof-narrative-lean-equivalence.md)).
2. **Conjecture:** stated as a `conj:` block, with tracking beans (the owner's
   "stories") for the work that would prove or refute it.
3. **Cited:** a citation to an external paper that proves it (a `sorry` in its
   Lean sibling carries that citation, `qou-lean-rules` §1).
   A citation counts as a proof, and it must carry a bean to formalise the
   cited result in Lean (owner, 2026-12-11, verbatim: *"external citation
   counts as a proof.... but then needs bean to formalize in lean"*): name the
   bean in `tracking: [...]` or in the block's status author note.

A block that claims a result and is none of the three is a defect; the fix is
to prove it, restate it as a conjecture with beans, or cite the external proof.
The existing backlog is never gated, and the commit hook only warns. A NEW
structural gap, or a new missing, stale or disagreeing narrative–Lean agreement
verdict, blocks in the merge queue through `strangler-ratchet-diff.py` (owner card
18:47:39Z, *"Three-way check plus agreement ratchet"*).
Owner, verbatim (18:08–18:09Z): *"we need to start putting in a commit check
that a results schema has all of the narrative statement, the narrative proof
and a lean proof and that they are consistent"*; *"It can't be an explicit gate
because we might not have approved, but in that case, there should be proper
stories and it should be stated as a conjecture or there should be a citation to
an external paper"*; *"This is for offering, review/post publication QA"*.

The rule applies at all three stages:

| Stage | Where | Skill |
|---|---|---|
| Authoring | writing or changing a block and its Lean | [`md-authoring`](md-authoring.md), [`formalizer`](formalizer.md) |
| Review | PR review of a changed block | [`content-block-review`](content-block-review.md), [`proof-narrative-lean-equivalence`](proof-narrative-lean-equivalence.md) |
| Post-publication QA | the QA run on `main` after merge | [`proof-integration-watcher`](proof-integration-watcher.md), [`qou-qa-gates`](qou-qa-gates.md) |

Illustrations are one more content type in the same authoring, review and
adjudication cycle (owner, 2026-12-07): requirements first (`need`,
`spec.mustShow`, `spec.claims`), a blind critical review by a reviewer panel and a
cold reader, feedback rounds, and the author's choice among mock-ups on a card.
The process is core `visual-development` (`visual-development.bpmn`); a figure's
caption claims obey the trichotomy above (`proved`, `cited` or `conditional`). No
parallel qou process.

The checker is `scripts/result-completeness-ratchet.py`, with its skill
`result-completeness`, in PR #13040 (a strict row of `scripts/lean-qa.py`; a
conjecture names its beans in a `tracking: [...]` field or a bean id in its notes). It runs
at authoring (`--paths <block files>`, and `lean-qa.py --fast` through
`check-sidecars.sh`), at commit (warn only), in the merge queue
(`strangler-ratchet-diff.py`, blocking on new violations) and after publication (`lean-qa.py --all` on
`main`). Until it lands, apply the rule by hand at each stage.

### 4. Formalization status is derived, not stored

Formalization status (`not_started`, `stated`, `has_sorry`, `proved`,
`mathlib_ok`) is **not stored in `.ts` manifests**. It is derived at
build time by CI scripts from `.lean` file content and Lean build output,
and is never written back to a manifest (the legacy
`proof-objects.json` index was retired to the Recycle Bin on 2026-12-22 (fsh-guts `retired-legacy-indexes/`)). Agents must **never** add a `status`
field to content block `.ts` files.

### 4a. TodoItem lifecycle rules

Content TODOs are **external to paper content**. They live in `todos/`
(gitignored — survives branch switches), referencing content blocks via
`targetLabel`. This keeps the paper source clean and avoids confusion
between scholarly content and work-tracking metadata.

```
todos/                           ← gitignored
  content-todos.ts               ← content-related todos
  infra-todos.ts                 ← infrastructure todos (optional)
```

The `TodoItem` type is defined in `folio-assistant/cat-harness/schemas/types.ts` for reuse,
but no `todos` field exists on any content block type or schema.

The MCP server serves todos at `/api/todos` (JSON) and `/todos` (HTML
dashboard). The `check-todos.sh` SessionStart hook summarizes open
items at the start of each session.

| Action | Who may do it |
|--------|--------------|
| **Create** a TodoItem | Agent or human |
| **Update** status to `in_progress` | Agent or human |
| **Resolve / close** a TodoItem (`resolved`, `wontfix`) | **Human only** |
| **Remove** a TodoItem from the array | **Human only** |

Agents **must never** set a TodoItem's status to `resolved` or `wontfix`,
and **must never** delete a TodoItem. The author verifies completion —
even after a commit has been made — and closes the item themselves.
Agents may add new TodoItems and may move items to `in_progress`, but
closing is always a human action.

### 4d. Author notes vs. scholarly prose — `authorNotes` field (STRICT)

> **The paper keeps no history of its own construction (owner, 2026-12-07).**
> Verbatim (15:40:42Z): *"We don't need things in the paper that were historical
> only relative to the construction of the paper itself. Those are more like
> audit logs. It's only historical if it's referencing external as prior art or
> something like that"*. A superseded reading, an "old wording" or
> "earlier drafts said" note, or a `refined-framing` note that records how a
> statement changed is **not** kept in the block or its `authorNotes`: retire the
> old text to fsh-guts ([`fsh-guts-recycle-bin`](fsh-guts-recycle-bin.md)) and
> let the git history and the audit doc carry it. A historical remark stays only
> when it cites external prior art. `authorNotes` remain for the block's
> current status and caveats. Older rulings that say "old wording kept in an
> author note" now mean "old wording retired to fsh-guts".

> **Implementation tracking note.** The `authorNotes` schema field,
> the `WITH_AUTHOR_NOTES=1` render flag, and the `one-voice-audit`
> Category H "Banner-in-prose" rule described below are introduced
> by **PR #1098** (banner-to-authorNotes migration). This §4d
> document landed via PR #1105 alongside it. If the referenced infra
> isn't yet on `main` (e.g., `AuthorNote` interface missing from
> `folio-assistant/schemas/types.ts`), wait for PR #1098 to merge
> before authoring against this convention. Once both PRs are on
> main, this note can be removed in a follow-up.

Author-tracking notes (status, caveats,
deprecation pointers; not construction history, see the box above) belong in the **`authorNotes`** metadata field
on the block's `.ts` manifest — NOT in the scholarly prose of the
`.md`. Per AGENTS.md "User accessibility" + `local/one-voice-audit`
Category H ("Banner-in-prose"): status leaks in prose are a one-voice
violation.

Schema (in `folio-assistant/schemas/types.ts`):

```ts
export interface AuthorNote {
  kind: "status" | "caveat" | "note" | "refined-framing" | "deprecated";
  date?: string;  // ISO YYYY-MM-DD recommended
  body: string;   // markdown, treated as block prose
  see?: string;   // optional link to follow-up
}
```

`BlockBase.authorNotes?: AuthorNote[]`.

> **✅ LIVE STATE (verified 2026-09-05): all four kinds accept every base
> field. `authorNotes` on a `prose` / `table` / `equation` / `diagram` block
> WORKS — write it.** The rest of this box is the history of a defect that is
> now closed in the product; read it for the mechanism, not for the state.
>
> Verified by **parse**, not by grep: `ProseSchema` / `EquationSchema` /
> `DiagramSchema` / `TableSchema` each `safeParse` a block carrying
> `authorNotes`, `defines`, `cites` and `computation` and **retain** every one.
> The fix is `folio-assistant` **`a117daa`** (2026-09-03, *"Four block kinds
> restated BlockBase instead of extending it"*), confirmed an ancestor of that
> repo's `main`.
>
> **🛑 Why this box opened for months with the opposite claim, and why the
> ordering matters.** The two paragraphs that used to lead were a 🛑 asserting
> *"every block kind accepts it is FALSE, and the field is dropped in
> silence"*, retracted nine lines below. An agent reading top-down met the
> false claim first and stopped — the same *heading-contradicts-its-own-body*
> defect this document already had to fix once, in the Phase-4 merge-gate
> table. **The live state now leads; the history follows.** Superseded text,
> kept because the mechanism is still worth reading: four content-block kinds
> had zod schemas declared as standalone `z.object({...})` rather than
> `BlockBaseSchema.extend({...})`, so they restated a *subset* of the base
> fields; a zod object is non-strict, so a note written on one of those blocks
> validated clean and **vanished**. `folio-assistant` granted `authorNotes` to
> all four by hand on 2026-08-24 (bean `folio-assistant-5nle`), which fixed
> that one field and left the mechanism — see the structural note below.
>
> **🛑 And the "fixed" rows in the table below were written AHEAD of the
> evidence.** That table is dated 2026-09-03 and states its basis as
> `folio-assistant` `93e476b`. `93e476b` is dated **2026-08-31** and does
> **not** contain `a117daa` — so at the moment those rows were written, the
> fix they call *"fixed — folio-assistant#164"* had not landed. The rows are
> true **today**, and this line is not a retraction of them; it is a note that
> they were forward-looking claims about an unmerged PR, which is precisely
> the *"fixed on a branch, not in the product"* move that bean `qou-3v8h`
> refused to close on. State what has landed, or say it has not.
>
> **This document could not have known, and that is the reusable lesson: the
> validator you ran is the validator in the clone.** The count that produced
> the table below was taken against a `folio-assistant` checkout at
> `e1030e8` — itself already behind `main`. The same qou tree, validated
> against `main`, reports **six** warnings of which **five are invented field
> names** and exactly **one** is a schema gap. Re-measure with
> [`scripts/setup-folio-assistant.sh`](../../scripts/setup-folio-assistant.sh) and
> `git -C folio-assistant log --oneline -1` before quoting any figure here.
>
> **Live state, measured 2026-09-03 against `folio-assistant` `93e476b`:**
>
> | class | count | status |
> |---|---|---|
> | invented field names (`is_mathematics` ×3, `probe`, `consumers`) | 5 | **fixed** — qou #6501 |
> | schema gap: `prose:knot-periodic-table` drops `computation` | 1 | **fixed** — folio-assistant#164 |
> | `authorNotes` dropped | **0** | fixed upstream 2026-08-24 |
>
> 🛑 **That table measured a platform THIS REPO DOES NOT RUN, and the row above
> is not true here (corrected 2026-09-06, bean `qou-lq8g`).** `93e476b` is
> unpinned `folio-assistant` `main`. The platform this repo actually validates
> against is the SHA in
> [`.folio-assistant-pin`](../../.folio-assistant-pin) — **`428ca5c`, dated
> 2026-08-23 09:52** — and the upstream grant `affcec4` (*"schema: grant
> `authorNotes` to prose, equation, diagram and table"*) landed **after** it.
>
> Measured against the pin on 2026-09-06, on a clone
> `scripts/setup-folio-assistant.sh` had just created:
>
> | class | count against the PIN |
> |---|---|
> | `authorNotes` dropped | **5** |
> | `computation` dropped (`prose:knot-periodic-table`) | **1** |
>
> — the same six fields, in the same blocks, that the superseded text below
> lists. Both halves are true and describe different platforms.
>
> **The re-measure instruction three lines up is what produces the
> disagreement, not what resolves it.** It says to re-run
> `scripts/setup-folio-assistant.sh` before quoting any figure — and that
> script installs the **pinned** platform, so an agent following it lands on
> `428ca5c` and sees five warnings a corpus-grep tells them were fixed.
>
> **Do NOT "fix" this by pointing the setup script at `main`.** The pin is
> deliberate, and its rationale is in that script's own header: the checkers
> live in the platform repo, so every count this repo quotes is a function of
> **two** inputs, and defaulting to `main` let two agents on the same corpus
> commit measure different numbers and each be right (bean `vbase`). Moving the
> platform is meant to be a reviewable one-line commit to
> `.folio-assistant-pin`, not a silent consequence of when you cloned.
>
> **So the useful rule is: name the platform whenever you quote a count.**
> "validate: N issues" is meaningless without it, and this row is what that
> looks like when it goes wrong — the same class as everything else this
> section documents, one level up.
>
> Advancing the pin past `affcec4` would make the all-clear true here, and is
> its own PR: 169 commits of checker changes move every count this repo quotes,
> which is exactly the reviewable decision the pin exists to force.
>
> Of the six, only one has a downstream consumer: `knot-periodic-table`'s
> `computation`, its link to its producer. The other five are author-facing
> prose.
>
> Superseded — the five `authorNotes` rows the table below names
> (`fine-structure-data`, `tm-interaction-completeness`,
> `millennium-bounds-via-surreals-intro`,
> `hecke-log-decomposition-table-data`,
> `q-beta-form-a-n1-symbolic-table-data`) were described here as *"no longer
> dropped"*. Against the pin they still are.
>
> **The structural cause outlived the one-field fix, which is why it is worth
> reading the rest of this box.** That grant added `authorNotes` to the four
> schemas *by hand* and left them restating the base. Measured a week later:
> `defines` was still absent from all four, and `cites`, `simulator` and
> `computation` from three. `defines` is the sharp one — §4c *mandates* it for
> every glossary term and the `defterm-declared` rule reads that array, so on
> those kinds a term could not be declared at all. folio-assistant#164 makes
> the four **extend `BlockBaseSchema`** and adds a guard
> (`scripts/tests/block-base-fields.test.ts`) that fails when any block schema
> falls behind the base, so the next field cannot be forgotten one kind at a
> time.
>
> Superseded text follows.
>
> **Six authored fields are being dropped in this corpus right now**, and two
> of them are substantive:
>
> | block | field | what is lost |
> |---|---|---|
> | `braids-and-knots/hecke-log-decomposition-table-data` | `authorNotes` | multi-paragraph caveat recording that the table has **no source block** and why the dangling `uses[]` was dropped rather than guessed |
> | `nuclear-interactions/q-beta-form-a-n1-symbolic-table-data` | `authorNotes` | — |
> | `observations/fine-structure-data` | `authorNotes` | — |
> | `appendix-surreals/millennium-bounds-via-surreals-intro` | `authorNotes` | — |
> | `appendix-transfer-matrices/tm-interaction-completeness` | `authorNotes` | — |
> | `appendix-knot-periodic-table/knot-periodic-table` | `computation` | the block's link to its producer |
>
> **The wider hazard is not `authorNotes`.** Those same four kinds also drop
> **`defines`** and (all but `prose`) **`cites`**. No block hits those today,
> but §4c *mandates* `defines` for every glossary term, so the first `prose`
> or `table` block to register one will have it silently discarded and the
> glossary gate will not fire. `cites` dropping means bibliography extraction
> would silently miss those kinds.
>
> **A second class, same symptom, different cause.** The validator also
> reports five *invented* field names no schema declares anywhere —
> `is_mathematics` (×3), `probe`, `consumers`. Those are authoring errors
> rather than a schema gap, and they are dropped just as quietly.
>
> **You only see any of this if the validator is current.** These warnings
> come from an "Unknown field" check that a stale `folio-assistant` clone does
> not have; the same tree reported **1** issue before the clone was
> fast-forwarded and **14** after. Run
> [`scripts/setup-folio-assistant.sh`](../../scripts/setup-folio-assistant.sh) and
> check the clone is not behind before trusting a clean validate.
>
> **The fix was in `folio-assistant`, not here, and it has LANDED** — all four
> schemas now extend `BlockBaseSchema` like the other eleven (`a117daa`, on
> that repo's `main`). The advice this paragraph used to give — *"do not put an
> author note on a `prose`, `table`, `equation` or `diagram` block"* — is
> **withdrawn and inverted**: write the note, it is kept. Verified by parse on
> 2026-09-05, and locked upstream by two regression tests
> (`scripts/tests/block-base-fields.test.ts`, which fails when any block schema
> falls behind the base, and `scripts/tests/schema-ts-zod-parity.test.ts`), so
> the next field cannot be forgotten one kind at a time the way `defines`,
> `cites`, `simulator` and `computation` were.
>
> **The one thing that still bites is the CLONE, not the schema.** Everything
> above is a statement about `folio-assistant` `main`; your validator is the
> validator in *your* checkout. Measured this session: a qou tree validated
> against a clone **169 commits behind** reported all six of these fields as
> dropped — a defect that no longer exists. Before quoting any figure from this
> box, or filing anything from a validate run, refresh and say what you ran
> against:
>
> ```sh
> bash scripts/setup-folio-assistant.sh
> git -C folio-assistant fetch origin main && git -C folio-assistant log --oneline -1
> ```

**Render behavior**: SKIPPED by default in the LaTeX render
(clean publication voice). Set environment variable
`WITH_AUTHOR_NOTES=1` to include them as a small
`\begin{quote}\small\textit{Author notes (working draft):}...\end{quote}`
appendix at the end of each block. Useful for working drafts.

**When to migrate vs. keep in prose**:

| In prose looks like | Action |
|---------------------|--------|
| `> **Status: theorem (sorry-free)...**` | **Migrate** to `authorNotes: [{ kind: "status", body }]` |
| `> **Caveat (over-permissive pentagon)...**` | **Migrate** to `authorNotes: [{ kind: "caveat", body }]` |
| `> **Refined-framing note (added when promoting...)**` | **Retire** to fsh-guts (construction history, owner 2026-12-07); not to `authorNotes` |
| `> **Status (May 2026):** ...` (dated) | **Migrate** with ISO date e.g. `date: "2026-05-24"` (full YYYY-MM-DD preferred per `AuthorNote.date` schema doc) |
| `> **Status: DEPRECATED — superseded by ...**` | **Migrate** to `authorNotes: [{ kind: "deprecated", body, see: "..." }]` |
| `> **Theorem (conditional on [conj:X]).**` | **KEEP IN PROSE** — §3b-cond structural banner, part of the theorem statement, not an author note. |
| `**Note:** <technical clarification of scope/applicability>` | **KEEP IN PROSE** if it's scholarly content (a real mathematical caveat about applicability); **MIGRATE** if it's author-tracking. |

**Example migration**:

`.md` before:
```markdown
**Proposition.** *X holds.*

> **Status: theorem (sorry-free, modulo gap Y).** Lean file
> [`x.lean`] proves the main statement; the residual gap Y is
> documented in `conj:y`.

## Lean structure
```

`.ts` after (banner gone from .md; metadata added):
```ts
authorNotes: [
  {
    kind: "status",
    body: "**theorem (sorry-free, modulo gap Y).** Lean file `x.lean` proves the main statement; the residual gap Y is documented in `conj:y`.",
  },
],
```

**Audit/enforcement**: `local/one-voice-audit` Category H
auto-discharges this migration (mechanical fix authorised without
author approval per the skill's §3 "Apply mechanical fixes").

**History**: this convention was established 2026-05-24 (PR #1098).
Prior to that, banners lived in prose; the migration is gradual —
new authoring should use `authorNotes` from the start.

## Highlighting key results (owner, 2026-12-03) — STRICT

- **Key results are named in the chapter introduction.** Tag a chapter's key
  results `key-result` in their `.ts` manifest and link each from the
  chapter's introduction block (the first block of the chapter manifest's
  first section) with `[text](#<label>)`.
- **A classical recovery gets a remark.** Where a result derives or recovers a
  classical formula (for example q₀² acting as a spring constant in all but
  name), write a `remark` tagged `classical-recovery` whose `interprets` names
  the result, saying which classical formula is recovered and in what sense.
  Classical recoveries count as key results: the chapter intro links the remark
  or the result it interprets.
- **Checked** by
  [`scripts/chapter-intro-highlight-check.py`](../../scripts/chapter-intro-highlight-check.py)
  (in `scripts/check-sidecars.sh`): a tagged block not linked from its chapter
  intro, a `classical-recovery` tag on a non-remark, or a recovery remark with
  no `interprets` is a finding.
- Tagging existing results and rewriting intros is a content change; put the
  proposed list to the owner first
  ([`ask-owner-before-changing`](ask-owner-before-changing.md)).

## Content-object architecture

Content is organized as **atomic knowledge units** — each definition,
theorem, remark, etc. is a self-contained file triple:

```
content/
  <paper-name>/
    <paper-name>.ts              ← Paper manifest (references chapter URIs)
    <chapter-dir>/
      <chapter-dir>.ts           ← Chapter manifest (sections → block refs)
      <block-name>.ts            ← Typed manifest (kind, label, lean ref, status)
      <block-name>.md            ← Narrative content (markdown + TeX snippets)
      <block-name>.lean          ← Lean formalization (when required by kind)
```

### File naming convention

Sibling files share the same root name: `rigid-monoidal-category.ts`,
`rigid-monoidal-category.md`, `rigid-monoidal-category.lean`.

### Type system

| Block kind | Lean required? | Label prefix |
|-----------|---------------|-------------|
| `definition` | **Yes** (enforced at type level) | `def:` |
| `theorem`, `lemma`, `proposition`, `corollary` | Expected (warning if missing) | `thm:`, `lem:`, `prop:`, `cor:` |
| `conjecture`, `example`, `remark` | Optional | `conj:`, `ex:`, `rem:` |
| `simulator` | N/A | `sim:` |
| `prose`, `equation`, `diagram` | N/A | — |

### Pipeline

```
.ts manifests + .md content
  → Zod schema validation (shape + types)
  → Constraint rules (file existence, cross-refs, lean requirements)
  → LaTeX rendering (markdown → LaTeX conversion)
  → AST validation (unified-latex parse of rendered output)
  → chapters/*.tex output
```

### Key files

| Path | Purpose |
|------|---------|
| `folio-assistant/cat-harness/schemas/types.ts` | TypeScript types (discriminated unions) |
| `folio-assistant/cat-harness/schemas/constraints.ts` | Zod schemas + constraint rules |
| `folio/schema/builders.ts` | `definition()`, `theorem()`, `prose()`, etc. |
| `folio-assistant/content/pipeline/validate.ts` | Three-level validation |
| `folio-assistant/content/pipeline/render-latex.ts` | Block → LaTeX + AST validation |
| `folio-assistant/content/pipeline/build.ts` | Full document build |
| `folio/references/<id>.json` | **Bibliography source of truth** (CSL-JSON, one entry per file) |
| `folio/schema/references.ts` | Loads `folio/references/` in `ORDER`; exports the registry |
| `folio-assistant/content/pipeline/export-bibtex.ts` | Generates `references.bib` from CSL-JSON |
| `folio-assistant/content/pipeline/validate-references.ts` | Bibliography + citation cross-checks |
| `folio-assistant/content/pipeline/citations.ts` | `\cite{}` extraction from .md content |
| `folio-assistant/content/pipeline/find-dangling-remarks.ts` | Audit: find remarks without `interprets` |

### Bibliography architecture

The bibliography is managed as **typed CSL-JSON**, one entry per file in
`folio/references/<id>.json` (bean `qou-l7pj`, owner 2026-10-14 "1 + 2").
`folio/schema/references.ts` loads those files in the order its `ORDER` list
gives, validates each with `ref()`, and exports the registry (`references`,
`referenceMap`, `getRef`) that every consumer imports. BibTeX
(`references.bib`) is a downstream render target, generated in `ORDER`
(`bun run scripts/check-references-bib.ts` checks the committed copy).

- **Adding a reference**: write `folio/references/<id>.json` with
  `"$schema": "folio-reference/v1"` first, then add a `{ id: <id> }` line to
  `ORDER` in `references.ts` (the loader refuses a file `ORDER` does not list).
  Only an entry whose values are computed stays inline as a `ref({...})`
  call (today `leitner2026`).
- **Do not regex `references.ts` for entry fields** — it holds no entry
  bodies. Python reads the entries through `scripts/lib/references_dir.py`.
  Its `{ id: ... }` lines are kept so key-only scanners
  (`bib-cite-resolves`, `check-citation-keys.py`) keep working.
- **Block citations**: `cites: string[]` field on blocks (auto-extracted
  from `\cite{}` in .md by the pipeline, or set explicitly in .ts)
- **Chapter bibliography**: aggregated at build time from all block cites
- **Validation**: bibliography cross-checks (schema, uniqueness, DOIs, and
  cross-references against Lean `-- Ref:` and LaTeX `\cite{}`) — the
  `bun run validate-refs` shortcut was dropped in the miga migration (pending re-wiring)
- **Never edit `references.bib` directly** — it is regenerated on build

### Dependency graph integration

The `uses[]` field lists **immediate neighbors only** — direct
dependencies, not transitive ones.  If A→B and B→C, then A lists
only B; C is reachable by walking the graph.  Run
`bun run pipeline/prune-transitive-deps.ts` to enforce this.

The `uses[]` field in content objects + Lean import graphs form a
combined dependency DAG. Editors and proof-writers use this to:

- **Track upstream changes**: when a definition changes, find all
  theorems/lemmas that `uses` it and flag them for re-validation
- **Track downstream impact**: when proposing a change, identify all
  blocks that depend on the changed block
- **Scope test runs**: only run Lean builds / AST validation for the
  changed block and its downstream dependents
- **Prioritize formalization**: find blocks with the most dependents
  that are still `not_started`

### Cross-paper references

The `uses[]` field supports three reference scopes:

| Scope | Syntax | Example |
|-------|--------|---------|
| Same paper | bare label | `"def:quantum-universe"` |
| Same folio | `"paper-dir:label"` | `"unital-groebner-bases:cor:pbw"` |
| External folio | full URL | `"https://folio.example.org/viewer/#/view/paper-id"` |

Cross-paper refs are validated at folio level, not per-paper. The
`uses-resolve` constraint skips qualified refs (those matching
`paper-dir:label` or starting with `https://`).

Each paper in `folio/folio.ts` has an optional `url` field for
viewer routing. CSL-JSON entries in `folio/schema/references.ts`
for folio-hosted papers include a URL field matching the viewer hash route
(e.g. `/viewer/#/view/unital-groebner-bases`).

### Markdown content convention (in .md files)

- Inline math: `$...$`
- Display math: `$$...$$`
- Complex TeX (tikzcd, align): fenced code block with `` ```tex `` tag
- Bold → `\textbf{}`, italic → `\emph{}` in LaTeX output
- Cross-refs: `[text](#label)` → `\hyperref[label]{text}`
- **No layout in a block body** (owner, 2026-12-15): no Markdown headings
  (`#` … `######`, setext), no HTML headings or centring, no `\begin{center}`,
  `\centering` or font-size switches (`\tiny` … `\Huge`, `\normalsize`;
  a `tikzpicture` may size its own labels). The renderer owns the heading
  hierarchy, sizes and alignment; a heading in a block renders larger than the
  chapter title around it. Mark parts of a block with a bold paragraph label
  (`**Part I: …**`). Check: `python3 scripts/block-layout-check.py` (`--fix`
  demotes); ratchet at 0 in `scripts/lint-gates.sh` (`block-layout`).

### TeX authoring patterns for agents

These rules prevent rendering errors in the content pipeline.
Violations produce broken LaTeX in titles, captions, and body text.

**1. Math in titles is supported.** Block titles (in `.ts` manifests)
may contain inline math. The `escapeLatex()` function preserves
`$...$` segments verbatim. Always use `$...$` delimiters:

```ts
// CORRECT — math preserved in rendered \begin{example}[{...}]
title: "Reeb derivation for $\\mathrm{SU}(2)$"

// WRONG — bare LaTeX commands will be escaped to garbage
title: "Reeb derivation for \\mathrm{SU}(2)"
```

**2. Multi-line inline math is valid.** The remark-math parser handles
`$...$` spanning multiple lines. This is the standard pattern for long
inline expressions in list items:

```md
1. **Cyclicity**: $\mathrm{tr}_{\mathrm{Ad}}(f \circ g) =
   \mathrm{tr}_{\mathrm{Ad}}(g \circ f)$, inherited from the
   Frobenius relation.
```

**3. Never use raw TeX commands in prose outside `$...$`.** The markdown
→ LaTeX converter only passes through content inside math delimiters
or `` ```tex `` fenced blocks. Bare `\mathrm{...}` outside delimiters
renders as literal text.

**4. Use `$$...$$` on separate lines for display math.** The `$$`
delimiter must be alone on its line (or at the very start/end):

```md
The formula is:

$$
  \nabla^2 \phi = 0
$$
```

**5. For complex environments (tikzcd, align), use fenced tex blocks:**

````md
```tex
\begin{tikzcd}
  A \arrow[r] & B
\end{tikzcd}
```
````

**6. Ampersands in math are fine.** The `&` character inside `$...$` or
`` ```tex `` blocks is not escaped (it's a column separator in matrices
and alignments). Only `&` in prose text causes LaTeX errors.

## Project structure

| Path | Purpose |
|------|---------|
| `content/` | **Authoritative content objects** (`.ts` + `.md` + `.lean` triples) |
| `folio/schema/` | Type system, Zod schemas, builder functions (re-exports from `folio-assistant/schemas/`) |
| `content/pipeline/` | qou-side audit scripts only (vacuity/axiom, clarity, orphan, trace-convention, …). Validation / rendering / build moved to `folio-assistant/content/pipeline/` in the miga migration — check which side a script is on before invoking it |
| `content/<paper>/` | Paper manifest + chapter directories |
| `content/<paper>/fluid-dynamics/` | Ch 7: Fluid dynamics of the brane (q-NS, NS obstruction) |
| `folio-assistant/` | **Platform package** — MCP server, auth, UI, blocks, viewer |
| `folio-assistant/src/` | Generic core (server, types, routes, tools, blocks registry) |
| `folio-assistant/adapters/paper/` | Paper content adapter (implements `ContentAdapter`) |
| `folio-assistant/schemas/` | Shared TypeScript types (proof-objects, glossary, etc.) |
| `folio-assistant/viewer/` | Paper viewer SPA + Pyodide cache Service Worker |
| `folio-assistant/ui/` | Assistant chat SPA |
| `folio-assistant/feedback/` | User feedback (TypeScript files, committed to main) |
| `simulators/` | Interactive HTML simulators |
| `computations/` | Computation scripts and witness data (Layer 3 in-repo path; see `docs/ARCHITECTURE.md`) |
| `qou-mass/` | `qou-mass` package — external-researcher facade (`predict()`, `compute_tr_M()`, `canonical_braid()`). **v1.0.0; NOT on PyPI** (`pypi.org/pypi/qou-mass/json` → 404). 5 in-repo importers. Its `_internal/` is **generated** — see the note below. |
| `Cargo.toml`, `crates/` | **Top-level Rust Cargo workspace** (owner rulings A1/A2/A3, 2026-11-28; skill [`.claude/skills/local/rust-crates-and-values.md`](rust-crates-and-values.md), process [`processes/tools/rust-crates-and-values.bpmn`](../../processes/tools/rust-crates-and-values.bpmn)): general domain-neutral math (`crates/gs-basis`, reusable by `folio-assistant-sci`), QOU $\gamma\gamma$ / atomic-chart / Clarabel / 80-dps proton-pinned witnessed-value crates (`crates/qou-gg-core`, `crates/qou-gg-eval`, `crates/qou-clarabel`, `crates/qou-values`), `crates/hecke-engine`, `crates/pyhecke-native`, `crates/borromean-recurrence-crt`, and `crates/hecke-engine-{c,wasm,node,jvm}`. Always build with `CARGO_TARGET_DIR=/tmp/qou-shared-cargo-target CARGO_BUILD_JOBS=2 nice -n 15`. Every crate under `crates/*` is registered in `tool-defs/` via `bun run scripts/gen-crate-tools.ts` (`bun run cat check:tools`). |
| `tools/qou-substrate/` | `qou-substrate` package — Layer 2a (q₀, mpmath precision, `WitnessBuilder`). **Not on PyPI** (404). 309 in-repo importers. |
| `tools/pyhecke/` | `pyhecke` — Layer 2b (Hecke / Gram / Markov trace). **Not on PyPI** (404). 70 in-repo importers. |
| `crates/pyhecke-native/` | `pyhecke-native` — PyO3 bindings into `hecke-engine` (moved from `tools/pyhecke-native/` on 2026-11-28, ruling A2). **Not on PyPI** (404); [`pyhecke-native-wheel.yml`](../../.github/workflows/pyhecke-native-wheel.yml) builds a wheel (`--out target/wheels`) and `scripts/build-pyhecke-native.sh` restores/builds from `wheel-cache`. 89 in-repo importers. |
| `schemas/witness-schema/` | `witness-schema` PyPI + `@litlfred/witness-schema` npm — cross-language `*.witness.json` interchange schemas. **Under `schemas/`, not `tools/`** — moved back from folio-assistant by `e2ded2c607`. Install the package root (`pip install -e schemas/witness-schema`); `python/` under it holds the module but no `pyproject.toml`. |

> **Importer counts are measured, not maintained.** The five above were
> `1 / 7 / 19 / 15 / 1` and were wrong by up to two orders of magnitude
> (`qou-substrate` was 7, is 309) — a hand-kept number decays exactly like a
> hand-kept copy. Re-measure rather than trust the table:
>
> ```bash
> grep -rlnE "^\s*(from|import)\s+<pkg>(\.|\s|$)" --include=*.py . \
>   | grep -v "^./tools/<pkg-dir>/" | grep -v _deprecated | wc -l
> ```
>
> **None of `qou-mass`, `qou-substrate`, `pyhecke` or `pyhecke-native` are
> published.** All four 404 on PyPI, with no `dist/` and no publish step. Do not
> describe any of them as shipped, and do not reason about external consumers of
> their data — there are none. (`qou-mass` / `qou-substrate` checked 2026-08-15;
> the two `pyhecke` rows carried the same wrong claim until 2026-08-19 and were
> corrected the same way. `pyhecke-native` has a wheel workflow, which is
> probably how "PyPI wheel" got written, but it is `workflow_dispatch`-only and
> uploads nothing — building an artifact is not publishing it.)
>
> **Consequence for agents.** `pyhecke_native` cannot be `pip install`ed, so a
> container without it is the *default*, not an anomaly. Restore or build it via
> `CARGO_TARGET_DIR=/tmp/qou-shared-cargo-target CARGO_BUILD_JOBS=2 nice -n 15 bash scripts/build-pyhecke-native.sh`
> (from `crates/pyhecke-native/` with `maturin build --release --out target/wheels`) when a witness's `environment` block
> records it. **Do not cite `binding_canonical` as evidence that its absence
> changes results** — I did, and it was wrong: with the native extension
> installed the producer reproduces the same `tr_M_atom` byte-identically. That
> 48 % move was import-cone drift, not environment.
>
> **Never hand-edit `qou-mass/src/qou_mass/_internal/`.** It is generated from
> `computations/` by [`scripts/sync-qou-mass-vendor.py`](../../scripts/sync-qou-mass-vendor.py)
> (`--check` / `--apply` / `--list`). It was hand-copied until 2026-08-15, and
> all 14 copies had drifted — `witness_base` by 815 lines,
> `canonical_braid_crossings` by a whole generation. Worse, the drift *masked*
> a live defect: `test_ephemeral_mask_sync` exists to detect mirror divergence
> and was green only because the mirror was stale. Run `--check` after any
> change to a module in the cone; it is the gate.
| ~~`tools/block-qa-schema/`~~ | **No longer in this repo.** The QA-sidecar interchange schemas (`<block>.qa.json` block-qa/v1 + `<criterion-id>.script.json` qa-script/v1) left with the platform code in `39fc90f6d6` (miga) and live in `litlfred/folio-assistant`; producing types are `folio-assistant/schemas/block-qa.ts`, reachable here via [`scripts/setup-folio-assistant.sh`](../../scripts/setup-folio-assistant.sh). Do not look for it under `tools/` — this row described an in-repo path for weeks after the directory was deleted. |
| `crates/hecke-engine/` | `hecke-engine` Rust crate — Layer 1 canonical compute core (Gröbner-Shirshov reducer, Hoefsmit, Markov trace, Clarabel LP/SDP MPFR backend; moved from `tools/hecke-engine/` on 2026-11-28, ruling A2). |
| `crates/hecke-engine-{c,wasm,node,jvm}/`, `tools/hecke-engine-{r,octave,julia,gap}/` | Multi-language bindings of `hecke-engine` (Rust crates under `crates/`; R/Octave/Julia/GAP host wrappers under `tools/`). |
| `folio.config.json` | Adapter config (content type, adapter module, feedback dir) |
| `main.tex` | LaTeX preamble and document structure (rendering target) |
| `chapters/*.tex` | Generated LaTeX chapters (from content pipeline) |
| `references.bib` | BibTeX database (auto-generated from `folio/schema/references.ts`) |
| `lakefile.toml`, `lean-toolchain` | **Root Lake workspace** — aggregates every paper package; `lake build` here builds all |
| `folio/quantum-observable-universe/lean/` | `qou` Lake package (lib: `QOU`) |
| `folio/unital-groebner-bases/lean/` | `ugb` Lake package (lib: `UGB`) |
| `folio/leitner2005-formal-groups/lean/` | `leitner2005` Lake package (lib: `Leitner2005`) |
| `folio-assistant/schemas/lean-packages.ts` | Registry mapping `lean.ref` URI prefixes → Lake packages |
| `blueprint/src/` | LeanBlueprint source (content.tex, preamble.tex, web.tex, print.tex) |
| `home_page/` | Jekyll landing page for GitHub Pages |
| `.github/workflows/` | CI/CD pipelines |
| `.github/scripts/` | Python orchestration (ontologist, extraction, stub generation) |
| `.claude/skills/local/` | Repo-specific review skills |
| `.claude/skills/<pkg>/` | Synced external skill packages |
| `library/` | **Ingested sources**, one directory per document: `library/<doc-id>/` holds the PDF, `structure.json` (metadata + TOC + section index), `sections/*.md` (**greppable** section text — corpus-grep path 5), and `candidates.json` (extracted claims, *proposals only*). `<doc-id>` is derived from the page-1 arXiv stamp (`arxiv-0706.2213v3`) or the slugified filename, and is the join key to the source ledger (`test/attestations/bib-verification/`). Produced by folio-assistant's `scripts/pdf-structure.py` + `extract-candidates.py`. |
| `uploads/` | **Incoming queue** — raw PDFs as dropped, not yet ingested. `uploads/` and `library/` are **two stages of one pipeline, not the same directory renamed**: a file sits in `uploads/` until it is processed into `library/<doc-id>/`, and `uploads/` stays live for the next drop. **Corpus-grep path 5 searches `library/` only**, so anything still in `uploads/` is invisible to it — an un-ingested paper will not be found by any "has the corpus got this?" check, which is exactly how a held source gets re-derived. `scripts/migrate-uploads-to-library.py` moves one across. (Corrected 2026-08-25 on owner instruction: this row previously read *"renamed from `uploads/` 2026-08-15"*, which described the one-time migration of the then-existing backlog as though it had retired the incoming path. It had not, and reading it that way makes an agent treat a live queue as a dead alias.) |
| `beans/` | **Session work-plans as beans** — the [`beans`](https://github.com/hmans/beans) CLI flat-file issue tracker (install via `cat-harness-tools/scripts/install-beans.sh`). Agent work-plan source of truth; see `.claude/skills/local/todo-manager.md` |
| | 🛑 **The path is `beans/defs/`, NOT `.beans/` — and the old spelling made this document's own corpus-grep gate UNRUNNABLE (corrected 2026-09-27).** Commit `58a1f3231c` (*"qou-utbr: .beans/ -> beans/defs/ + beans/beans.json, matching the platform layout"*) moved the store; `.beans/` **does not exist** and `beans/defs/` holds **5364** beans. Eleven operative sites in this file said `.beans/`, and the sharpest was §"Before declaring open" **path 6**, whose literal command `grep -rl <topic> .beans/` therefore returned **empty every single time** — a false all-clear over the whole tracker, on the one path that section adds because *"it is where a prior agent's conclusion most often sits"*. Its own history note says it was added after a PR re-derived two results the corpus already held; as written it could not have found them. **This is the migration plan's own governing principle** (`cat-harness/docs/architecture/migration-plan.md:20`): *"Move wiring and script together"* — the store moved, the wiring did not, and `qou-utbr` is still `in-progress`. **Two `.beans/` mentions survive here on purpose** (lines ~2184, ~2266): both are records of what a *past* measurement scoped or sampled, and rewriting a path inside a dated finding falsifies the record — same call as the `4.66e6` drain, which deliberately left audit docs alone. **NOT swept:** 168 further `.md` files (mostly `.claude/skills/local/`) plus 66 code **comments** and 100 bean bodies. Measured, and no live code is broken — **4** runtime `.beans/` paths exist and all four are in `fsh-guts/deprecated/root-scratch/`, one carrying a hardcoded `/Users/litlfred/…` path that never resolved in this container. The skills sweep is a ~168-file change and waits on the owner per §🟥 ASK THE OWNER. |
| `todos/` | Legacy work-tracking queues (`*-queue.json`), gitignored; being migrated into `beans/defs/` per the Folio-Assistant Infrastructure Migration (`miga` epic) |
| `docs/` | Planning documents, migration plans, dependency graphs |
| `scripts/` | Setup and health-check scripts (Lean MCP, etc.) |
| `lean-mcp.config.json` | MCP server config (domain, image, auth, ports) |
| `deploy/` | Remote MCP server deployment (Docker Compose, auth, auto-update) |
| `skills-config.json` | Skill package subscriptions |
