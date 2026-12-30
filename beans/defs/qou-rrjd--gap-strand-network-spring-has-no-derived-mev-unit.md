---
# qou-rrjd
$schema: bean/1.0.0
title: 'GAP: strand-network spring has no derived MeV unit or inertia (Volume One)'
status: todo
type: task
priority: normal
created_at: 2026-12-29T21:45:00Z
updated_at: 2026-12-30T00:01:49Z
targets:
    - 'prop:colour-ladder-massive-kenyon-chain'
    - 'prop:braid-stiffness-damping'
parent: qou-0uga
---

Owner question 2026-12-29 21:17Z (thread "Fit light and heavy nuclei together"): "So we are missing something like a spring constant derivation in the qou/ volume One?"

What Volume One has (derived, dimensionless): the open TL / massive Kenyon chain mass m^2 = [2]_q - 2 = (q-1)^2/q > 0 (Lean MassiveKenyonChain.mass_sq) and its full harmonic spectrum [2]_q - 2cos(pi m/N); the stiffness family V(c) = (q^c - q^-c)^2 (rem:braid-mechanics-reading; spring audit PR 11136). Braid and fusion directions are anti-springs at real q > 1. On a nucleus's contact graph the strand-network operator m^2 I + L is positive definite (Lean QOU.Nuclear.StrandHarmonic.energy_pos), so every harmonic is fixed up to one overall frequency unit.

What is missing: the step from dimensionless stiffness to a frequency in MeV, i.e. an energy unit (the U-1 problem) and an inertia (m_N in strand units). Without it the zero-point energy of the bond network has a derived shape and an undetermined size. Three named premises are being scored, not adopted: oscillator hw_BM, formal bond curvature (eps = hbar c/d), E_osc = m_e/(q-1)^2 (target-5 step 7, issue #21591 follow-up). Related: qou-mbfv (energy-to-length map), qou-59j5 (extensive-term scale).

Done when: a derivation of the frequency unit of the strand harmonics from corpus objects (no measured input), or a proved no-go.
