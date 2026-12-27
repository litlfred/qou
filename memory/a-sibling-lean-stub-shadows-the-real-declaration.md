---
$schema: folio-memory/v1
id: a-sibling-lean-stub-shadows-the-real-declaration
label: trap
summary: "a sibling `.lean` stub shadows the real declaration"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
`lean.ref` resolution checks the **sibling file first**; a `: True := trivial`
sibling shadows the library decl. Align a mis-named library file; never stub it.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/memory-traps.md` (owner card "Traps and stable facts only")._
