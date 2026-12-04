**Conjecture.** The pair weight of the production binding is $m_e \cdot q\,\mathcal{M}_1(q^{-1}) \cdot b_1$, where $\mathcal{M}_1(x) = (1+x)/(1-x)^3$ is the cubic spectral pole and $b_1$ is the one-slot Markov bond coefficient.

The closed form $q\,\mathcal{M}_1(q^{-1}) = (1+q)/\hbar_q^3$ is proved, so under the conjecture the pair weight is $m_e (1+q) b_1/\hbar_q^3$. The hypothesis is the linear argument $x = q^{-1}$: the quadratic argument $q^{-2}$ is equally well formed, and $\mathcal{M}_1(q^{-1})/\mathcal{M}_1(q^{-2}) = (1+q^{-1})^4/(1+q^{-2})$, which is $8$ at $q \to 1$.

Lean: class `LinearSpectralMeasure` and theorem `pairWeight_eq` in [`ProductionBindingHypotheses.lean`](../lean/QOU/Nuclear/ProductionBindingHypotheses.lean).
