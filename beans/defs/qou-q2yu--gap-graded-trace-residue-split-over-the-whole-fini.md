---
# qou-q2yu
$schema: bean/1.0.0
title: 'GAP: graded-trace residue split over the whole finite filtration'
status: completed
type: task
priority: normal
created_at: 2026-11-22T10:47:14Z
updated_at: 2026-11-22T11:52:25Z
parent: qou-uwyf
---

Extend graded_trace_residue_split_of_section (one step J1<=J0) to a finite descending chain J^0>=...>=J^N=0 with sections s_l: tau x = sum_l tau(s_l(sigma_l x_l)), unique. Lean: QOU/BraidKnot/GradedTraceResidueSplit.lean. Identification with Habiro residues Res_GB stays separate.

Follow-up to qou-02q4 (PR #9001, merged). Owner 2026-11-22: 'Fill the gaps ... Make them beans and work them.' Session https://claude.ai/code/session_01Qmmkt5ngCVGxt8cKmAnoR2

2026-11-22: graded_trace_residue_split_filtration proved (sorry-free, axioms clean), branch claude/fill-lean-scope-gaps-2026-11-22. Complete on merge.

2026-11-22: merged in PR #9009 (main e17f7a8a22).
