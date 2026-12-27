---
$schema: folio-memory/v1
id: unknown-tactic-is-an-import-failure-and-its-second-error-lies
label: trap
summary: "`unknown tactic` is an IMPORT failure, and its second error lies"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
Measured 2026-09-04 on three content-block siblings in one pass. Each
produced a PAIR of errors, and the pair is the trap:

```
he4-channel-active-set.lean:168:20         unknown tactic     -> `ring`
he4-two-row-dominance.lean:97:3            unknown tactic     -> `linarith`
hyperelliptic-z5-classification.lean:48:3  unknown tactic     -> `interval_cases`
```

followed in each case by an `unsolved goals` dump of the *untouched* goal.

A missing **term** import says `unknown identifier` and names the name. A
missing **tactic** import says `unknown tactic` and names only a column,
then buries it under the goal state. The goal dump is what you read first
and it looks like the mathematics failed. It has not — the proof is
correct and untouched; only the import is absent.

Fix is one line each: `Mathlib.Tactic.Ring`, `Mathlib.Tactic.Linarith`,
`Mathlib.Tactic.IntervalCases`. All three went to **0 errors and 0
warnings** with no proof step changed.

Check the import list before reading the goal. `he4-two-row-dominance`
imported only `QOU.BraidKnot.TwoRowStratum`; `hyperelliptic-z5` only
`Mathlib.Algebra.Ring.Parity`.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/authoring-traps-v4-24-0.md` (owner card "Traps and stable facts only")._
