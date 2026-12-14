---
# qou-38vi
$schema: bean/1.0.0
title: 'base-ring audit: Haar files use Field for intrinsic division (accepted, warn-only)'
status: completed
type: task
created_at: 2026-11-27T20:21:35Z
updated_at: 2026-12-14T23:46:29Z
parent: qou-dk7p
---

Thread 'Construct the O_q(SU(2)) Haar state' reports that the Field binders and field_simp calls flagged by scripts/base-ring-audit.py in HaarMomentKernel, OqSU2HaarPositivity, OqSU2HaarState and PickKernelSOS are intrinsic: haarMoment = (-q)^k/[k+1]_{q^2}, the Pick kernel 1/(1-xy), and the q-Pick denominators are quotients, and positivity needs an ordered field. The division-free parts (zeroWeightFunctional, torus invariance, invHom) are already over CommRing. Reason: division by q-integers and Pick denominators is intrinsic; the division-free parts are already over CommRing. base-ring-audit.py only has --shrink and never raises a count, so these stay as warn-only GREW lines. Open question: does the audit need an accept-with-reason mechanism rather than a hand edit to the baseline? OqSU2BudgetHaar and OqSU2BudgetSign belong to another thread and are not covered here.


## 2026-12-03 — measured (PR #10918, docs/audits/2026-12-03-dk7p-volume-baseRing-triage.md)
The intrinsic-division claim holds (q-integer and Pick denominators; positivity needs an order). New: base-ring-audit --check on main 7d3442341 is red far beyond these files: 712 NEW / 14 GREW; after a trial --shrink (not kept) still 600 entries over 399 files, Haar files among them as NEW. Owner options: (1) accepted-with-reason list in the baseline (recommended, ~30 lines); (2) restate Haar moments over CommRing with [k+1]_{q²} ∈ Rˣ (positivity parts still need an order); (3) do nothing (audit stays red). Not closed: waits on the choice.

## 2026-12-14 — reconciled (milestone drain batch E, thread "Work the strangler and mass-formula beans", session https://claude.ai/code/session_01Qmmkt5DCoqzswwWafzPcYV)
The open question is answered on main bef0c2941: scripts/base-ring-audit.py reads docs/audits/base-ring-exceptions.json, an accepted-with-reason list (option 1 of the 2026-12-03 note). HaarMomentKernel, OqSU2HaarPositivity, OqSU2HaarHankel, PickKernelSOS and the OqSU2Budget files are in it with their reasons. Nothing left for this bean.
