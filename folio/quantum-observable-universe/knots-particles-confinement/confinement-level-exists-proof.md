**Proof.** The filtration is a finite, increasing chain of sums of Wedderburn blocks that ends at the whole algebra, so every element lies in some level, and a least level then exists.

For $q$ in the generic locus, $H_{n}(q)$ is semisimple, and the central primitive idempotents $e_\lambda$, $\lambda \vdash n$, sum to $1$. Hence
$$
  T_w = \sum_{\lambda \vdash n} T_w\, e_\lambda ,
$$
a finite sum in which the term $T_w e_\lambda$ lies in the block $H_n(q)e_\lambda$. By the [definition of the confinement level](#def:confinement-level), every energy $E(\lambda, q)$ with $\lambda \vdash n$ is either $0 = E_0(q)$ or one of the listed values $E_1(q), \ldots, E_m(q)$, so each block lies in $J^{\ell_\lambda}(q)$ for the index $\ell_\lambda$ of its energy. Since the $J^\ell(q)$ increase with $\ell$, $T_w$ lies in $J^{L}(q)$ with $L = \max_\lambda \ell_\lambda \leq m$. The set $\{\ell : T_w \in J^\ell(q)\}$ is therefore a nonempty set of natural numbers, and its least element $\ell(K, q)$ exists and is at most $m$, so it is finite. It is unique, because a set of natural numbers has only one least element. $\square$
