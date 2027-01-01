**Item 1.** The idea is to remove the generator with the largest index, which occurs only once. We use induction on $n$. For $n = 1$ there are no generators, and $\mathrm{tr}_M(1) = 1$.

Let $w$ be a product of $k$ distinct generators of $H_{n+1}(R, q)$. If $\sigma_n$ does not occur in $w$, then $w$ lies in $H_n(R, q)$. The trace does not change under this inclusion, and the induction hypothesis gives $z^k$.

If $\sigma_n$ occurs, write $w = a\,\sigma_n\,b$. Since the generators are distinct, $a$ and $b$ lie in $H_n(R, q)$. The trace property and the Markov property give
$$
  \mathrm{tr}_M(a\,\sigma_n\,b) = \mathrm{tr}_M(b a\,\sigma_n) = z\,\mathrm{tr}_M(b a) .
$$
The product $b a$ consists of the other $k - 1$ generators, which are distinct. By induction its trace is $z^{k-1}$.

**Item 2.** In the product $(1 - z x) \sum_k z^k x^k$ the coefficient of $x^k$ for $k \geq 1$ is $z^k - z \cdot z^{k-1} = 0$, and the constant term is $1$.

**Item 3.** Comparing the coefficients of $x$ gives $z = 1$. Conversely, if $z = 1$ then all coefficients $z^k$ are $1$. Since $z\,(q^2 + 1) = q^3$ and $q^2 + 1$ is a unit, $z = 1$ means $q^3 = q^2 + 1$.

**Item 4.** We have
$$
  1 - \mathrm{Li}_2^q(-x) = 1 + x - \frac{x^2}{2\,[2]_q} + \cdots .
$$
Suppose that this is $\sum_k z^k x^k$. The coefficient of $x$ gives $z = 1$, so $q^3 = q^2 + 1$. The coefficient of $x^2$ gives $-1/(2\,[2]_q) = z^2 = 1$. In particular $2\,[2]_q$ is a unit, since otherwise the left side would be $0$. So $2\,(q + q^{-1}) = -1$, that is
$$
  2q^2 + q + 2 = 0 .
$$
These two equations have no common solution. Indeed
$$
  q - 2 = 4\,(q^2 + 1 - q^3) + (2q - 3)(2q^2 + q + 2) ,
$$
so $q = 2$. Then the second equation says $12 = 0$. This is impossible, because $12$ is a unit in $R \neq 0$. $\square$
