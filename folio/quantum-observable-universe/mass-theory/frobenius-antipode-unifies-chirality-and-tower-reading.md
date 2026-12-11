By [the antipode lemma](#lem:frobenius-antipode-unifies-chirality-and-tower), the natural way to send $\sigma_i \mapsto \sigma_i^{-1}$ on $H_n(\mathbb{Z}[q, q^{-1}], q)$ is the Kazhdan–Lusztig bar anti-involution $S$, with $S(q) = q^{-1}$. This remark records how the same operator $S$ appears in two places in the mass formula. It is a reading, not a theorem: neither item below is derived from the lemma.

1. The :refterm[chirality factor]{#frobenius-self-pairing-chirality} $a_K$ measures the asymmetry of the symmetric channel under $S$.
2. The neutron-tower closure evaluates the bar-symmetrisation $\hat V_0^{\mathrm{Frob}} := \tfrac{1}{2}(\hat V_0 + \hat V_0\circ S)$ of the per-generator volumes.

The operator $S$ fixes the bar-self-dual interface combination $\tfrac{1}{2}(\sigma_i + \sigma_i^{-1}) = \sigma_i - \tfrac{1}{2}h$ and swaps positive and negative crossings. It also intertwines the Markov trace with its bar conjugate: with $z(q) = q^3/(q^2+1)$, $\mathrm{tr}_{M,q}(\sigma_i^{-1}) = z(q^{-1}) = q^{-4} z(q)$, so the trace is not invariant under $\sigma_i \mapsto \sigma_i^{-1}$.
