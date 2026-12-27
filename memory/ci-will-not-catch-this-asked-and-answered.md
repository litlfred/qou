---
$schema: folio-memory/v1
id: ci-will-not-catch-this-asked-and-answered
label: stable
summary: "CI will not catch this; asked and answered"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
The gates were already strict in `.github/workflows/witness-staleness.yml`
and three dirty witnesses reached `main` anyway (bean `qou-mnrd`). That
workflow is `workflow_dispatch:` only under the 2026-06-30 Actions-billing
directive, so on a push it never runs. Leaving it dispatch-only was
**reaffirmed by the owner 2026-08-09** with that failure cost on the table,
against both a path-filtered trigger and full push+PR triggers. Do not
re-propose enabling it without a new reason.

Beans `qou-mnrd` and `qou-82ur` reached the same finding from opposite
directions: dirty witnesses land, get drained, and are replaced by
different dirty witnesses.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/MEMORY.md` (owner card "Traps and stable facts only")._
