---
# qou-qm2d
title: 'Put the Lean library into the paper: a KG node for every library module'
status: todo
type: epic
priority: high
created_at: 2026-11-28T20:57:55Z
updated_at: 2026-11-28T20:57:55Z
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
