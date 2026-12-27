---
$schema: folio-memory/v1
id: chi-all-lambda-any-carries-its-own-dps-50-not-the-ambient-mp-dps
label: trap
summary: "`chi_all_lambda_any` carries its OWN `dps=50`, not the ambient `mp.dps`"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
`chi_general_word.chi_all_lambda_any(word, n, *, dps=50, …)` computes at its
keyword default whatever `mp.mp.dps` the caller set, so a probe at 60 dps
that omits `dps=` gets 50-digit characters and only its `y_λ` at 60. Symptom
(measured 2026-09-12, bean `qou-vn6h`): an Ursell round-trip at A = 7 —
cumulants of magnitude ~37 with binomial weights up to 35 cancelling to 2.7 —
failed a `1e-50` check at ~1e-48 while the same check passed at A = 4 in
#7200, because four digits of cancellation ate the 50 that were actually
there. Pass `dps=DPS` explicitly at every call site; a green at small A is
not evidence the precision is what the header says.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/memory-traps.md` (owner card "Traps and stable facts only")._
