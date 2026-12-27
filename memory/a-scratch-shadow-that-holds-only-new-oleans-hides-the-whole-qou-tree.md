---
$schema: folio-memory/v1
id: a-scratch-shadow-that-holds-only-new-oleans-hides-the-whole-qou-tree
label: trap
summary: "a scratch shadow that holds only NEW oleans hides the WHOLE QOU tree"
createdAt: 2026-09-15
processes:
  - Process_PrepareMerge
  - Process_MergeRequest
references:
  - kind: agent
    id: merge-coordinator
---
Lean resolves a module by the FIRST `LEAN_PATH` root whose `QOU/` directory exists and then expects every `QOU.*` olean under it — so `LEAN_PATH=$SHADOW:/tmp/overlay:…` with `$SHADOW/QOU/` holding just the PR's new modules fails every file importing an existing module with "object file … of module QOU.Basic does not exist" in 0.1 s. Make the shadow a full farm first (`cp -rs /tmp/overlay/QOU $SHADOW/QOU`), `os.unlink` an entry before `lean -o` writes it (writing through a symlink overwrites the real olean), then build the PR's library modules in import order and the content siblings last: 19/19 in 40 s once done right. A worktree has no `.lake`: source `lean-direct-env.sh` from the MAIN checkout (`ROOT` = the script's own location) and symlink `folio-assistant` into the worktree for `bun`.

_Converted 2026-12-27 from `.claude/agent-memory/merge-coordinator/MEMORY.md` (owner card "Traps and stable facts only")._
