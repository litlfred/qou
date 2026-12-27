---
$schema: folio-memory/v1
id: seed-a-cache-branch-with-git-plumbing-never-a-checkout
label: trap
summary: "seed a cache branch with git PLUMBING, never a checkout"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
Seeding from a mid-merge working branch must not touch the index or worktree.
`git hash-object -w` each payload → `git mktree` → `git commit-tree` (no `-p`,
that is what makes it an orphan) → `git update-ref refs/heads/lake-cache/<x>` →
`git push origin refs/heads/…:refs/heads/…`. Measured 2026-09-05: `git status`
stayed at 0 lines throughout. A `git checkout --orphan` would have stashed or
clobbered the in-flight merge.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/memory-traps.md` (owner card "Traps and stable facts only")._
