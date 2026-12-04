**Conjecture (C9-H).** The β-decay $Q$-value is the nine-strand core release: $Q_\beta = \Delta F$, equivalently $m_n - m_p = m_e + \Delta F$ (`hopfQuantum_iff`).

Reading: the electron's Hopf-link quantum is present before the transition (in the down strand) and after it (as the asymptotic electron). Without it, the logarithmic law reads the nucleon-only release as $m_n - m_p$ (owner ruling 2026-11-28). Every known route to this statement assumes the energy balance class with the neutral-state energy $E_\Omega = 0$ written in, so it is not discharged. With C9-F, C9-H gives $Q_\beta = 2\Lambda L(q)$ and nothing more (`c9F_and_c9H_iff`).

Lean: class `NineStrandHopfQuantum` in [`NineStrandBetaAmplitude.lean`](../lean/QOU/Nuclear/NineStrandBetaAmplitude.lean); `hopfQuantum_iff` in [`BetaDecayConjectureAudit.lean`](../lean/QOU/Nuclear/BetaDecayConjectureAudit.lean).
