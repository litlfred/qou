Let $R$ be a commutative ring with a unit $q$ in which the Jackson integers $[n]_q$, $n \ge 1$, are invertible, and let $i \in R$ with $i^2 = -1$. Let $E$ be an $R$-algebra of endomorphisms with an $R$-linear trace $\mathrm{tr} \colon E \to R$, and let $p_1, \dots, p_r \in E$ be idempotents with $p_j p_k = 0$ for $j \ne k$ and $\sum_j p_j = 1$, the projections to the blocks. Suppose that the generator acts on the block $j$ as a scalar $x_j$, so $X = \sum_j x_j p_j$, and that $x_j - x_k$ is not a zero divisor for $j \ne k$. Then:

1. The :refterm[categorical Fourier transform]{#categorical-fourier} of $f \in E$ is
$$
  \mathcal{F}[f](\xi) = \sum_{j} \mathrm{tr}(p_j f)\, \exp_q(i x_j \xi) .
$$
2. $\mathcal{F}[f] = \mathcal{F}[g]$ if and only if $\mathrm{tr}(p_j f) = \mathrm{tr}(p_j g)$ for every $j$.
3. Let $R$ have no zero divisors. If $\mathrm{tr}(p_j) \ne 0$ and $\mathcal{F}[p_j p_j] = \mathcal{F}[p_j]\,\mathcal{F}[p_j]$, then $\mathrm{tr}(p_j) = 1$ and $x_j = 0$.

So $\mathcal{F}$ records the trace of each block, labelled by the eigenvalue of the generator, and forgets the rest of the [component](#prop:categorical-fourier-peter-weyl). It does not turn the product on the blocks into the product of series. The product it respects is the one on [sequences of moments](#prop:categorical-fourier-exists).
