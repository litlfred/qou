Put $\rho_\beta = \rho(\beta)$, and write words $a = (a_1, \dots, a_n)$ for the basis vectors $e_{a_1} \otimes \cdots \otimes e_{a_n}$ of $V^{\otimes n}$.

**Item 1.** Cut the closed diagram along the horizontal levels between consecutive crossings. A labelling gives a word at every level, $s_0, s_1, \dots, s_\ell$ for a braid word with $\ell$ letters. Only two strands pass through the $k$-th crossing; the others run straight from one level to the next, so a labelling has $s_{k-1}$ and $s_k$ equal away from these two places. The $k$-th crossing then weighs exactly the coefficient of $s_{k-1}$ in $\rho(\sigma_{i_k}^{\pm 1}) s_k$: the operator $\check R^{\pm 1}$ at two places has this coefficient when the words agree elsewhere, and coefficient zero when they do not. For the inverse one uses $\check R^{-1} = \check R - (q - q^{-1})$, which is the quadratic relation.

Summing the products of these coefficients over $s_1, \dots, s_{\ell - 1}$ is multiplication of matrices. It gives the coefficient of $s_0$ in $\rho_\beta\, s_\ell$. The closing arcs join the last level to the first, so $s_\ell = s_0$, and they weigh $\prod_p q^{2 s_0(p) - 1 - d}$, the eigenvalue of $K^{\otimes n}$ on the word $s_0$. The sum over $s_0$ is therefore the sum of the diagonal coefficients of $K^{\otimes n}\rho_\beta$, which is its trace.

**Item 2.** The operator $\check R$ keeps the letters of a word, up to their order, so it commutes with $K \otimes K$. Hence $K^{\otimes n}$ commutes with $\rho(x)$ for every $x$, and
$$
  \operatorname{Tr}(K^{\otimes n}\rho(x)\rho(y)) = \operatorname{Tr}(\rho(y)K^{\otimes n}\rho(x)) = \operatorname{Tr}(K^{\otimes n}\rho(y)\rho(x)).
$$
On $n + 1$ strands an element $x$ of $H_n(R, q)$ acts as $\rho(x) \otimes 1$, and the trace of $K$ over the last factor is $[d]$. For $x\sigma_n$, sum over the last letter first. Given the letter $u$ at place $n$, a last letter $b$ contributes the diagonal coefficient of $\check R$ at $e_u \otimes e_b$, which is $q$ for $b = u$, $q - q^{-1}$ for $b > u$ and $0$ for $b < u$. With the weights of $K$ the sum is
$$
  q \cdot q^{2u - 1 - d} + (q - q^{-1}) \sum_{b = u + 1}^{d} q^{2b - 1 - d}
  = q^{2u - d} + \bigl(q^{d} - q^{2u - d}\bigr) = q^{d},
$$
because the second sum telescopes. It does not depend on $u$, so it comes out as a factor, and what remains is the quantum trace of $x$ on $n$ strands. For the inverse, $\sigma_n^{-1} = \sigma_n - (q - q^{-1})$ gives the factor $q^{d} - (q - q^{-1})[d]$. This is $q^{-d}$, since $(q - q^{-1})[d] = q^d - q^{-d}$, again by telescoping.

**Item 3.** If $z\,[d] = q^d$, then $[d]$ divides a unit, so it is a unit. Conversely let $[d]$ be a unit and put $z = q^d [d]^{-1}$. Then $\operatorname{qtr}_n(x)/[d]^n$ is $1$ at $x = 1$, because $\rho(1) = 1$ and $\operatorname{Tr}(K^{\otimes n}) = [d]^n$. By item 2 it is cyclic, it does not change when a strand is added, and it takes $x\sigma_n$ to $z$ times the value of $x$. So it is a Markov trace with parameter $z$. Over any commutative ring there is at most one Markov trace with a given parameter: every element of $H_{n+1}(R, q)$ is a sum of elements $x$ and $x\sigma_n y$ with $x, y \in H_n(R, q)$, and on these the axioms give the value from the values on $H_n(R, q)$. Hence every Markov trace with parameter $z$ is $\operatorname{qtr}_n/[d]^n$. $\square$
