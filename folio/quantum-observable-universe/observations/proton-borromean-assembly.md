**Conjecture.** The proton mass is the multiplicity $\dim V_{(2,1)} = 2$ times the muon-dressed Borromean term minus the per-constituent electron binding $|\mathfrak{S}_3| = 6$: $m_p = 2\,(m_\mu F_{\mathrm{Bor}} - 6\, m_e)$.

Under the conjecture the flat identity $m_p = 2 m_\mu F_{\mathrm{Bor}} - 12\, m_e$ is proved (`proton_mass_substrate_identity`), with $12 = 2 \cdot 6$ derived. The linear assembly law and the two integers are the hypothesis.

This identity, with $m_\mu/m_e = \mathrm{Vol}(4_1)/\hbar_q^2$, is the $q_0$ calibration (owner, 2026-12-04): it fixes $q_0$, so the proton mass cannot test it and no scorecard row is conditional on it. Every row that uses $q_0$ depends on it as a calibration. The integer $12$ follows from the assembly law, which is itself the hypothesis; no independent derivation of $12$ is on record. It is load-bearing: $d\ln\alpha^{-1}/d\ln q \approx 6.84$ at $q_0$, so a shift of the integer moves $q_0$ and every row that uses it. The muon row tests the [lepton relation](#conj:muon-lepton-relation).

Lean: class `ProtonBorromeanAssembly` in [`ProtonBorromeanAssembly.lean`](../lean/QOU/Nuclear/ProtonBorromeanAssembly.lean).
