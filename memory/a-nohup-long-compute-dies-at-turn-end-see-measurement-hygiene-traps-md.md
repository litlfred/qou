---
$schema: folio-memory/v1
id: a-nohup-long-compute-dies-at-turn-end-see-measurement-hygiene-traps-md
label: trap
summary: "a `nohup … &` long compute dies at TURN END (see `measurement-hygiene-traps.md`)"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
Launching a long sweep as `nohup … &` inside a `run_in_background: true` Bash call
orphans it from the harness: it dies at the turn boundary, and the completion
notification's `exit code 0` describes the **wrapper**, not the compute. Measured twice
in one session (bean `qou-oiz3`) — both deaths coincided with the turn ending, on two
different producers, which is why both looked like probe failures. Pass the compute to
`run_in_background` **directly**, no `nohup`, no `&`. Before reporting progress on any
background sweep, check `pgrep -f <driver>` and the log's age — a tail alone cannot tell
"running slowly" from "dead six hours ago". Full write-up, and the stateless-driver
corollary that saved the run, in **`measurement-hygiene-traps.md`**.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/MEMORY.md` (owner card "Traps and stable facts only")._
