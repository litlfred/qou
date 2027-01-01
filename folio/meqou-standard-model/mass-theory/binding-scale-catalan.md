Let $\mathcal{B}_3 = (\sigma_0\sigma_1^{-1})^3 \in B_3$ be the canonical Borromean braid word, whose closure is the Borromean rings ${6^3_2}$, and let $G = \sum_{k=0}^{\infty} (-1)^k/(2k+1)^2$ be Catalan's constant. The **:defterm[Borromean energy scale]{#borromean-energy-scale}** is

$$
  \alpha = m_e \times \mathrm{Vol}(\mathcal{B}_3)
         = m_e \times 8G ,
$$

where $\mathrm{Vol}(\mathcal{B}_3)$ is the hyperbolic volume of the complement of the Borromean rings.

The equality $\mathrm{Vol}(\mathcal{B}_3) = 8G$ is a theorem of hyperbolic geometry: the complement decomposes into two regular ideal octahedra, each of volume $4G$. The use of $\alpha$ as the unit of a binding energy is a choice, and no argument derives it.

**Not the algebraic quantum volume.** The volume is not the value of the [algebraic quantum volume](#meqou-geometry-and-mass:def:algebraic-quantum-volume) $V = \mathrm{tr}_M(\mathcal{B}_3)$ at the physical $q$. With $h = q - q^{-1}$, the closed form of this trace satisfies $(1 - V)(h^2 + 4) = h^4(h^2 + 3)$. So $V \le 1$. For $\tfrac12 \le q \le 2$ one has $h^2 \le \tfrac94$, and then $1 - V \le 5$. This gives $\lvert V\rvert \le 4$ on this range, while $8G > 8\,(1 - \tfrac19) > 6$.

**Reading $\alpha$ as the tail prefactor.** When $\alpha$ is read as the prefactor of the universal curvature-rank tail, $\mathfrak{m}^{\geq 4} = \alpha\sum_{k\geq 4}\Phi_k$, with the high-tower mass part the [log of the deep-block trace](#def:deep-block-trace-mass), rescaling forces the prefactor to be $1/W_{\geq 4}$, the inverse Molien mass of the deep strata, and no constant exists for $n \geq 5$ ([rescaling proposition](#prop:plancherel-term-7-rescaling)). The scale defined here does not supply that prefactor.

**Comparison boundary.** With $m_e$ set to its CODATA \cite{codata2022} value (the $\mathrm{Cal}_e$ unit), $\alpha \approx 3.7445\;\mathrm{MeV}$. This numerical value is where the definition meets measurement; it is not part of the definition.
