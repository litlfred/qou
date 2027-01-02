*Let $R$ be a commutative ring and $q \in R$ a unit, and let $H_n(R, q)$ be the Hecke algebra with generators $\sigma_1, \dots, \sigma_{n-1}$, $\sigma_i^2 = (q - q^{-1})\sigma_i + 1$. For a partition $\mu = (\mu_1, \mu_2, \dots)$ of $n$ cut the $n$ strands into consecutive blocks of $\mu_1, \mu_2, \dots$ strands, and let $w_\mu$ be the product over the blocks of the descending runs $\sigma_{b-1} \cdots \sigma_{a}$, one for each block $\{a, \dots, b\}$. Write $[m]_q = q^{m-1} + q^{m-3} + \cdots + q^{1-m}$.*

1. *A trace function on $H_n(R, q)$, that is an $R$-linear $t \colon H_n(R, q) \to R$ with $t(xy) = t(yx)$, can take any prescribed values on the elements $w_\mu$, $\mu \vdash n$, and is determined by them.*
2. *The centre of $H_n(R, q)$ is a free $R$-module of rank the number of partitions of $n$.*
3. *If $[1]_q, [2]_q, \dots, [n]_q$ are units of $R$, then $H_n(R, q)$ is separable over $R$: there are finitely many $a_i, b_i$ with $\sum_i a_i b_i = 1$ and $\sum_i x a_i \otimes b_i = \sum_i a_i \otimes b_i x$ for all $x$.*
4. *Under the hypothesis of (3) the algebra splits. There is an isomorphism of $R$-algebras*

$$
  H_n(R, q) \;\cong\; \prod_{\lambda \vdash n} \mathrm{End}_R\bigl(R^{\mathrm{SYT}(\lambda)}\bigr),
$$

*where $\mathrm{SYT}(\lambda)$ is the set of standard tableaux of shape $\lambda$. It can be chosen so that the elements $\tilde L_1 = 0$, $\tilde L_{k+1} = \sigma_k + \sigma_k \tilde L_k \sigma_k$ act on the basis vector of a tableau $T$ by $\tilde L_k v_T = q^{c} [c]_q\, v_T$, with $c$ the content (column minus row) of the cell of $T$ that holds $k$.*

*In (1) and (2) nothing is assumed about $q$ beyond being a unit. In (3) and (4), $q$ may be a root of unity, as long as no $[m]_q$ with $m \le n$ fails to be a unit, and $q = 1$ is allowed: there $H_n(R, 1)$ is the group algebra $R[S_n]$, the hypothesis says that $n!$ is a unit, (3) is Maschke's theorem, and (4) is Young's seminormal form.*
