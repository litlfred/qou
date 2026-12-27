---
$schema: folio-memory/v1
id: env-failures-are-routable-lean-is-unavailable-is-usually-wrong
label: trap
summary: "env failures are routable; \"Lean is unavailable\" is usually wrong"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
LSP "no valid project path", `leansearch` SSL, `lake exe cache get` 403 on
every shard, `elan toolchain install` SSL, empty `~/.elan/toolchains/`, `lake
build` timeout — none means Lean is unavailable. `release.lean-lang.org` may be
firewalled but the **GitHub release asset is allowlisted**; the blocked cache
host is Azure blob `lakecache.blob.core.windows.net`, which the orphan-branch
restore never touches. First `grep -ri "<error>" .claude/skills/ AGENTS.md docs/`.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/memory-traps.md` (owner card "Traps and stable facts only")._
