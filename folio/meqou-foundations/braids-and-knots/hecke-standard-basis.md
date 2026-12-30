For a permutation $w \in S_n$ let $\ell(w)$ be its number of inversions, the pairs $j < k$ with $w(j) > w(k)$, and let $s_i$ exchange $i$ and $i+1$. A word $s_{i_1} \cdots s_{i_k}$ for $w$ is *reduced* if $k = \ell(w)$. Every permutation has a reduced word.

*Let $R \neq 0$ be a commutative ring, $a, b \in R$ and $n \geq 1$. Let $H$ be the $R$-algebra with generators $\sigma_1, \dots, \sigma_{n-1}$ and relations*

$$
  \sigma_i^2 = a\,\sigma_i + b , \qquad
  \sigma_i\sigma_{i+1}\sigma_i = \sigma_{i+1}\sigma_i\sigma_{i+1} , \qquad
  \sigma_i\sigma_j = \sigma_j\sigma_i \quad (|i - j| \geq 2) .
$$

1. *For $w \in S_n$ the product $T_w = \sigma_{i_1} \cdots \sigma_{i_k}$ is the same for every reduced word $s_{i_1} \cdots s_{i_k}$ of $w$.*
2. *$\{T_w : w \in S_n\}$ is a basis of the $R$-module $H$. So $H$ is free of rank $n!$.*
3. *For every $w \in S_n$ and $1 \leq i < n$,*

$$
  T_w\,\sigma_i =
  \begin{cases}
    T_{w s_i} & \text{if } w(i) < w(i+1), \\
    a\,T_w + b\,T_{w s_i} & \text{if } w(i) > w(i+1).
  \end{cases}
$$

Reversing words is an anti-automorphism of $H$ that fixes each generator and sends $T_w$ to $T_{w^{-1}}$. So item 3 has a mirror image: $\sigma_i T_w$ is $T_{s_i w}$ if $w^{-1}(i) < w^{-1}(i+1)$, and $a\,T_w + b\,T_{s_i w}$ otherwise.

The Hecke algebra $H_n(q)$ in its three usual normalisations is the case $(a, b) = (q - q^{-1}, 1)$, $(q - 1, q)$ or $(q^2 - 1, q^2)$, and $(a, b) = (0, 1)$ is the group algebra of $S_n$. For $n = 3$ the basis is $1, \sigma_1, \sigma_2, \sigma_1\sigma_2, \sigma_2\sigma_1, \sigma_1\sigma_2\sigma_1$. The basis theorem is in the books of James Humphreys \cite{humphreys1990} and of Meinolf Geck and Götz Pfeiffer \cite{geckpfeiffer2000}, and item 1 follows there from Matsumoto's theorem on reduced words.
