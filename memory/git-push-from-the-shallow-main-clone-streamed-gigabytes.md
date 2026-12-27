---
$schema: folio-memory/v1
id: git-push-from-the-shallow-main-clone-streamed-gigabytes
label: trap
summary: "`git push` from the shallow main clone streamed GIGABYTES"
createdAt: 2026-10-05
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
A 2-commit branch: `pack-objects --shallow` had written 1.87 GB after 16 min.
Push instead from a throwaway bare repo: `fetch --depth=1 --filter=blob:none`
the base sha, `fetch` the branch from the local repo, `fetch --deepen=30
--filter=blob:none origin main` until the base is an ancestor of
`origin/main` (check `rev-list --objects br --not origin/main | wc -l` is tiny
— 16 here), then push: 2.6 s. Also: a sibling session may switch the shared
worktree's branch under you — commit with a private `GIT_INDEX_FILE` +
`commit-tree` + `update-ref`.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/MEMORY.md` (owner card "Traps and stable facts only")._
