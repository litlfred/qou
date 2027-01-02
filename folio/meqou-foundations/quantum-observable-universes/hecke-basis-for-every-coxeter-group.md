Let $(W, S)$ be a Coxeter group, finite or infinite, with $m(s, t)$ the order of $st$. Let $\ell(w)$ be the least number of generators in a word for $w$; a word of that length is *reduced*. Let $R$ be a commutative ring. For each $s \in S$ let $a_s, b_s \in R$, with $a_s = a_t$ and $b_s = b_t$ when $s$ and $t$ are conjugate in $W$. Let $H$ be the $R$-algebra with generators $T_s$, $s \in S$, and relations
$$
  T_s^2 = a_s T_s + b_s , \qquad
  \underbrace{T_s T_t T_s \cdots}_{m(s,t)} = \underbrace{T_t T_s T_t \cdots}_{m(s,t)} \quad (s \ne t,\ m(s, t) < \infty) .
$$

1. *The product $T_w = T_{s_1} \cdots T_{s_k}$ is the same for every reduced word $s_1 \cdots s_k$ of $w$.*
2. *For $w \in W$ and $s \in S$,*
$$
  T_w\,T_s =
  \begin{cases}
    T_{ws} & \text{if } \ell(ws) > \ell(w), \\
    a_s\,T_w + b_s\,T_{ws} & \text{if } \ell(ws) < \ell(w).
  \end{cases}
$$
3. *The elements $T_w$, $w \in W$, are a basis of the $R$-module $H$.*

Nothing else is assumed about the parameters. They need not be units. For $a_s = q - 1$ and $b_s = q$ the quadratic relation is $(T_s - q)(T_s + 1) = 0$.

For the symmetric group this is the [standard basis](#prop:hecke-standard-basis). The general case covers the other finite reflection groups, and the affine groups, where $H$ has infinite rank if $R \ne 0$. For the group of type $B$ it allows two independent parameters, one for the last generator and one for the others. This is the algebra of braids around a pole.

The theorem is classical. For finite Weyl groups the algebra is Iwahori's \cite{iwahori1964}, and the general theorem is in \cite[\S 7.1--7.3]{humphreys1990} and \cite{geckpfeiffer2000}.

*Example.* Let $W$ be the infinite dihedral group, with $S = \{s, t\}$ and no relation between $s$ and $t$. Then $H$ is the algebra with two generators and only the two quadratic relations. Its basis consists of $1$ and the alternating words $T_sT_tT_s\cdots$ and $T_tT_sT_t\cdots$ of every length.
