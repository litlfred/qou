*Argument sketch.* Write the prefactor of the curvature-rank tail $\mathfrak{m}^{\geq 4}_{q,\mathcal{K}}(\mathcal{T})$ of the unified mass formula ([unified mass formula](#conj:unified-curvature-rank-mass-formula)), the constant in $\mathfrak{m}^{\geq 4}_{q,\mathcal{K}}(\mathcal{T}) = \alpha\sum_{k \geq 4}\Phi_k(\mathcal{K}, \mathcal{T})$, as $\alpha$, and set $G_q := \alpha/(8\,m_e)$. Since $m_e > 0$, this is well defined and $\alpha = m_e \cdot 8\,G_q$ holds identically, so the extraction of $G_q$ from $\alpha$ is well posed; this is the unconditional part of the statement. Its value is the displayed limit because $\alpha(q)$ is, by definition of the tail prefactor, the limiting ratio of $\mathfrak{m}^{\geq k}_{q,\mathcal{K}}(\mathcal{T})$ to $\sum_{j \geq k} \Phi_j(\mathcal{K}, \mathcal{T})$ as $k \to \infty$.

Now assume the conjecture, that the prefactor $\alpha$ is the [Borromean energy scale](#def:binding-scale-catalan) $m_e \cdot 8\,G$ with $G$ Catalan's constant. Then $m_e \cdot 8\,G_q = m_e \cdot 8\,G$, and dividing by $8\,m_e \neq 0$ gives $G_q = G$. Finally, the Borromean complement [decomposes into two regular ideal octahedra](#thm:borromean-complement), each of volume $4G$, so $8G = \mathrm{Vol}(\mathcal{B}_3)$; under the hypothesis the coefficient $8$ is therefore the octahedral count and not a free choice.

**Connection to :refterm[aether]{#aether} geometry.**

The remarks [Gravity emergent](#rem:gravity-emergent) and [GR aether geometry](#rem:gr-aether-geometry) describe a curvature of the aether. The conjecture supplies a categorical counterpart of a different kind: a dimensionless spectral invariant $G_q$ of the high-stratum residue of the Hecke-algebraic mass functional. No identification of $G_q$ with a dimensionful coupling is asserted.

**Corollaries.**

1. *No fitting.* Under the hypothesis, the tail prefactor contains no independent parameter: $\alpha/(8\,m_e) = G$ is Catalan's constant, and $8G$ is the Borromean volume.
2. *$q$-dependence.* If the residual cyclotomic pole structure ([full pole structure](#prop:full-pole-structure-mass-trace)) varies with $q$, then $G_q$ varies identically, and the hypothesis $G_q = G$ fails away from the $q$ at which it holds.
3. *The tail identity.* With the high-tower mass part read as the [log of the deep-block trace](#def:deep-block-trace-mass), the deep-tower mass deviates from $\alpha \cdot \sum_{k \geq 4} \Phi_k$ for every constant $\alpha$ once $n \geq 5$ ([rescaling proposition](#prop:plancherel-term-7-rescaling)), so the hypothesis needs a reading of the tail for which that identity holds.

$\square$
