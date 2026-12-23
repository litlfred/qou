---
name: lean-ref-check
description: "Every place outside Lean that names a Lean declaration (a block's lean.ref, a glossary entry, a JSON Schema x-leanRef, a lean-ref: tag on a Rust/Python/TypeScript function) must name one that exists, and every public API item carries source links (defined-in, term, cite, satisfies, data-ref), own or inherited. Use when adding or renaming a Lean declaration, when writing an API function or schema field that means a Lean definition, and to read the lean-ref-check report."
roles: [reader, collaborator, owner]
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/findings.schema.json
---

# Lean-ref check: schemas and APIs name the Lean definition they mean

Owner, 2026-12-03 (issue #11069): *"where appropriate for APIs, we should tie them as
tightly to things like lean definitions. make sure schemas (e.g. JSON) can be consistent
as much as possible"*. The owner chose option A now, option B later: the Lean name is
written next to the field or function it describes, and one check resolves it.

## How to tag

- **JSON Schema property:** `"x-leanRef": "qou:QOU.Pkg.decl"`, optionally
  `"x-leanRole": "defines" | "computes" | "approximates"`. JSON Schema ignores `x-` keywords.
- **Rust, Python, TypeScript function:** a comment or docstring line
  `lean-ref: qou:QOU.Pkg.decl [defines|computes|approximates]`.
- Name a **declaration** where one exists. A namespace or module is accepted but coarse.
- Where Lean has several copies of one definition (for example `markovZ`), do not pick one
  yourself: choosing the canonical declaration is a content decision for the owner.
- A tag names a definition, never a measured value.

## Source links: five more tag kinds (issue #11069, owner's tap 2026-12-04)

Every public API item should say where it comes from. Write each link as a bare line of its
own in a comment or docstring, one kind per line:

| Tag | Names | Resolves against |
|---|---|---|
| `lean-ref: qou:QOU.Pkg.decl [role]` | the Lean declaration | the Lean sources (above) |
| `defined-in: def:mass-identity` | the content block that defines it | block labels in `folio/*/**.ts` |
| `term: adelic-base-ring` | a glossary entry | `glossary/*.glossary.json` ids |
| `cite: jones1983` | a reference | `references.bib` keys |
| `satisfies: req:agent-workflow#qa-agent-owned` | a requirement node | cat-harness `skills/requirements/`, when mounted; else `unchecked` |
| `data-ref: qou.library.codata-2022.electron-mass` | a library value | `library/<entry>/values.json` keys |

**Inheritance.** A file-level tag (Rust `//!`, a Python module docstring) covers every item
in the file; a type's tag covers its `impl` blocks or methods; an item adds its own where it
differs. Put shared links once at the top, not on every function. Worked example:
`crates/gs-basis/src/temperley_lieb.rs` (module links, plus `heckeToTL` on `SkeinConvention`).

**Coverage** (`--coverage`) counts the public Rust and Python API items with no source link,
own or inherited, per package, and lists them. It warns and never blocks (owner's tap).

## Run it

```bash
python3 scripts/lean-ref-check.py            # summary + test/results/lean-ref-check/report.json
python3 scripts/lean-ref-check.py --list block
python3 scripts/lean-ref-check.py --strict   # exit 1 on an unresolved schema, tag or source-link reference
python3 scripts/lean-ref-check.py --coverage # also list every public API item with no source link
```

The hub (`scripts/build-rust-api-site.py --lean-refs <report>`) shows each tagged item's links
as chips; a dashed chip did not resolve.

The index is a source scan with a namespace stack, not an elaborated Lean environment. It
can miss names made by macros or `export`; doc-gen4 declaration data is the stronger index.
Block and glossary drift is reported and never failed, because fixing it changes content.
