---
# qou-f4ej
$schema: bean/1.0.0
title: "Tighten resolveCanonicalFormal bare-name fallback: qou:QOU.CanonicalAction.proportional_iff resolves to SpiderMovePartition.lean"
status: todo
type: bug
priority: high
parent: qou-5vkl
tags:
  - stabilization
  - result-completeness
  - lean-equivalence
targets:
  - "prop:qou-canonical-action-scale"
created_at: 2026-12-30T01:22:00Z
updated_at: 2026-12-30T01:22:00Z
---

## Defect & Evidence (surfaced during S6 Wave-3 cold `proof-narrative-lean-equiv` review, `origin/main @ 6e5cfaac6633`)

`folio/quantum-observable-universe/quantum-observable-universes/qou-canonical-action-scale.ts:6` sets:
`lean: { ref: "qou:QOU.CanonicalAction.proportional_iff", validation: "leanok" }`
(`authorNotes` line 14 records `QOU.CanonicalAction.proportional_iff`, `not_proportional`, `not_unique_up_to_scalar`, moved to `MathlibContrib` under bean `qou-gucy` / PR `#17452`).

When `resolveCanonicalFormal("qou:QOU.CanonicalAction.proportional_iff", repoRoot)` in `folio-assistant-sci/pipeline/lean-formal-ref.ts` fails direct module-path lookup under `folio/quantum-observable-universe/lean/`, its tree-walk fallback searches all local `.lean` files by **bare declaration name** `proportional_iff` without checking namespace/module-prefix compatibility, and erroneously returns:
- **`folio/quantum-observable-universe/lean/MathlibExt/Cluster/SpiderMovePartition.lean:289` (`MathlibExt.Cluster.SpiderMove.proportional_iff`)** — a completely unrelated Goncharov–Kenyon dimer spider-move theorem!

Consequences:
1. `qa-agent-entry.ts`, `qa-sweep.ts`, and `result-completeness-ratchet.py` hash the wrong Lean file (`SpiderMovePartition.lean`) and wrong theorem statement into `field_hash.{lean,lean_statement}` for `prop:qou-canonical-action-scale` (and any other moved `MathlibContrib` reference whose bare declaration name collides with an unrelated local theorem).
2. A naive cold-review sweep that trusts `resolveCanonicalFormal` without checking the namespace would either false-fail or stamp a hash against the wrong theorem.

## Done when
- [ ] `resolveCanonicalFormal` in `folio-assistant-sci/pipeline/lean-formal-ref.ts` enforces namespace/module qualification (never matching an incompatible namespace such as `MathlibExt.Cluster.SpiderMove` for `QOU.CanonicalAction.proportional_iff`) and/or resolves `MathlibContrib` declarations cleanly when `QOU.CanonicalAction` lives in `MathlibContrib`.
- [ ] Regression unit test added for `qou:QOU.CanonicalAction.proportional_iff` vs `MathlibExt.Cluster.SpiderMove.proportional_iff`.
- [ ] `prop:qou-canonical-action-scale` resolves to `QOU.CanonicalAction.proportional_iff` (not `SpiderMovePartition.lean`) and receives a cold independent 4-key `proof-narrative-lean-equiv` attestation.
