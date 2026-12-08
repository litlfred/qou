---
# qou-qbnm
$schema: bean/1.0.0
title: Rename the misnamed E0 = 0.78233 MeV constant to Q_beta(n) in producers and witnesses
status: in-progress
type: task
created_at: 2026-11-30T22:22:00Z
updated_at: 2026-12-07T14:20:00Z
parent: qou-mfx2
---

The MeV multiplier 0.78233340931 used by the M_tower probes is Q_beta(n), the CAL-2 proxy, not E0 = m_e/(q0(q0-1)) ~ 4.186 MeV (computations/binding_canonical.py l.240-262). Docs and blocks were fixed in PR #10535 (F9) and #10529 (F10). Remaining: the .out.txt headers 'E0 = 0.7823...' in f11, f11b, f8 and f3b probes, and the constant name E_0_CALIBRATION_MEV in binding_3A_tower. Fix at the producers and rerun them (precision gates: no float64). Numbers are unchanged.

## 2026-12-07 — claimed (thread "Fix the mass formula", milestone sibling qou-mfx1)

Claimed by https://claude.ai/code/session_01Qmmkt68amx48GFd2QTgNiV. Branch claude/project-thread-8p0ex6.

## 2026-12-07 — in review: draft PR #12881 (issue #12880), branch claude/project-thread-8p0ex6 (https://claude.ai/code/session_01Qmmkt68amx48GFd2QTgNiV)
