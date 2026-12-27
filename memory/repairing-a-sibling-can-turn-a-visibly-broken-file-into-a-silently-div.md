---
$schema: folio-memory/v1
id: repairing-a-sibling-can-turn-a-visibly-broken-file-into-a-silently-div
label: trap
summary: "repairing a sibling can turn a VISIBLY broken file into a SILENTLY divergent one"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
`lean.ref` resolves **sibling-first by file** (§0a candidate 1). If a sibling
declares the same fully-qualified name as a library file, with a different
statement, the sibling is what a reader reaches. While it does not compile that
is loud. Once it compiles it is quiet, and nothing else checks the two agree.

Measured 2026-09-04 across 38 sibling files repaired in one sweep: **6 appear in
`scripts/lean-sibling-library-divergence-audit.py`'s 195 divergences, 4 verified
real.** Type case: `QOU.planck_classical_limit` is declared in both
`quantum-planck-constant.lean` and `QuantumObservableUniverse/Propositions.lean`
— the sibling proving it of `quantumPlanckConstantSibling`, the library of
`quantumPlanckConstant`.

So run that script over anything you make compile, and check whether the block's
`.md` means the sibling's statement or the library's. Repairing is not neutral.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/authoring-traps-v4-24-0.md` (owner card "Traps and stable facts only")._
