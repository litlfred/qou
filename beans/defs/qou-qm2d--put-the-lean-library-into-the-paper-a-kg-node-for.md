---
# qou-qm2d
$schema: bean/1.0.0
title: 'Put the Lean library into the paper: a KG node for every library module'
status: todo
type: epic
priority: high
created_at: 2026-11-28T20:57:55Z
updated_at: 2026-12-22T16:52:27Z
parent: qou-lpep
---

Owner, 2026-11-28 (relayed by the coordinator): "Make sure you are not just building out the lean but putting it into a paper following the new knowledge graph conventions for lean" and "Make sure there was a QA sidecar for the existing lean to be checked against and backfilled".

## The check
`python3 -I scripts/lean-kg-coverage.py` compares every Lean library module against the paper. A module is in the paper when some content block (a KG node) has a `lean.ref` naming the module or a declaration in it. Library `.lean` files have no `.qa.json` sidecar, so the record is one committed ledger, `docs/audits/lean-kg-coverage.json` (`lean-kg-coverage/v1`), keyed by module with status covered / needs-block / empty and the covering blocks.

Lint rows (scripts/lint-gates.sh, ratchet): `lean-kg:needs-block` (baseline 4132 on 2026-11-28) and `lean-refs` (526 block lean.refs that name nothing in the sources; handed to the "Reorganize Lean into semantic libraries" thread).

## Measured 2026-11-28
4585 library modules: 400 covered, 4132 need a block, 53 empty. One child task per topic.

## Definition of done for a module
Either a content block in the right chapter whose `lean.ref` names the module or its main declaration, with `defines[]` for the terms it introduces (block conventions: AGENTS.md content-object architecture), or `disposition: internal` with a `reason` in the ledger for a helper module used only by other Lean. Then `scripts/lean-kg-coverage.py --write` and lower the baseline with `scripts/lint-gates.sh --write-baseline`.

Do not write blocks for a topic while the Lean reorg is moving its modules; check with that thread first. Rule 13a: no mass-generated stub blocks; each block states what the Lean proves.



## Reorg thread, 2026-11-28 20:59Z
- Backfill need not wait. Every Lean move PR carries an old-to-new name map and rewrites every lean.ref in the same commit, so blocks written against current names are repaired automatically.
- **New blocks must use the full declaration name** (namespace path, e.g. `qou:QOU.Mass.BrunnianBindingChannel.X`), never module-path-plus-short-name (`BraidKnotOctonion.BrunnianBindingChannel.X`). Many of the 526 stale refs have that wrong shape.
- Stable names now: UGB, and Leitner2005 except RingTheory/FormalGroup, Algebra/Lie/SkewedPoisson and RingTheory/GroebnerShirshov/LiePBW. Phase 3 (mathlib-contrib) and phase 4 (QOU regroup) are still to come.


## Triage rule (owner chose "Triage helpers first", 2026-11-28)

Before writing any block for a topic, triage its modules:

1. List them: `python3 -I scripts/lean-kg-coverage.py --topic <T>` prints decls, theorem/lemma count, how many library modules import it, and the file.
2. Candidates for `internal` are modules with few theorems that other Lean imports (80 modules have 0 theorems and >=1 importer; 397 have <=2). Read the module docstring and declarations; the signals only nominate.
3. Mark `internal` only if the module states no paper result: orders, encodings, tactic support, data plumbing. A module that states an axiom, a refutation, or a named theorem is NOT internal, however few theorems it has.
4. Set `disposition: "internal"` and a `reason` naming the evidence on the module's entry in `docs/audits/lean-kg-coverage.json`, then `--write` (keeps it) and lower the baseline with `scripts/lint-gates.sh --only lean-kg --write-baseline`.
5. Only then write blocks for the rest, stating what the Lean proves (no stubs, Rule 13a).

First pass, UGB + Leitner2005 (26 modules): only `UGB.GrobnerShirshov.AlgOps` is internal (shortLex well-foundedness + generic deg-lex order). `StrongMultiplicativity` has 0 theorems but states the axiomatised tensor GS basis, so it stays needs-block. `Flatness` carries the `gs_implies_flat_false` refutation, so it stays. Leitner2005.DistPresentation (38 theorems) stays. The other 22 UGB modules state many theorems each and need blocks.

## 2026-12-22T16:15Z thread "Drain the exposition backlog lane"

Page listing the Lean files no block names: PR 17376 (issue #17304, DR-1177), 12,171 files in 42 subjects at /en/lean/without-blocks/. Generated at publish from scripts/lean-kg-coverage.py; a file leaves it once a block names it. Blocks are still written topic by topic when the owner asks.

## 2026-12-22T16:52Z thread "Drain the exposition backlog lane"

PR 17376 merged (8c763f7a9ba7108968b12ab6d6dd56dbf21acd92).
