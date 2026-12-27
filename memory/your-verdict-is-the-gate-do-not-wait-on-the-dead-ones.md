---
$schema: folio-memory/v1
id: your-verdict-is-the-gate-do-not-wait-on-the-dead-ones
label: stable
summary: "your verdict IS the gate; do not wait on the dead ones"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
CI auto-triggers are disabled (2026-06-30; `build.yml` dispatch-only, no
`lean_ci.yml`); Gemini is sunset (2026-08-01); Copilot reviews DO arrive (3–4
min) but are quota-rationed, and `get_check_runs` = 0 does not discriminate
(bean `qou-gwe9`, owned by `merge-coordinator`). Never write "CI green"; say
which verification you ran. A library file under `content/<paper>/lean/QOU/**`
has no sidecar — nothing but you checks it.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/memory-stable.md` (owner card "Traps and stable facts only")._
