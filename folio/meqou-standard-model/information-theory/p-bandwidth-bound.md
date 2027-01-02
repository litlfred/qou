Let $(L_N)$ be a family of links with $c = 3N$ crossings. Call the family *of polynomial bandwidth* when its Skein polynomials $P_{L_N}(q)$ can be extracted within
$$
  t(c) \leq \mathfrak{B}(q)^{-1} \mathrm{poly}(c)
$$
Planck steps, where $\mathfrak{B}(q) = q\eta_q / (q-1)^2$ is the :refterm[information bandwidth]{#meqou-geometry-and-mass:information-bandwidth} per :refterm[Planck time]{#meqou-geometry-and-mass:planck-time}.

At a fixed $q > 1$ the factor $\mathfrak{B}(q)^{-1}$ is a positive constant, so it can be absorbed into the polynomial. The condition then says exactly that the extraction takes polynomially many Planck steps. So this is a way to express polynomial time in units of bandwidth, and not a further claim. A real question remains: whether every such extraction comes from a factored form of polynomial size.

**What is known about the factored form.**
One would like an equivalence: a family is of polynomial bandwidth if and only if its polynomials have a factored form with $O(\mathrm{poly}(c))$ factors. Polynomial-time computations do give such families, by the standard simulation. If a polynomial-time Turing machine decides the problem, one encodes it as a braid with $c = O(\mathrm{poly}(N))$ crossings. The :refterm[transfer matrix]{#transfer-matrix-operator} product ([transfer matrix](#prop:skein-polynomial-transfer-matrix)) computes $P_L(q)$ using $O(c)$ matrix multiplications. Each multiplication costs $O(1)$ Planck steps.

For the equivalence, one observes that extracting $P_L(q_0)$ requires resolving the value of a rational function at a specific point. For the nuclear presentation on $A$ strands, with $c = \binom{A}{2}$ crossings, the [transfer matrix](#prop:skein-polynomial-transfer-matrix) shows that this rational function has denominator dividing $(q^2+1)^{A-1}$ and a Laurent-polynomial numerator of span at most $(A-1)(A+3)$, which is $O(c)$. Suppose the factored form $P_L(q) = \prod_i \hat{V}_i(q)$ has $O(\mathrm{poly}(c))$ factors. Then one computes each factor in $O(1)$ steps from the local transfer matrix, making the total cost polynomial. If the factored form requires $\omega(\mathrm{poly}(c))$ factors, the Skein polynomial fails to compress. The information content of the computation exceeds the polynomial bandwidth budget.

What is missing is a lower bound showing that any extraction of $P_L(q)$ within $\mathfrak{B}(q)^{-1}\mathrm{poly}(c)$ Planck steps yields a factored form with $O(\mathrm{poly}(c))$ factors. The argument also takes as given that one transfer-matrix multiplication costs $O(1)$ Planck steps.
