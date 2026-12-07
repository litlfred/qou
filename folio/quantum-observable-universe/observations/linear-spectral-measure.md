**Conjecture.** The pair weight of the production binding is $m_e \cdot q\,\mathcal{M}_1(q^{-1}) \cdot b_1$, where $\mathcal{M}_1(x) = (1+x)/(1-x)^3$ is the cubic spectral pole and $b_1$ is the one-slot Markov bond coefficient.

The closed form $q\,\mathcal{M}_1(q^{-1}) = (1+q)/\hbar_q^3$ is proved, so under the conjecture the pair weight is $m_e (1+q) b_1/\hbar_q^3$. The hypothesis is the linear argument $x = q^{-1}$: the quadratic argument $q^{-2}$ is equally well formed, and $\mathcal{M}_1(q^{-1})/\mathcal{M}_1(q^{-2}) = (1+q^{-1})^4/(1+q^{-2})$, which is $8$ at $q \to 1$.

The argument is derived; the prefactor is not. Under the corpus Dirac operator $\mathcal{D} = q^{-1}X + \hbar_q Y$, a word read until its first observation, $X^k Y$, carries weight $\hbar_q q^{-k}$, so spectral mode $k$ has weight ratio exactly $q^{-1}$ per step: the linear argument, not $q^{-2}$. The same law gives the spectral sum $\hbar_q q^{-1}\mathcal{M}_1(q^{-1})$, and $\hbar_q \cdot q\,\mathcal{M}_1(q^{-1}) = q^2 \cdot \hbar_q q^{-1}\mathcal{M}_1(q^{-1})$. So with the unit $I_0^2 = m_e$ the conjecture fails for every $q > 1$; it holds only if the unit carries the factor $q^2/\hbar_q$. The open datum is that unit, not the argument.

**The pole is a classical count.** $\mathcal{M}_1(x) = \sum_{k \ge 1} k^2 x^{k-1}$ weights spectral mode $k$ by $k^2$, the squared gap of a linear ladder $\lambda_k - \lambda_0 = k\Delta$. The Reeb-holonomy Laplacian and the content Casimir have quantum-integer eigenvalues, so the ladder carries quantum integers, and the cubic pole changes with them. With base-$x$ quantum integers $[k]_x = 1 + x + \dots + x^{k-1}$,
$$
  \sum_{k \ge 1} [k]_x^2\, x^{k-1} = \frac{1 + x^2}{(1 - x)(1 - x^2)(1 - x^3)}, \qquad |x| < 1,
$$
which is $\mathcal{M}_1(x)$ times $(1 + x^2)/((1 + x)^2(1 + x + x^2))$: strictly smaller on $0 < x < 1$, and $1/6$ of it as $x \to 1$. With symmetric quantum integers $[k]_q = (q^k - q^{-k})/(q - q^{-1})$, every term at $x = q^{-1}$ is at least $1$ once $q \ge 1$, so the series diverges. The factor $1/\hbar_q^3$ in the pair weight is therefore a property of the classical ladder, and which quantum integer the ladder carries has to be fixed before the measure is.

Lean: class `LinearSpectralMeasure` and theorem `pairWeight_eq` in [`ProductionBindingHypotheses.lean`](../lean/QOU/Nuclear/ProductionBindingHypotheses.lean); `diracModeWeight_succ`, `dirac_spectral_trunc`, `production_eq_dirac_mul`, `not_linearSpectralMeasure_of_dirac_law` in [`LinearSpectralMeasureReduction.lean`](../lean/QOU/Nuclear/LinearSpectralMeasureReduction.lean).

Quantum integers: `quantum_casimir_generating_series`, `quantumM1_mul`, `quantumM1_lt_classical`, `one_le_symTerm`, `le_sum_symTerm` in [`QuantumSpectralMeasure.lean`](../lean/QOU/Nuclear/QuantumSpectralMeasure.lean).
