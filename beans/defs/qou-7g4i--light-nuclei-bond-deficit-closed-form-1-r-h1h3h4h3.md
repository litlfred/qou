---
# qou-7g4i
$schema: bean/1.0.0
title: 'Light-nuclei bond deficit: closed form 1 − r₂ = h⁴(1+h²)(3+h²)/(4+h²−3h⁴−h⁶); compile the Lean draft'
status: completed
type: task
priority: normal
created_at: 2026-11-29T16:44:47Z
updated_at: 2026-12-14T23:49:53Z
parent: qou-myts
---

From the accuracy error-sources thread: exact over ℚ(q), checked against the 80-digit witness. Consequence: the ruled V³ bond gives B₂ ≤ 0.0021·E for any energy unit, so it cannot bind at the MeV scale; the A = 3, 4 shape is not derivable from the 36 cells. The Lean draft has sorry in the log bounds and was not compiled.

Source: /mnt/project-files/accuracy-error-sources-2026-11-29/derive-nuclei.md (filed 2026-11-29 by the thread "File today's explorations under milestones").



## 2026-12-14 — reconciled (completed) in the milestone-backlog drain (qou-sfms, batch A)
Evidence: PR #10864 (772dbd32f4e, merged 2026-12-02) proves the light-nuclei V^3 bond-deficit closed form in Lean and finalises the proofs (the 'compile the Lean draft' ask), with the block JSON-LD updated. The consequence recorded here (the ruled V^3 bond gives B_2 <= 0.0021*E, so it cannot bind at the MeV scale) is unchanged.
Thread: Reconcile the compute and accuracy backlog (session https://claude.ai/code/session_01Qmmkt5ZMWZazqDu6gwQaua).
