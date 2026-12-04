---
name: lean-ref-check
description: "Every place outside Lean that names a Lean declaration (a block's lean.ref, a glossary entry, a JSON Schema x-leanRef, a lean-ref: tag on a Rust/Python/TypeScript function) must name one that exists. Use when adding or renaming a Lean declaration, when writing an API function or schema field that means a Lean definition, and to read the lean-ref-check report."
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

## Run it

```bash
python3 scripts/lean-ref-check.py            # summary + test/results/lean-ref-check/report.json
python3 scripts/lean-ref-check.py --list block
python3 scripts/lean-ref-check.py --strict   # exit 1 on an unresolved schema or tag reference
```

The index is a source scan with a namespace stack, not an elaborated Lean environment. It
can miss names made by macros or `export`; doc-gen4 declaration data is the stronger index.
Block and glossary drift is reported and never failed, because fixing it changes content.
