*The uncalibrated pure-tower formula undershoots the :refterm[neutron]{#categorical-neutron} mass due to a $\Phi_q$ pole-distance asymmetry. The free-neutron :refterm[beta decay]{#beta-decay-skein} prediction must instead use the trace difference directly.*

The raw tower prediction relies on per-generator amplitudes that sit at different distances from the $q_0$ pole. This introduces an artificial scale difference between mirror nucleons. Bypassing the per-nucleon evaluation entirely, the uncalibrated beta-decay $Q$-value emerges directly from the difference of the Markov normal forms:

$$
  \mathfrak{Q}_\beta = \bigl|\mathrm{tr}_M(\Delta)\bigr| \cdot E_0 \approx 0.4491\;\mathrm{MeV},
$$

evaluated with the canonical Markov trace at $z = q_0^3/(q_0^2+1)$. Here $E_0 = m_e/\bigl(q_0(q_0-1)(1-\hbar_q^2)\bigr)$ is the tower-summed energy scale, with $\hbar_q = 1 - q_0^{-1}$; the order-zero form gives $0.4447$ MeV. This misses CODATA \cite{codata2022} by $-42.59\%$ ($-333.2$ keV); the $c_k$ ladder that would correct it at $z = q^3/(q^2+1)$ has not been derived. The scored value is not the $\Delta$ trace. It applies the $T^3$ weight split of the same $z = q_0^3/(q_0^2+1)$ trace to the $\gamma\gamma$ base $V^3 = (\sigma_0\sigma_1^{-1})^3$ and gives $\mathfrak{Q}_\beta \approx 0.3254$ MeV ($-58.40\%$) ([Symbolic $Q$-value of free neutron decay](../nuclear-interactions/neutron-qvalue-symbolic.md)). The $\Delta$ value is kept as an unscored comparison. It relies on the topological trace alone, avoiding the single-generator Kashaev approximations. The retired $z = 1$ coordinate sum, which weights every basis element by $1$ (the trace at $z = 1$, not a two-row Markov trace), gave $0.7836$ MeV, within $1.3$ keV of CODATA; it is kept only as a historical cross-check.
