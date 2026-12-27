---
$schema: folio-memory/v1
id: the-lean-path-answer-oleans-live-one-level-deeper-than-you-think
label: trap
summary: "the LEAN_PATH answer: oleans live one level DEEPER than you think"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
If `lean` reports `unknown module prefix 'Mathlib'` while listing the directory
you pointed at, the path is one level too shallow: oleans live in
`.lake/packages/*/.lake/build/lib/lean`, not `.../build/lib`. The olean COUNT
does not discriminate (6990 present at the moment the import failed).

`#print axioms` needs no olean: append to a COPY and run `lean` on it from cwd
`/home/user/qou` (or `export ELAN_TOOLCHAIN=leanprover/lean4:v4.24.0`), else `no default toolchain configured`.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/MEMORY.md` (owner card "Traps and stable facts only")._
