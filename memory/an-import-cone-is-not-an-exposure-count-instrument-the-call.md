---
$schema: folio-memory/v1
id: an-import-cone-is-not-an-exposure-count-instrument-the-call
label: trap
summary: "an IMPORT cone is not an EXPOSURE count; instrument the call"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
Measured 2026-09-19 (`qou-oiz3`, PR #7443). The float64 `q_int` has an import cone of
**1290 files / 919 committed witnesses**, and that number is correct for its question and
useless for planning a refresh. Instrumenting `q_int` with a call counter and running 100
in-cone producers: **56 of 57 that completed call it exactly SIX times, all at import time
inside `pyhecke/constants.py`** (`_bare_alpha_em`/`_bare_alpha_inv` at `:112-113`,
`FIG8_F_COUL` at `:257`). One called it 67,934 times — and that one is the only witness in
the whole exercise that moved besides the 15-call case.

So the before/after mover rate was **1 of 18 = 5.6 %**, against a plan sized off 919. The
predicate that actually identifies the exposed set is *"calls the primitive at RUNTIME"*,
which a counter decides in one run per producer and no grep can.

**State it as a floor.** 43 of the 100 were untraced (45 s timeout, and `atexit` does not
fire on a kill) — and the heavy producers are exactly the likely runtime users.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/memory-traps.md` (owner card "Traps and stable facts only")._
