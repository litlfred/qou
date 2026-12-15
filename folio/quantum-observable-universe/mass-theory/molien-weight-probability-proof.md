*Proof.* The weight is a product of four factors, and the two claims are about different ones.

*Positivity.* For $q > 1$ every $q$-integer $[m]_q$ with $m \geq 1$ is positive, because $q^m > q^{-m}$ and $q > q^{-1}$. Every box $x$ of $\lambda$ has hook length $h_x \geq 1$: the hook counts the box itself together with the boxes to its right and below it. So the hook product $\prod_x [h_x]_q$ is a product of positive numbers, and so is $[n]_q!$; hence $\dim_q V_\lambda$ is positive. The tableau count $f^\lambda$ is a positive integer, since every shape has at least one standard filling (fill the rows in order). Finally $q^{-\kappa_\lambda}$ is a power of a positive number. All four factors of $w_\lambda(q)$ are positive, so the weight is.

*Normalisation.* Multiplying the claimed sum by $[n]_q! \neq 0$ turns it into the fake-degree identity
$$
  \sum_{\lambda \vdash n} f^\lambda\, q^{-\kappa_\lambda}\, \dim_q V_\lambda \;=\; [n]_q! .
$$
Classically this is Steinberg's theorem that the graded coinvariant algebra of $S_n$ is the graded regular representation, in which $V_\lambda$ occurs $f^\lambda$ times with graded multiplicity the fake degree $q^{n(\lambda)}[n]_q!/\prod_x [h_x]_q$ \cite{steinberg1964}; after the substitution that balances the powers of $q$ this is the displayed identity. The proof here does not go through the coinvariant algebra: it uses the paper's own proof of the same identity for every $n$ (the factorisation $\dim_q V_\lambda = [n]_q!/\prod_x[h_x]_q$ reduces it to the normalised hook sum $\sum_\lambda f^\lambda q^{-\kappa_\lambda}/\prod_x[h_x]_q = 1$, which a Macdonald-type telescope closes). Dividing the identity by $[n]_q!$ gives $\sum_\lambda w_\lambda(q) = 1$.

*Strata.* A grading splits the finite set of partitions of $n$ into disjoint fibres $\{\lambda : \mathrm{depth}(\lambda) = k\}$, one for each value $k$ that occurs. Summing any function of $\lambda$ fibre by fibre and then over the fibres gives its sum over all partitions. Applied to $w_\lambda(q)$ this gives total stratum mass $1$ by the normalisation; applied to $w_\lambda(q)\log|P_\lambda|$ it gives $\sum_k \Phi_k = \sum_\lambda w_\lambda(q)\log|P_\lambda|$. $\square$
