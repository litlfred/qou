---
name: ye-dynamics-u1
description: 2026-12-05 Y(E)/U-1 dynamics search: shape only, scale is U-1 again; PR 11872
---
Thread "Derive energy dependence Y(E) and U-1". Issue 11870, PR 11872 (branch claude/project-thread-l7sbht), audit docs/audits/2026-12-05-yE-dynamics-and-U1.md, probe computations/qbeta/ye_dynamics_scale_probe.py.
- Shell transfer matrix eigenvalues q, -1/q: no real resonance; Nyquist mode Gamma/E = ln q/pi = 0.0332 (Reading, needs step=unit identification).
- Gyrator needs C; Maxwell limit needs cell length a; 0/12 dynamical numbers within 1% of q(q-1). Dynamics gives shape only; scale = U-1. Not compared to 20.21 MeV.
- Open for owner: name "one step = 1/E_unit" as a Reading beside U-1 (not raised).
