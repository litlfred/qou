---
$schema: folio-memory/v1
id: a-chapter-directory-lean-does-have-a-qa-json-sidecar
label: trap
summary: "a chapter-directory `.lean` DOES have a `.qa.json` sidecar"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
The "nothing but you checks library Lean" exemption is scoped to
`content/<paper>/lean/QOU/**`. A `.lean` beside a `.ts`/`.md` in a chapter dir
has a sidecar; editing it stales `source_hashes.lean` and `lean_statement`
(measured 2026-08-29). Refresh with `qa-sweep --only <crit>` on the
**directory** (a file path dies `ENOTDIR`); a chapter sweep rewrites EVERY
block's sidecar (128 files for one block) — revert all but yours.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/memory-traps.md` (owner card "Traps and stable facts only")._
