*Part 1: the limit and the standard part.* The value of a sequence $a_N$ at the index $H = [g]$ is the class of $a_{g(n)}$, and it has standard part $V$ exactly when $a_{g(n)} \to V$ along the ultrafilter. If $a_N \to V$, this holds for every $g$ that tends to infinity along the ultrafilter. Conversely, suppose that $a_N$ does not tend to $V$. Then some neighbourhood of $V$ is missed by $a_N$ for infinitely many $N$. Let $g$ enumerate these $N$ in increasing order. It tends to infinity, so $H = [g]$ is an infinite index, and every value $a_{g(n)}$ lies outside the neighbourhood. The value at $H$ therefore does not have standard part $V$. Apply this to $a_N = \frac{2\pi}{N}\log J_N$.

*Part 2: one index.* The ultrafilter contains the even numbers or the odd numbers. Let $a_N$ be $0$ on the class it contains and $1$ on the other. At $\omega$ the value of $a$ is $0$, but $a$ takes both values infinitely often and does not converge. Put $J_N = e^{N a_N/2\pi} \ge 1$, so that $\frac{2\pi}{N}\log J_N = a_N$.

*Part 3: growth.* For large $N$ we have $\frac{2\pi}{N}\log J_N > V/2$, that is $J_N > e^{VN/4\pi}$. Since $V > 0$, this exponential eventually exceeds $C N^d$.

*Part 4: the figure-eight knot.* The [volume conjecture holds for $4_1$](#meqou-geometry-and-mass:thm:figure-eight-borromean-volume-conjecture), so part 1 gives the identity at every infinite index. The same theorem bounds the logarithm from below for $N \ge 36$:
$$
  \log J_N \ge \frac{N V}{2\pi} + \frac32\log N - 3 .
$$
Multiplying by $2\pi$ gives
$$
  N\Bigl(\frac{2\pi}{N}\log J_N - V\Bigr) \ge 2\pi\Bigl(\frac32\log N - 3\Bigr) ,
$$
which tends to infinity, so its value at every infinite index is infinite. The expansion comes from the sum $J_N = \sum_{k<N}\prod_{j\le k}|1-\zeta_N^j|^2$. Its terms are largest near $k = 5N/6$, and comparing the sum with a Gaussian there gives
$$
  J_N = 3^{-1/4} N^{3/2} e^{NV/2\pi}\Bigl(1 + \frac{11\sqrt3\,\pi}{108\,N} + E_N\Bigr),
$$
where $N E_N \to 0$. Taking logarithms and multiplying by $2\pi/N$ gives the three named terms, and $r_N$ is $\frac{2\pi}{N}\cdot\frac{11\sqrt3\,\pi}{108\,N}$ up to a term of smaller order than $1/N^2$.

*Part 5: the Borromean rings.* The same theorem gives the limit $8\,\mathrm{Cl}_2(\pi/2)$, and part 1 gives the identity at every infinite index.
