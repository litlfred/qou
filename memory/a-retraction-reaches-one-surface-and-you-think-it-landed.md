---
$schema: folio-memory/v1
id: a-retraction-reaches-one-surface-and-you-think-it-landed
label: trap
summary: "a retraction reaches ONE surface and you think it landed"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_MergeRequest
references:
  - kind: agent
    id: merge-coordinator
---
Twice on 2026-08-31 (#6395 missed the module docstring; #6405 missed the PR
body — where a reviewer looks first). **Enumerate every surface stating the
old claim before you start**: module docstring, runtime output, PR body, bean,
audit doc, `AGENTS.md`. A wrong figure here routinely survives in five places
after being fixed in one.

_Converted 2026-12-27 from `.claude/agent-memory/merge-coordinator/MEMORY.md` (owner card "Traps and stable facts only")._
