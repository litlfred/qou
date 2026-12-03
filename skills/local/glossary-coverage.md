---
name: glossary-coverage
description: "Every mathematical term a paper uses (commutative ring, category, Hopf algebra, braid group, and the paper's own terms) has a glossary entry, and every glossary entry links a Lean declaration: a qou `lean.ref`, or a Mathlib or litlfred/mathlib4 declaration. Use when authoring or editing a block that introduces or uses a mathematical term, when adding a glossary entry, before publishing, and to read the glossary-coverage QA report."
roles: [reader, collaborator, owner]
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

The check finds terms from two lists:

- the paper's own glossary: every slug in any block's `defines` (read from the blocks, so
  a stale `glossary.json` does not hide new terms);
- `terms` in the links file: standard terms, each with the Mathlib declaration a glossary
  entry should link (`null` where Mathlib has none: braid group, Hecke algebra,
  Temperley–Lieb algebra, knot, surreal number).

Add a term to `terms` when the paper uses a standard notion the list lacks. Leave out
words that are mostly non-mathematical in this corpus (bare *field*, *module*, *link*,
*trace*, *measure*): they would flood the report with false hits. Use a qualified form
instead (*vector space*, *measure space*).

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
