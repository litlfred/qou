*Let $K$ be a field, let $q \in K$ be non-zero and not a root of unity, and $N \ge 2$. For a braid word $w$ on $N$ strands let $e(w)$ be its writhe, the number of letters $\sigma_i$ minus the number of letters $\sigma_i^{-1}$.*

*(a) Let $\chi$ be a multiplicative map, $\chi(1) = 1$, from the Hecke algebra $H_N(q)$ to a commutative monoid. Then $\chi(\sigma_i)$ is the same unit $a$ for all $i$, and $\chi(w) = a^{e(w)}$ for every braid word $w$.*

*(b) Let $S_\lambda$ be the seminormal module of a shape $\lambda$ with $N$ boxes, $f_\lambda$ its dimension and $c(\lambda)$ its content sum. Then for every braid word $w$*
$$
  \det(w \mid S_\lambda)^{N(N-1)} \;=\; q^{\,2\,c(\lambda)\,f_\lambda\,e(w)} .
$$

*(c) If $\lambda$ has at most two rows and $T$ is half the difference of their lengths, the exponent of $q$ per letter and per dimension is*
$$
  \frac{2\,c(\lambda)}{N(N-1)} \;=\; \frac{2\,T(T+1)}{N(N-1)} + \frac{N-4}{2(N-1)} .
$$

In [the proposition on vertex words](#prop:vertex-words-carry-no-strand-sign) it is assumed that all crossings $\sigma_i$ have the same value. For a map that respects the braid relations this is not an extra assumption: the proof of (a) uses only these relations and that each $\sigma_i$ is a unit. So no such map to a commutative monoid can tell two positive crossings apart. For a word of photon vertices $e(w) = 0$, so its determinant on every block is $1$.

*Reading.* Let $q$ be real, positive and not $1$. Suppose that an energy is read from $\log\lvert\det\rvert$ per dimension of a block, in units of $\log q$. By (c) a word of writhe $e$ then has an isospin term with the coefficient $2e/(N(N-1))$ in front of $T(T+1)$. For [the full twist](#prop:full-twist-two-row-isospin) $e = N(N-1)$, and the coefficient is $2$ for every number of strands. For $A \ge 2$ nucleons with $N = 3A$ strands that are joined in a chain by $A - 1$ positive crossings, and with cores of writhe $0$, the coefficient is $\frac{2(A-1)}{3A(3A-1)}$. It lies between $\frac{1}{9A}$ and $\frac{2}{9A}$, so it falls like $1/A$, as the symmetry energy of a nucleus does. If the nucleons are joined by photon vertices, this term is zero. The proposition does not say which word a nucleus has, or that its energy is a determinant.
