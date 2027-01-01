The proposition has two halves. The positive half says that the Bethe–Weizsäcker coefficient and the trace-scaled weight $C_\lambda$ are not two independent families of numbers but two rescalings of one weight $\tilde w_\lambda$, so that each determines the other through the Hecke parameter alone. The negative half says that this weight is not the Markov weight $y_\lambda$. The first half follows from the definitions once the weight is known to be a well-defined element of the coefficient ring; the second follows by comparing signs on partitions with more than two rows.

Work over a commutative ring $R$ in which $2$ is invertible, for instance $\mathbb{Q}(q)$ or $\mathbb{Z}[\tfrac12][q^{\pm1}]$, and write $h = q - q^{-1}$.

**Step 1: the weight is a well-defined Laurent-rational function of $q$.** The $q$-deformed Frame–Robinson–Thrall formula gives
$$
\dim_q(\lambda) = \frac{[n]_q!}{\prod_{x \in \lambda} [h(x)]_q},
\qquad\text{so}\qquad
\tilde w_\lambda(q) = \frac{\dim_q(\lambda)^2}{[n]_q!} = \frac{[n]_q!}{\prod_{x\in\lambda}[h(x)]_q^{\,2}},
$$
where $h(x)$ is the hook length of the cell $x$. Thus $\tilde w_\lambda$ depends only on the shape of $\lambda$, through its hook lengths, and lies in $\mathbb{Q}(q)$. At $q = 1$ every $[k]_q$ becomes $k$, and $\tilde w_\lambda(1) = (\dim V_\lambda)^2/n!$ is the classical Plancherel weight, which is the coefficient of the block $\lambda$ in the inverse non-commutative Fourier transform on $H_n$ ([non-commutative Fourier reading](#prop:wedderburn-as-noncomm-fourier)) and forms a probability distribution on the partitions of $n$ ([Plancherel weights](#meqou-foundations:prop:split-hecke-plancherel-weights)). So $\tilde w_\lambda$ is the $q$-analogue of the one weight that the Wedderburn decomposition attaches to each block; this is the sense in which it is canonical.

**Step 2: the two scalings and their cross-relation.** The BW mass coefficient and the trace-scaled weight are defined for every $\lambda$ by
$$
\beta_\lambda = -\tfrac12\,\tilde w_\lambda,
\qquad
C_\lambda = \tilde w_\lambda\cdot \tfrac{h}{2}.
$$
Both are multiples of the same $\tilde w_\lambda$, and the multipliers $-\tfrac12$ and $\tfrac h2$ do not depend on $\lambda$. Eliminating $\tilde w_\lambda$ gives
$$
\beta_\lambda\, h = -\tfrac12\,\tilde w_\lambda\, h = -C_\lambda
$$
for every $\lambda$. This relation needs no inverse beyond $\tfrac12$ and no hypothesis that $h$ or $C_\lambda$ is non-zero, so it holds in $R$ itself. Where $h \neq 0$ and $C_\lambda \ne 0$, as at any real $q > 0$ with $q \neq 1$ (see Step 3), dividing gives the ratio form $\beta_\lambda / C_\lambda = -1/h$, the same for every block. The ratio is the whole content of the claim that the BW coefficient and $C_\lambda$ "scale the identical weight": once one of them is known, the other is fixed by $q$, with no further information about $\lambda$.

**Step 3: positivity.** For real $q > 0$ every quantum integer is positive. In the balanced convention $[k]_q = (q^k - q^{-k})/(q - q^{-1})$, numerator and denominator have the same sign (and $[k]_1 = k$). In the unbalanced convention $[k]_q = 1 + q + \dots + q^{k-1}$, every term is positive. By the formula in Step 1, $\tilde w_\lambda(q)$ is a ratio of products of positive numbers, so $\tilde w_\lambda(q) > 0$ for every $\lambda$ and every $q > 0$. Consequently $\beta_\lambda < 0$ for all $q > 0$, and $C_\lambda$ has the sign of $h$.

**Step 4: $\tilde w_\lambda$ and $y_\lambda$ are distinct families.** The Markov weight $y_\lambda = \mathrm{tr}_M(p_\lambda)$ at the stabilisation parameter $z = q^3/(q^2+1)$ is given by the Ocneanu–Wenzl product over the cells of $\lambda$, whose numerator factor at a cell of content $c$ is $z\,q^{c} - z_-\,q^{-c}$ with $z_- = z - h$. This closed form goes back to \cite{wenzl1988}; it holds at every value of $z$. As shown in [the reconciliation of the Markov parameter](#meqou-geometry-and-mass:rem:markov-z-reconciliation), this $z$ satisfies $z = q^{4} z_-$, so the factor equals $z_- q^{2}(q^{2+c} - q^{-(2+c)})$, which vanishes at $c = -2$. Every partition with at least three rows has a cell of content $-2$, namely the first cell of its third row. Hence $y_\lambda = 0$ whenever $\ell(\lambda) \ge 3$, while $\tilde w_\lambda > 0$ by Step 3. On every such $\lambda$ the two weights therefore differ at every $q > 0$. This includes the self-conjugate partitions $(3,1,1)$ and $(3,2,1)$, which have content sum $\kappa_\lambda = 0$. So no identity $y_\lambda = \tilde w_\lambda$ holds on the stratum $\kappa_\lambda = 0$, and none is used: Steps 1–3 never refer to $y_\lambda$. The two families agree at $\lambda = (1)$, where both equal $1$. ∎
