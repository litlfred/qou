One derives the gas constant $R_q = N_A(q) \cdot k_B$ directly from $q$ and the Borromean volume. A **categorical mole** consists of $N_A(q) = 12 / \mathfrak{m}_{C\text{-}12}(q)$ particles. The mass of Carbon-12 in QOU natural units is:
$$
  \mathfrak{m}_{C\text{-}12}(q) = \frac{12\,\mathrm{Vol}(\mathcal{B}_3) + 6\,\delta_{\mathfrak{n}} - B_{12}(q)}{\hbar_q^2}.
$$
Here $\mathrm{Vol}(\mathcal{B}_3) = 7.32772\ldots$ represents the Borromean volume, $\delta_{\mathfrak{n}}$ is the neutron--proton Skein mass difference, and $B_{12}(q)$ is the nuclear binding energy evaluated from the 66-crossing :refterm[transfer matrix]{#transfer-matrix-operator}.

The gas constant evaluates to:
$$
  R_q = \frac{12\,\hbar_q^3}{12\,\mathrm{Vol}(\mathcal{B}_3) + 6\,\delta_{\mathfrak{n}} - B_{12}(q)}.
$$
At leading order, neglecting binding energy and :refterm[neutron]{#categorical-neutron} mass corrections, this simplifies to:
$$
  R_q \approx \frac{(q-1)^3}{q^3 \cdot \mathrm{Vol}(\mathcal{B}_3)}.
$$
In this leading expression, $R_q$ depends on two inputs: the algebraic parameter $q$ and the topological invariant $\mathrm{Vol}(\mathcal{B}_3)$. Because $R_q$ is determined by $\mathfrak{m}_{C\text{-}12}(q)$ and $\hbar_q$, its numerical accuracy against CODATA \cite{codata2022} is inherited from the Carbon-12 mass evaluation rather than calibrated independently.

**Fundamental constants dictionary.**

| Constant | QOU expression | Depends on |
|----------|----------------|------------|
| $c$ | $1/(q-1)$ | $q$ only |
| $\hbar$ | $(q-1)/q$ | $q$ only |
| $G$ | $c_q^3 \hbar_q / S_{\mathrm{cell}}$ | $q$ only |
| $k_B$ | $1$ (natural units) | none |
| $R$ | $12\hbar_q^3 / (12\,\mathrm{Vol}(\mathcal{B}_3) + \cdots)$ | $q$, $\mathrm{Vol}(\mathcal{B}_3)$ |

The first three constants depend on $q$, while $k_B = 1$ fixes the temperature unit. The gas constant $R$ additionally involves the Borromean volume $\mathrm{Vol}(\mathcal{B}_3)$ because the mole definition ties the :refterm[aether]{#meqou-annexes:aether} units to the Carbon-12 baryonic mass scale.
