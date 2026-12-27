---
$schema: folio-memory/v1
id: check-the-input-s-change-date-against-the-consumer-s-previous-run-not
label: trap
summary: "check the input's change date against the consumer's PREVIOUS run, not its new one"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
Asked why `option_e_multi_isotope_delta_lambda_probe_v3`'s
`tr_M` jumped +48.1 % on 2026-08-23, I checked whether its chi-* inputs changed
*at* that regeneration. They had not, and I wrote "stale inputs — REFUTED".
Wrong endpoint: the inputs changed on **08-10**, and the consumer had last run
on **08-09**. That test is *guaranteed* to report "unchanged" for exactly the
drift class being looked for, because a sweep re-runs the consumer without
touching its inputs. The window is `[consumer.computedAt_prev,
consumer.computedAt_new]`.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/measurement-hygiene-traps.md` (owner card "Traps and stable facts only")._
