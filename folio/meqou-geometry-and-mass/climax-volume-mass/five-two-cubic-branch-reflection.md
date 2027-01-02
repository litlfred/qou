*Let $\log$ be the principal branch of the logarithm, and let*
$$
\mathrm{Li}(y) = -\int_0^1 \frac{\log(1 - yz)}{z}\,dz
$$
*be the dilogarithm continued to $\mathbb{C} \setminus [1, \infty)$. There are a complex number $a$ with $\mathrm{Im}\,a > 0$ and a real number $t$ with $0 < t < 1$ such that:*

1. *the roots of $y^3 - 2y^2 + 3y - 1$ in $\mathbb{C}$ are exactly $a$, $\bar a$, and $t$, and these are also exactly the solutions of $y^2 = (1-y)^3$;*
2. *the branch integers of the three roots are $+1$, $-1$, and $0$:*
   $$
   2\log a - 3\log(1-a) = 2\pi i, \qquad
   2\log \bar a - 3\log(1-\bar a) = -2\pi i, \qquad
   2\log t - 3\log(1-t) = 0 ;
   $$
3. *summed over the roots $y \in \{a, \bar a, t\}$,*
   $$
   \sum_y \mathrm{Li}(y) + \sum_y \mathrm{Li}(1-y)
   = \frac{\pi^2}{2} - \frac23\sum_y (\log y)^2
   + \frac{2\pi i}{3}\bigl(\log a - \log \bar a\bigr).
   $$

**Scope.** The branch integers are the whole effect of the logarithms being multivalued. With all three equal to zero the last term would be absent; it equals $-\tfrac{4\pi}{3}\arg a$, because $\log a - \log\bar a = 2i\arg a$. The identity is one equation in the two unknowns $\sum \mathrm{Li}(y)$ and $\sum \mathrm{Li}(1-y)$, so by itself it does not give the sum rule for the $5_2$ saddle values; that rule needs a second relation, which comes from the five-term identity at complex arguments. The continuation of $\mathrm{Li}$ is needed because $|a|^2 = 1/t > 1$, so that $a$ lies outside the disc where the power series converges. The equation $y^2 = (1-y)^3$ is the critical-point equation of the $5_2$ state integral at $x = 1$ \cite{garoufalidis-gu-marino2023peacock}.
