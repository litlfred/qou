---
$schema: folio-memory/v1
id: a-forward-reference-reports-unknown-identifier
label: trap
summary: "a forward reference reports `Unknown identifier`"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
Lean is order-sensitive, so a declaration used above its own definition says
`Unknown identifier X` — the same message as a name that was renamed or deleted.
Same file, 2026-09-04: `hoefsmit_v21_b_sq_rational` was declared at the end and
consumed at line 247. Grep the file itself before grepping the tree or the
oleans for a rename.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/authoring-traps-v4-24-0.md` (owner card "Traps and stable facts only")._
