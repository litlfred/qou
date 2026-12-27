---
$schema: folio-memory/v1
id: docstring-figures-inherit-the-probe-s-hardcoded-constants-verification
label: trap
summary: "docstring figures inherit the probe's hardcoded constants → `verification-harness.md` §9"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
A new file quoted CODATA-**2018** residual figures (`t = 2.0975e-7`, from
`R_exp = 206.7682830` in its cited probe) while `constants.py` serves CODATA 2022
(211.2 ppb); the Lean window covered both — only the prose was stale on arrival.
Diff the probe's literal against `constants.py`; §9 has the inhabitation check.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/memory-traps.md` (owner card "Traps and stable facts only")._
