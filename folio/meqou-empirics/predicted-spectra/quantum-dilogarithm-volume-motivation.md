The Markov trace of a nuclear word is a product of generator volumes $\prod_i \hat{V}_i$ ([factorization theorem](#meqou-foundations:thm:markov-trace-generator-ordered-factorisation)), so its logarithm $\Phi_q$ is a sum with one term for each generator.

**Three volumes of a knot.**

| Volume | Formula | Read from |
|--------|---------|---------|
| Hyperbolic | $\mathrm{Vol}(S^3 \setminus K)$ | the geometry of the complement |
| Hecke weight | $\sum_w \lVert c_w\rVert\, \ell(w)$ | the normal form of the word |
| Quantum dilogarithm | $\Phi_q = \sum_i \log \lvert\hat{V}_i\rvert$ | the Markov trace |

They are different numbers, and no relation between them is proved here.

**$\Phi_q$ is not a binding energy.** A single crossing of two nucleons has the factor $z$ for two protons, $z - h$ for two neutrons and $z - h/2$ for a mixed pair, with $h = q - q^{-1}$. The mixed factor is the mean of the other two. So for $q > 1$ every strictly monotone function of the factor, and the logarithm is one, keeps the deuteron strictly between the two like pairs: if a threshold on that function binds the deuteron, it also binds one of them. At $q = 1$ the last generator of the word carries one crossing with the factor $\tfrac12$ and no factor exceeds $1$, so $\Phi_1 \le -\log 2$ for every nucleus with at least two nucleons, and $\Phi_q/\hbar_q^2$ has no finite limit there.

Formal statements: [the mixed pair and the last generator](../../quantum-observable-universe/lean/QOU/MassTheory/DilogVolumeNotBinding.lean).
