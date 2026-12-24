---
name: proof-triage
roles: [collaborator, owner]
description: >
  qou overlay of the folio-assistant-sci `proof-triage` skill: take stock of
  `sorry` stubs, order them, attempt the proofs and escalate what is stuck.
  Holds only qou's build and census commands and its ban on placeholders.
allowed-tools: Read Write Edit Bash Grep Glob Agent
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
---

# Proof Triage & Resolution (qou overlay)

**Follow the sci skill first:**
[`folio-assistant-sci/skills/content/folio-paper-adapter/proof-triage.md`](../../folio-assistant-sci/skills/content/folio-paper-adapter/proof-triage.md)
(`skill_fetch("proof-triage")`).
It has the Lean MCP loop, the six phases, the tactic table, the common
mistakes and the escalation triggers. This file holds only what is qou's;
where the two differ on a qou rule, this file wins. Read `content/` in the sci
skill as `folio/`.

## Never run a bare `lake build`

Wherever the sci skill says `lake build`, including the one it asks for before
starting, do this instead ([`lean-build-hygiene`](lean-build-hygiene.md)):

```bash
source scripts/lean-overlay-env.sh
LEAN_NUM_THREADS=1 nice -n 15 ./scripts/lean-direct-cone.sh -j 1 <file.lean>
nice -n 15 python3 scripts/lean-best-practices-lint.py --diff   # BP001 to BP009 must pass
```

Dependencies, Mathlib and the sibling libraries (`UGB`, `Leitner2005`) are
configured in `folio/quantum-observable-universe/lean/lakefile.toml`.

## Where the live state is

These replace the sci skill's inventory table and its `proof-objects.json`,
which qou does not use. Formalization QA status is in each block's
`<block>.qa.json` and in the live census, not in the `.ts`.

| Source | Command |
|--------|---------|
| All `sorry` and axiom sites | `nice -n 15 python3 scripts/lean-static-census.py`, or `lean_diagnostic_messages` per file (MCP) |
| Import DAG, orphans, `lean_lib` readiness; also use it to order the work list | `nice -n 15 python3 scripts/lean-kg-detangler.py --summary-only` |
| Per-block formalization and QA status | `<block>.qa.json` (`nice -n 15 bun run folio/pipeline/qa-evidence-audit.ts`) |
| Axioms a theorem depends on | `lean_verify`, or `LEAN_NUM_THREADS=1 nice -n 15 ./scripts/lean-verify.sh <Decl>` |
| Reference behind each `sorry` | `grep -B6 'sorry' <file>.lean`: each must carry a `-- Ref: [key]` line ([`qou-lean-rules`](qou-lean-rules.md) §1) |

Refresh the `.qa.json` records after a batch if a proof criterion changed.

## No placeholders (`BP007`)

```lean
q_laplacian_vanishes : True := by trivial          -- forbidden: vacuous field
q_laplacian_vanishes : ∀ (p : M), (0 : ℝ) = 0     -- forbidden: tautology
holds : Prop := True                                -- forbidden: opaque True field
```

Replacing a `sorry` or a deferred axiom with one of these turns an unproved
claim into a build that passes without saying so
([`lean-proof-vacuity-audit`](lean-proof-vacuity-audit.md)). Instead:

- State the real typed proposition.
- If it is a genuinely open conjecture, make it a hypothesis class
  (`[ConjectureClass ...]`, [`qou-lean-rules`](qou-lean-rules.md) §3b) whose
  fields are typed propositions, so that downstream theorems state the
  dependency without `sorryAx`; or demote the block to `conjecture`. Count
  these as their own category in Phase 1.
- Any `axiom` that remains carries a `-- Ref:` line and is audited by
  `folio/pipeline/lean-vacuity-axiom-audit.ts`.

The easiest wins of Phase 2 are qou's classical-limit theorems: `q = 1` gives
back the classical statement.
