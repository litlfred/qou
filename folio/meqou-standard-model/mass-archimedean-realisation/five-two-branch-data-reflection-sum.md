> *General Volume 1 foundation:* The branch integers and Rogers reflection sum of the $5_2$ cubic are proved in Volume 1 ([$5_2$ cubic branch data and reflection sum](#meqou-geometry-and-mass:prop:five-two-cubic-branch-reflection)).

*Let $\log$ be the principal branch of the logarithm, and let
$$
\mathrm{Li}(y) = -\int_0^1 \frac{\log(1 - yz)}{z}\,dz
$$
be the dilogarithm continued to $\mathbb{C} \setminus [1, \infty)$. There are a complex number $a$ with
$\mathrm{Im}\,a > 0$ and a real number $t$ with $0 < t < 1$ such that:*

1. *the roots of $y^3 - 2y^2 + 3y - 1$ in $\mathbb{C}$ are exactly $a$, $\bar a$ and $t$, and these are also
   exactly the solutions of $y^2 = (1-y)^3$;*
2. *the branch integers of the three roots are $+1$, $-1$ and $0$:*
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

*Proof.* Item 1. The cubic is negative at $0$ and positive at $1$, so it has a real root $t$ in $(0,1)$. The
other two roots have sum $2 - t$ and product $1/t$, and
$(2-t)^2 - 4/t < 4 - 4 = 0$ because $0 < t < 1$. So they are not real, and they form a conjugate pair
$a, \bar a$ with $\mathrm{Im}\,a > 0$. Expanding $(1-y)^3 - y^2$ gives $-(y^3 - 2y^2 + 3y - 1)$, so the two
equations have the same solutions.

Item 2. No root is $0$ or $1$, so exponentiating gives $y^2/(1-y)^3 = 1$ and
$2\log y - 3\log(1-y) = 2\pi i\,k$ for an integer $k$. Taking imaginary parts,
$$
2\pi k = 2\arg y - 3\arg(1-y) .
$$
For $y = t$ both arguments vanish, so $k = 0$. The real part of $a$ is $(2-t)/2 < 1$, so $1 - a$ lies in the right
half plane and below the real axis. Hence $0 < \arg a < \pi$ and $-\pi/2 \le \arg(1-a) < 0$, which puts
$2\pi k$ strictly between $0$ and $7\pi/2$. The only multiple of $2\pi$ in that range is $2\pi$ itself, so $k = 1$.
Conjugation changes the sign of both arguments, so $k = -1$ at $\bar a$.

Item 3. The dilogarithm satisfies
$$
\mathrm{Li}(y) + \mathrm{Li}(1-y) = \frac{\pi^2}{6} - \log y\,\log(1-y)
$$
on the interval $(0,1)$. Both sides are analytic on the connected set $\mathbb{C} \setminus ((-\infty,0] \cup [1,\infty))$,
so the identity holds there, and all three roots lie in that set. By item 2,
$\log(1-y) = \tfrac13\bigl(2\log y - 2\pi i\,k\bigr)$, and therefore
$$
\mathrm{Li}(y) + \mathrm{Li}(1-y)
= \frac{\pi^2}{6} - \frac23(\log y)^2 + \frac{2\pi i}{3}\,k \log y .
$$
Adding the three equations, with $k = 1, -1, 0$, gives the claim. $\square$

The branch integers are the whole effect of the logarithms being multivalued. With all three equal to zero the last
term would be absent; it equals $-\tfrac{4\pi}{3}\arg a$, because $\log a - \log\bar a = 2i\arg a$.
The identity is one equation in the two unknowns $\sum \mathrm{Li}(y)$ and $\sum \mathrm{Li}(1-y)$, so by itself it does
not give the sum rule for the $5_2$ saddle values. That rule needs a second relation, which comes from the five-term
identity at complex arguments. The continuation of $\mathrm{Li}$ is needed because $|a|^2 = 1/t > 1$, so that $a$ lies
outside the disc where the power series converges. The equation $y^2 = (1-y)^3$ is the critical-point equation of the
$5_2$ state integral at $x = 1$ \cite{garoufalidis-gu-marino2023peacock}.
