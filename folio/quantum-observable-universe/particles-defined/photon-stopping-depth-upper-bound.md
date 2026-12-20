*Let $n \ge 1$, let $R$ be a commutative ring and $q \in R$ a unit. In the Iwahori–Hecke algebra $H_n(q)$ over $R$, let $F_1$ be the $R$-span of $1$, the generators $\sigma_i$ and the vertices $\sigma_i\sigma_{i+1}^{-1}$, the terms of the sliding [photons](#def:photon). Then*

$$
  F_1^{\lfloor n^2/4 \rfloor} \;=\; H_n(q),
$$

*so the photon stopping depth of [the bounds proposition](#prop:photon-filtration-depth-bounds) satisfies $L(n) \le \lfloor n^2/4 \rfloor$.*

**Proof.** The proof has one idea. A vertex is almost an increasing pair of crossings, and the correction is a single crossing, which is itself a photon term. In the skein normalisation $\sigma^2 = (q-q^{-1})\sigma + 1$ the inverse is $\sigma_{i+1}^{-1} = \sigma_{i+1} - (q-q^{-1})$, so

$$
  \sigma_i\sigma_{i+1} \;=\; \sigma_i\sigma_{i+1}^{-1} + (q-q^{-1})\,\sigma_i \;\in\; F_1 .
$$

Rescaling the generators by units changes no span, so the same holds in every normalisation.

So two adjacent crossings taken in increasing order cost one photon, not two. An increasing run $\sigma_k\sigma_{k+1}\cdots\sigma_{k+r-1}$ splits into $\lfloor r/2\rfloor$ such pairs and at most one single $\sigma$, so it lies in $F_1^{\lceil r/2\rceil}$. This is an exact identity, not an identity up to shorter terms.

It remains to write every element of $H_n(q)$ with increasing runs. Jones's normal form \cite{jones1987} does this, read in the reversed index. Relabel the generators as $s_i = \sigma_{n-2-i}$. The $s_i$ satisfy the same quadratic, braid and far-commutation relations, so the normal form for the $s_i$ holds: $H_n(q)$ is spanned by products $D_0 D_1 \cdots D_{n-2}$, where $D_\ell = s_\ell s_{\ell-1}\cdots s_j$ is a descending run at level $\ell$ of length at most $\ell+1$ (possibly empty). In the original generators each $D_\ell$ is an increasing run of the same length. So each spanning word lies in $F_1^{c}$ with

$$
  c \;=\; \sum_{\ell=0}^{n-2} \Bigl\lceil \tfrac{\ell+1}{2} \Bigr\rceil \;=\; \sum_{r=1}^{n-1}\Bigl\lceil \tfrac{r}{2}\Bigr\rceil \;=\; \Bigl\lfloor \tfrac{n^2}{4} \Bigr\rfloor ,
$$

where the last equality is the staircase count: the terms pair up as $1, 1, 2, 2, 3, 3, \dots$. Because $1 \in F_1$, the powers increase, $F_1^{a} \subseteq F_1^{b}$ for $a \le b$, so shorter runs fit in the same power. $F_1^{\lfloor n^2/4\rfloor}$ is a submodule that contains a spanning set, so it is all of $H_n(q)$. $\square$

The argument uses no field, no basis theorem and no condition on $q$ beyond invertibility. Spanning by the normal-form words is all it needs. The lower bound of [the bounds proposition](#prop:photon-filtration-depth-bounds) is $\lceil n(n-1)/4\rceil$, so [the stopping-depth conjecture](#conj:photon-stopping-depth) is now the statement that no smaller power fills $H_n(q)$.
