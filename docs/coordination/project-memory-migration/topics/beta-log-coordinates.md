---
name: beta-log-coordinates
description: 2026-12-06 beta Q as log-coordinate quotient; coordinate change no help; PR 12563, issue 12562
---
- Thread "Compute beta-decay differences in log coordinates"; PR 12563, issue 12562, audit docs/audits/2026-12-06-beta-decay-q-in-log-coordinates.md, handoff /mnt/project-files/handoff/section-beta-decay-log-coordinates.md.
- Scope (a) negative: dQ/drho invariant across rho, ln rho, o (7e-37). Model error is differential part (e_p-e_d median 0.56% x B_d/Q 221), common part 5e-5 of squared error; corr(e_p,e_d)=0.73. Needs ln(B_d/B_p) to 0.0045% for 1% Q.
- F2 (q0, s=10 assumed) best case 272x lower but already ~1e6 below AME floor.
- Open: model computing ln rho directly as one log-trace quotient; derive s instead of assuming.
- Env: probes need pip mpmath+python-flint, PYTHONPATH=computations:tools/qou-substrate/python.
