---
# qou-ql19
$schema: bean/1.0.0
title: 'DEFECT (verified): tracked artifacts dashboard_raw_output_low.md + _sweep.md (repo ROOT, not computations/) carry a SUPERSEDED bond-type L: header says pn=0.534, but docs/audits/2026-06-16-b-sym-linear-chain-closed-form.md:62 and the current _bond_type_L code both give pn=0.929. Regenerate or delete. NOTE: the specific ''err=1.00 deuteron'' row was reported by a subagent and NOT independently confirmed'
status: completed
type: bug
priority: normal
tags:
    - reorg-2026-10-04
    - compute-accuracy
created_at: 2026-08-10T02:01:31Z
updated_at: 2026-12-14T23:51:00Z
parent: qou-mub3
---

Reconciled 2026-12-14 (milestone drain qou-sfms, batch C): done on main @ba19585. dashboard_raw_output_low.md and dashboard_raw_output_sweep.md are no longer tracked at the repository root: both now sit in docs/_archive/orphan-top-level/, where nothing reads them as current.
