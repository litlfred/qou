---
# qou-25xo
$schema: bean/1.0.0
title: 'F20 picks R_Bor over R_4 by matching CODATA (choice by the miss)'
status: in-progress
type: bug
priority: high
tags:
    - fit-audit-2026-12-25
    - needs-owner
created_at: 2026-12-25T14:40:00Z
updated_at: 2026-12-25T16:08:12Z
parent: qou-myts
---

Finding of the 2026-12-25 retirement fit audit (docs/audits/2026-12-25-ntable-ftable-retirement-fit-audit.md (PR pending, branch claude/retirement-fit-audit-2026-12-25)). Audit only: no row was changed; what to do with the row is the owner's call.

f20_borromean_pion_cloud_and_recoil_bridge_probe.py lines 566-569 eliminate R_4 when below 92% of CODATA; selection_rationale (703-707) gives only that reason. F28 and F25 inherit the R_Bor choice.

2026-12-25T16:08:12Z: register status changed per owner ruling in https://github.com/litlfred/qou/pull/19344 (bean qou-rg25).

_2026-12-26_ — Note (thread "Derive the Dirac operator follow-ups"): main 4278583f030 (2026-12-26, f20_microscopic_ga_and_rbor_probe.py + Lean bridge) claims a non-empirical R_Bor-vs-R_4 selection via the N47 FCC touching-bag Kepler ceiling. Whether that closes this bean is the owner's call; not claimed.

_2026-12-26T12:05Z_ — Claimed by thread "Derive the Dirac operator follow-ups" (https://claude.ai/code/session_01VQDpPfbmCjxD4Y5mVNx9Cm); the Anti-gravity takeover thread confirmed it is not on it. Finding: the Kepler ceiling of 4278583f030 is non-circular when N47 rests on mechanisms B/C (not A, which uses R_Bor). R_4 (touching diameter 1.6325 λ̄_π) overpacks at every d in the R_Bor-free bracket [1.4208, 1.5764]; R_Bor (1.4965) passes only for d ≥ 1.4965, incl. d = 3/2. One-sided: excludes R_4, does not derive R_Bor. Audit docs/audits/2026-12-26-f20-rbor-kepler-noncircularity.md (docs PR). Relabel of the F20 radius choice goes on an owner card.

## 2026-12-26 derivation attempt (Dirac follow-ups thread)
- Preregistered H1–H5 (/mnt/project-files/f20-rbor-derivation-2026-12-26/preregistration.md). No-go: Kepler saturation at d = 3/2 gives G = 0.918849…, not G_q(q₀) = 0.916718… (0.23 % off), so R_Bor is not derived. R_4 = lim_{q→∞} R_Bor(q).
- N47 mechanism B uses PDG m_ρ (g_ρ^KSRF1); converged 200-shell value 1.2705. R_4 exclusion now rests on mechanism C only. PRs #19806 (relabel), #19784 (audit).
