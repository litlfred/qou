Let $R$ be a linearly ordered commutative ring in which $2$ and $q > 0$ are units, and let $H_n(q)$ be the Hecke algebra with generators $g_1, \dots, g_{n-1}$ and $(g_i - q)(g_i + q^{-1}) = 0$. For a partition $\lambda \vdash n$ let $S^\lambda$ be the cell module of the [Murphy basis](#meqou-foundations:prop:murphy-basis), with its invariant symmetric form, for which $\langle g_i v, w\rangle = \langle v, g_i w\rangle$ \cite{mathas1999}. At generic $q$ the $S^\lambda$ are the simple modules, one for each Wedderburn block of $H_n(q)$.

*A **weighted crossing** at place $i$ is an element $a\,g_i + b\,g_i^{-1}$ with $a, b \ge 0$ and $a + b > 0$.*

*A block $\lambda$ is **:defterm[trace-dominant]{#trace-dominant-block}** if its weight $|s_\lambda(q, q^{-1})|$ in the [Markov trace](#meqou-geometry-and-mass:prop:two-row-schur-weyl-markov-decomposition) is at least that of every other block.*

*A **lower bound** of $x \in H_n(q)$ on $S^\lambda$ is a pair $(a, b)$ with $b > 0$ and*

$$
  a\,\langle v, v\rangle \;\le\; b\,\langle x v, v\rangle \qquad \text{for all } v \in S^\lambda .
$$

*The block $\lambda$ is **:defterm[PSD-dominant]{#psd-dominant-block}** for $x$ if every lower bound of $x$ on $S^\lambda$ is a lower bound of $x$ on every other $S^\mu$.*

*The **nuclear braid** of a sequence $c_1, \dots, c_A$ of protons and neutrons is the following product of $12A - 1$ weighted crossings in $H_{3A}(q)$, for a fixed weight $t \in [0, 1]$. Nucleon $k$ acts on the strands $3k-2$, $3k-1$, $3k$; write $g, g'$ for the two generators there and $m = \tfrac12(g + g^{-1})$, $m' = \tfrac12(g' + g'^{-1})$ for their means. It contributes*

$$
  (g\,g'^{-1})^3 \cdot g\,m\,m' \cdot g^2 \ \text{ for a proton,}
  \qquad
  (g\,g'^{-1})^3 \cdot m\,m\,g'^{-1} \cdot g^2 \ \text{ for a neutron,}
$$

*followed, if $k < A$, by one crossing of the strands $3k$ and $3k+1$: a generator between two protons, its inverse between two neutrons, and $t\,g_{3k} + (1-t)\,g_{3k}^{-1}$ between a proton and a neutron.*

The first six letters of a nucleon are the Borromean word of the [atom word](#def:atom-word). The next three are the crossings of its three quark pairs: a generator for $\mathfrak{u}\mathfrak{u}$, an inverse for $\mathfrak{d}\mathfrak{d}$, the mean for $\mathfrak{u}\mathfrak{d}$. The last two are a double twist.

A pair $(a, b)$ stands for the fraction $a/b$, so no division is needed. When $R$ is the field of real numbers, the largest lower bound on $S^\lambda$ is the smallest eigenvalue of the symmetric part of $x$ there, and the PSD-dominant blocks are those where this eigenvalue is smallest: they are the blocks that keep the symmetric part of $x$ furthest from the cone of positive semidefinite operators.
