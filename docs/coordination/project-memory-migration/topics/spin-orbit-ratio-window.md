---
name: spin-orbit-ratio-window
description: 2026-12-06 closure test constrains C/D not the 1/2; PR 12343, issue 12342
---
- Probe computations/probes/spin_orbit_ratio_window/, audit docs/audits/2026-12-06-spin-orbit-ratio-window.md. Scope (a), nothing wired. 1/2 not derived.
- Window (>=6 of 7 magic) = 464/2501 grid pts, C/D 2.18..22.7; D=0 never >=4. C=q0-1,D=(q0-1)/4 gets 6 (misses 126); C=(q0-1)/2 same D gets 4-5 (near-tie). Premise (q0-1)/2 may be Nilsson k (l.sigma coefficient), not shown.
- Trap: nonexact audit goes RED on a literal mp.dps; use set_compute_dps(). Substrate import needs mpmath + python-flint.
- 2026-12-06 follow-ups merged: PR 12360 (Dirichlet ball <=3 hits), 12362 (Neumann 0; finite sharp well E_F reaches 28/50/82), 12376 (Yukawa-folded edge, depth E_F, full C: 6/7 at A=208, half C 4; depth 1.2-1.3 E_F gives 7/7 incl 126, depth a scan not derived). C is the l.s coefficient; (q0-1)/2 = kappa = -C/2, so N43's 1/2 is a convention result. No derived D or mu found (Weyl law l-blind).
