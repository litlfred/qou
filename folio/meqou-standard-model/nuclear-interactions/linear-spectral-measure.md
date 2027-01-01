*This definition records a choice of the model, not a derived statement.*

The *generator-mode unit* is the pair current unit $I_0^2$ that gives the Dirac word $X^2Y$ the weight $m_e$,
$$
  I_0^2\, w_2 = m_e, \qquad w_k = \hbar_q\, q^{-k},
$$
where the pair weight of the production binding is the Dirac-weighted spectral sum $I_0^2 \cdot \hbar_q q^{-1}\mathcal{M}_1(q^{-1}) \cdot b_1$, $\mathcal{M}_1(x) = (1+x)/(1-x)^3$ is the cubic spectral pole and $b_1$ is the one-slot Markov bond coefficient. For every invertible $q$ with $\hbar_q = 1 - q^{-1}$ invertible and every $m_e$ there is exactly one such $I_0^2$, namely $m_e\, w_2^{-1}$, so the choice restricts neither $q$ nor $m_e$.

**What follows.** Under the Dirac operator $\mathcal{D} = q^{-1}X + \hbar_q Y$, a word read until its first observation, $X^k Y$, carries weight $w_k = \hbar_q q^{-k}$, so spectral mode $k$ has weight ratio exactly $q^{-1}$ per step; this fixes the argument $x = q^{-1}$ of the pole, and the quadratic argument $q^{-2}$ is excluded. Since $\hbar_q q^{-1}\mathcal{M}_1(q^{-1}) = w_2 \cdot q\,\mathcal{M}_1(q^{-1})$, the choice gives the pair weight $m_e \cdot q\,\mathcal{M}_1(q^{-1}) \cdot b_1 = m_e (1+q) b_1/\hbar_q^3$, and conversely this pair weight forces $I_0^2 w_2 = m_e$. The choice has two equivalent forms. Writing $m_e$ through the unit $E_0$, $E_0\, q(q-1) = m_e$, it reads $I_0^2 = q^4 E_0$. On the linear ladder of the [spectral scale bridge](#meqou-foundations:prop:spectral-loop-current-scale-bridge), with gap $\Delta$, uniform pole offset $\Gamma_0$ and $I_0^2 = m_e$, it reads $\Delta^2(q-1) = q^3\Gamma_0$, and at $\Gamma_0 = \hbar_q$ it reads $\Delta^2 = q^2$.

**Why mode 2.** If instead the unit gives mode $j$ the weight $m_e$, the pair weight is $m_e\, q\,\mathcal{M}_1(q^{-1})\, b_1$ only for $j = 2$. Normalising the first activated mode $XY$ gives $m_e\,\mathcal{M}_1(q^{-1})\,b_1$, smaller by the factor $q$. Mode $k$ is the degree-$(k-1)$ piece $\operatorname{End}(V(k-1))$ of $\mathcal{O}(SL_2)$, of dimension $k^2$, so the choice says that the block $\operatorname{End}(V(1))$ of the fundamental representation carries $m_e$. No unit in this paper is shown to do this.

**The pole is a classical count.** $\mathcal{M}_1(x) = \sum_{k \ge 1} k^2 x^{k-1}$ weights spectral mode $k$ by $k^2$, the squared gap of a linear ladder $\lambda_k - \lambda_0 = k\Delta$. The Reeb-holonomy Laplacian and the content Casimir have quantum-integer eigenvalues, so the ladder carries quantum integers, and the cubic pole changes with them. With base-$x$ quantum integers $[k]_x = 1 + x + \dots + x^{k-1}$,
$$
  \sum_{k \ge 1} [k]_x^2\, x^{k-1} = \frac{1 + x^2}{(1 - x)(1 - x^2)(1 - x^3)}, \qquad |x| < 1,
$$
which is $\mathcal{M}_1(x)$ times $(1 + x^2)/((1 + x)^2(1 + x + x^2))$: strictly smaller on $0 < x < 1$, and $1/6$ of it as $x \to 1$. With symmetric quantum integers $[k]_q = (q^k - q^{-k})/(q - q^{-1})$, every term at $x = q^{-1}$ is at least $1$ once $q \ge 1$, so the series diverges. The factor $1/\hbar_q^3$ in the pair weight is therefore a property of the classical ladder, and which quantum integer the ladder carries has to be fixed before the measure is.
