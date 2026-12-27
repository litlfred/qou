---
$schema: folio-memory/v1
id: a-non-zero-exit-is-not-a-defect-and-a-traceback-is-not-either
label: trap
summary: "a non-zero exit is not a defect, and a traceback is not either"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
Established 2026-08-24, after "14 crash" was corrected to **2**:

- **4 exit non-zero BY DESIGN** and explain themselves on **stdout**, which
  a stderr-only harness never sees. `low_isotope_mass_table` refuses when
  precision would fall below `target_dps`; `qbeta_braid_nf_sdp_offset_probe`
  refuses because `mp.lu_solve` would *not* raise and running would "publish
  laundered numbers". Two more write their witness successfully and *then*
  exit non-zero.
- **1 raises its guard instead of exiting** — `qbeta_habiro_phase5q_dn` dies
  on `AmDifferenceInvalid`, a `ValueError` subclass defined for exactly
  this. The discriminator is whether the exception type is one the
  producer's own cone defines.

A producer-runner must do all seven or its verdicts are about itself: set
`PYTHONPATH`; skip scripts declaring required positionals; clean the tree
**before** each run as well as after; try both `cwd=<producer dir>` and
`cwd=<repo root>` (some paths are repo-root-relative); capture **stdout** as
well as stderr; check for a **traceback** rather than trusting the exit
code; then check whether that traceback's type is a guard the corpus
defines.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/producer-health.md` (owner card "Traps and stable facts only")._
