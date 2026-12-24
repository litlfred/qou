---
name: glossary-coverage
description: "Every mathematical term a paper uses (commutative ring, category, Hopf algebra, braid group, and the paper's own terms) has a glossary entry, and every glossary entry links a Lean declaration: a qou `lean.ref`, or a Mathlib or litlfred/mathlib4 declaration. Use when authoring or editing a block that introduces or uses a mathematical term, when adding a glossary entry, before publishing, and to read the glossary-coverage QA report."
roles: [reader, collaborator, owner]
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/findings.schema.json
---

# Glossary coverage: every term in the glossary, every entry linked to Lean

Owner, 2026-12-03 (issue #11033): *"a QA report that looks through a math paper and looks
for any mathematical terms and make sure that they exist in the glossary and that that
glossary has a linked Lean definition to go with that term so it's absolutely clear what's
being talked about. ... This should include things like commutative ring, category ...
link to the bibliography for the various knowledge graphs including the fork
litlfred/mathlib4."*

The rule has two halves. A reader meets a term in prose and follows it to:

1. **a glossary entry**: a block that lists the term's slug in `defines: [...]` and marks
   it with `:defterm[...]` (see [`glossary-build`](glossary-build.md)), and from there
2. **a Lean declaration** that fixes exactly what the term means.

## The Lean link: where it is recorded

| The formal definition is | Record it as |
|---|---|
| a qou declaration | the defining block's `lean: { ref: "qou:QOU.…" }` (the usual `lean.ref`) |
| a Mathlib declaration | an entry in `folio/<paper>/glossary-lean-links.json` under `links`, `{"source": "mathlib", "decl": "CategoryTheory.MonoidalCategory"}` |
| a declaration on the fork litlfred/mathlib4 not yet upstream | the same file, `"source": "fork"` |

`lean.ref` accepts only the qou package prefixes (`qou`, `ugb`, `leitner2005`; registry
`schemas/lean-packages.ts`), so a Mathlib target cannot go there. That is why the links file
exists. Both knowledge graphs are cited in the bibliography: `mathlib2020` (Mathlib) and
`litlfred-mathlib4` (the fork). The links file names them under `sources`. The `docs` URL
template turns a declaration name into its Mathlib documentation page.

**Check that the declaration exists before you write it.** Two glossary blocks named the
Mathlib classes `CategoryTheory.CompactClosedCategory` and
`CategoryTheory.PivotalCategory`, and Mathlib has neither (checked against the fork,
`c3e54ab`, 2026-12-03). Grep a Mathlib checkout
(`git clone --depth 1 https://github.com/litlfred/mathlib4`) for
`class|structure|def|abbrev <Name>` first. If Mathlib has no declaration, write
`"decl": null` with a note, and the term needs a qou definition or a contribution to the
fork.

## Authoring: when you write or edit a block

1. Run the check on the block:

   ```sh
   python3 scripts/glossary-coverage-qa.py --block folio/<paper>/<chapter>/<block>.md
   ```

   Each line is one term the block uses, its status and, for a gap, the Mathlib
   declaration to link:

   | Status | Meaning | What to do |
   |---|---|---|
   | `linked` | glossary entry with a Lean link | nothing |
   | `no-lean` | glossary entry, no Lean link | add the link (table above) |
   | `missing` | no glossary entry | add one (below), or link an existing entry whose term is a synonym |

2. **Adding a glossary entry for a standard term** (commutative ring, functor, ...): write
   a glossary remark in the paper's notation chapter, as the existing
   `notation/glossary-*.ts|md` blocks do: label `rem:glossary-<slug>`, tag `glossary`,
   `defines: ["<slug>"]`, a one-sentence `:defterm[...]` definition that matches the Lean
   declaration exactly, and the Mathlib link in `glossary-lean-links.json`. Wording that
   differs from the Lean declaration defeats the purpose; read the declaration's docstring.
   A glossary entry is a new block: in qou that is a content change, so ask the owner
   before adding entries in bulk (skill `ask-owner-before-changing`).
3. **A term the paper introduces** goes in a `definition` block with its own `lean.ref`
   (the formalize-first rule), never only in the links file.
4. Wrap later mentions in `:refterm[...]` (skill [`glossary-build`](glossary-build.md),
   `codemod-refterm.ts`).

## The lexicon

The check finds terms from three lists:

- the paper's own glossary: every slug in any block's `defines` (read from the blocks, so
  a stale `glossary.json` does not hide new terms);
- `terms` in the links file: standard terms, each with the Mathlib declaration a glossary
  entry should link (`null` where Mathlib has none: braid group, Hecke algebra,
  Temperley–Lieb algebra, knot, surreal number).
- `modelTerms` in the paper's own links file: the names of the paper's physical
  constructions (photon, electron, proton, quark, ...), each with `definedBy`, the
  definition block that constructs it.

Add a term to `terms` when the paper uses a standard notion the list lacks. Leave out
words that are mostly non-mathematical in this corpus (bare *field*, *module*, *link*,
*trace*, *measure*): they would flood the report with false hits. Use a qualified form
instead (*vector space*, *measure space*).

## Model terms: physical names are defined in Lean and indexed

Owner, 2026-12-03: *"note by glossary rules, we need things like photon, electron. etc
to be defined in lean and index."*

A physical name in this paper is the name of a mathematical construction (AGENTS.md:
named terms are model terms). So every such name the paper uses must have:

1. a `definition` block that constructs it, named in `modelTerms[].definedBy`;
2. a Lean declaration linked from that block (`lean.ref`);
3. an entry for that block in the index of definitions (`definition-index.md`,
   regenerated by `scripts/gen-volume-indices.ts`);
4. the term itself in that block's `defines`, with `:defterm[...]` in its `.md`, so the
   glossary has an entry for the word.

The check reports each model term as `linked`, `unregistered` (1-3 hold, 4 does not),
`not-indexed`, `no-lean` or `missing`. When you add a physical name to prose, add it to
`modelTerms` and point `definedBy` at its construction, or write the construction first.

The no-empirical-inputs rule binds here. The definition states the construction only.
A physical claim about it (that it *is* the electron, its measured mass) is a reading,
in a remark that `interprets` the definition, and no measured value enters a definition
or its Lean declaration. Do not satisfy the rule with a `True`-valued or tautological Lean
stub: a term with no honest construction stays `missing` and gets a bean.

## Definition drift

Owner, 2026-12-03: *"we also have been having defn drift"*. The QA reports drift per paper
(`drift` in `index.json`, the "Definition drift" table in `report.md`). Four kinds:

| Kind | Meaning | What to do |
|---|---|---|
| `slug-defined-twice` | one slug in the `defines` of more than one block | keep one defining block; the others `:refterm` it |
| `word-defined-twice` | one word marked `:defterm` in more than one block, under any slugs | one block defines the word; an instance block (benzene's molecular braid) names its own term or `:refterm`s the general one |
| `lean-ref-missing` | a block's `lean.ref` names a declaration, module, field or `alias` that no `.lean` file in `folio/` declares | the declaration was renamed or deleted: point the ref at its current name |
| `two-lean-links` | a slug has a block `lean.ref` and a `glossary-lean-links.json` decl, and they differ | keep one link; the skill's table says which |

The Lean check matches the last component of the name, so it can miss a rename that kept
the short name; it does not compare a definition's wording with its declaration (that is
`proof-narrative-lean-equivalence`). Fixing drift changes content: ask the owner first.

## The QA report

| | |
|---|---|
| Command | `python3 scripts/glossary-coverage-qa.py [--summary] [--report FILE]` |
| Writer | `glossary-coverage` in `qou.json` (`scripts/qa-writer.sh glossary`), drawn on the `kg` axis |
| Output | `test/results/glossary-coverage/index.json` (per paper: terms found, glossary hits, Lean-linked, missing, glossary entries without Lean; counts), `blocks.json` (per block), `report.md` |
| Per block | criterion `glossary-term-coverage`, family `glossary`, in the block-QA data (`scripts/block-qa-export.py`, `docs/qa/block-qa-format.md`) |

A block is `pass` when every term it uses is linked, `warn` when any is not, `n/a` when it
uses none of the listed terms.

## Publishing

The check is **advisory**. It never fails a publish: owner ruling 2026-11-27, only the KG
JSON-LD check blocks publish. `warn` is the strongest verdict it gives. Before a publish,
read the report and name the headline numbers in the merge or publish report. A change that
adds terms without glossary entries should say so. Making it blocking is the owner's
decision.

## What the check does not do

- It does not judge whether a glossary definition matches its Lean declaration. That is a
  reviewer's job (`proof-narrative-lean-equivalence`).
- It does not see terms inside math (`$…$`) or code, or terms it has no surface form for.
  A clean report means the listed terms are covered, not that every term is.
- It counts a term at its defining block too. So "terms found" includes every glossary
  entry the paper marks with `:defterm`.
