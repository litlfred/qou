---
# qou-nk51
$schema: bean/1.0.0
title: 'Derive the two-level BCS gaps 27/26 and 33/26 E_TD (named choice N51)'
status: completed
type: task
priority: normal
tags:
    - n-table
    - nuclear
    - named-choice
    - unstaffed
parent: qou-nt00
related: [qou-dn2m]
created_at: 2026-12-11T14:45:00Z
updated_at: 2026-12-16T17:44:53Z
---

Opened 2026-12-11 on the owner card (verbatim) *"Named choices, no number change"* and the owner's words in thread "Audit the production nuclear constants": *"try derive fitted"*, *"make sure tracked"*. Audit: docs/audits/2026-12-11-production-nuclear-constants.md (PR #13437). Producer: computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py (#13354 arm_4).

The production arm reads the proton 2f7/2–1h9/2 and neutron 2g9/2–1i11/2 gaps above ²⁰⁸Pb at the chamber point (ω, C, D) = (400, 26, 10). (400, 27, 10) is equally admissible and unused, and this point has D/ω = 1/40, not N50's 11/500, so the arm uses two Nilsson points.

**Task.** Replace the hand-picked chamber point by the arm's own (C_K(q₀), D_N) spectrum, so the gaps follow from N50 (or from its derivation). That makes N51 derived from N50. Literature: Mayer–Jensen 1955.

**Rules.** No fitting; preregister; production change needs the owner's card. Effect today: WKB 1.003 vs 0.991 dex only.

## 2026-12-15 — derived in a probe (owner card T1 option A; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
The C1 gaps are exactly 9(C−2D), 11(C−2D) at a different Nilsson point (sympy). At the arm's own (C_K, 11/500) they are 1.51 and 1.85 MeV at 210Po, so N51 follows from N50. PR #14600, issue #14591. Production adoption needs an owner card; keep open until then.

- **Completed (2026-12-16T17:44:53Z)**: Merged in `litlfred/qou#15237` (`origin/main @ 9f251112c28`, owner Option 1 approval).
