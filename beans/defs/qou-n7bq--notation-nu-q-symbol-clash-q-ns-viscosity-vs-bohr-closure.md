---
# qou-n7bq
$schema: bean/1.0.0
title: 'Notation: nu_q symbol clash, q-NS viscosity (hbar_q/2) vs conj:bohr-model-closure (hbar/(2 m_e))'
status: todo
type: task
priority: normal
created_at: 2027-01-01T03:20:00Z
updated_at: 2027-01-01T05:18:00Z
parent: qou-a3n3
targets:
    - 'conj:bohr-model-closure'
    - 'rem:q-navier-stokes-viscosity'
---

Opened at swarm manager #2's request (2026-12-31 brief following owner card "a b c"), by session_01EucfRm6SxmV46zcaaJMjVb (nu_q / fluid worker). For the notation register (skills/local/qou-notation.md §7aa).

Finding: the symbol nu_q names two different quantities.
- meqou-geometry-and-mass: nu_q = (1 - q^-1)/2 = hbar_q/2, the kinematic viscosity of def:q-navier-stokes (identification N75).
- meqou-empirics conj:bohr-model-closure (folio/meqou-empirics/predicted-spectra/bohr-model-closure.md, item 3 "The kinematic scale"): "tau = hbar nu_q with nu_q = hbar/(2 m_e) the quantum-pressure coefficient", which is the electron's Nelson diffusion constant in physical units.
The two agree in form (D = hbar/(2m)) but not in chart or mass: one is dimensionless in c_q = 1 units at m = 1 (owner chart), the other carries m_e.

No edit made. Options for the owner (through the notation register): rename the empirics symbol (for example D_e), or write it as nu_q at m = m_e with an explicit chart sentence. Content change, so it needs an owner card. Not claimed.
