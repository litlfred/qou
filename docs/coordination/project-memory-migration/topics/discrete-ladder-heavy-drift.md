---
name: discrete-ladder-heavy-drift
description: 2026-12-06 why discrete contact-graph ladder loses heavy accuracy; PR 12314, issue 12303
---
- Probe computations/probes/discrete_ladder_heavy_drift/, audit docs/audits/2026-12-06-discrete-ladder-heavy-drift.md.
- Infinite FCC band at filling 1/4: asymmetry coefficient 4.79 MeV vs continuum 11.67 (ratio 0.41, filling fixed at every A). Heavy weighted LE 1.78 -> bulk lattice 2.20 -> finite graph 2.51. GD vs GN only 0.07 apart; DEC Laplacian on FCC equals GN/GD exactly.
- LE light 27.3 % is equal-spacing linearisation: volume-only Weyl levels W0 give light 11.6, heavy unchanged; Neumann surface W2 mean 2.16 / weighted 1.62 / light 7.3. Sign of surface term not derived (selection warning); no Lean class, nothing wired.
- Needed-scale diagnostic per band non-monotone (0.58,0.52,0,0.23,0.52,0.89): LE heavy accuracy partly cancels base over-binding.
- 8/12 preregistered predictions failed; first k-grid method did not converge, replaced by z-integral.
- Next: Lean class for Weyl level law; derive boundary condition.
