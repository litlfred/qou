The solutions come from the symbol $x \wedge (1 - x)$ of the Bloch group \cite{bloch2000, suslin1991}, paired with valuations.

**Solutions on $\mathbb{Q}$.** Let $v$ and $w$ be the valuations of $\mathbb{Q}$ at two primes. Both turn products of non-zero numbers into sums and vanish at $-1$. Put
$$
g_{v,w}(x) = v(x)\,w(1-x) - w(x)\,v(1-x) \qquad (x \ne 0, 1), \qquad g_{v,w}(0) = g_{v,w}(1) = 0 .
$$
This is a solution. If $x$ or $y$ is $0$ or $1$, the relation is immediate. Otherwise write $a = \tfrac{x(1-y)}{1-xy}$ and $b = \tfrac{y(1-x)}{1-xy}$. The point of these arguments is that their complements factor through the same five numbers:
$$
1 - a = \frac{1-x}{1-xy}, \qquad 1 - b = \frac{1-y}{1-xy} .
$$
So every value $v(\cdot)$ and $w(\cdot)$ in the relation is a sum of values at $x$, $y$, $1-x$, $1-y$ and $1-xy$. In $g_{v,w}(a) + g_{v,w}(b)$ the terms that pair $1-x$ with $1-y$ cancel, and so do the terms that pair either of them with $1-xy$, because the pairing changes sign when its arguments are exchanged. What is left is $g_{v,w}(x) + g_{v,w}(y)$ minus the pairing of $xy$ with $1-xy$, which is $g_{v,w}(xy)$.

**Two solutions that are not proportional.** Take the primes $2, 3$ for $g_1$ and $2, 5$ for $g_2$. Since $4 = 2^2$, $1 - 4 = -3$ and $1 - (-4) = 5$,
$$
g_1(4) = 2, \quad g_1(-4) = 0, \qquad g_2(4) = 0, \quad g_2(-4) = 2 .
$$

**Passage to $H$.** Put $f_i(x) = g_i(\varepsilon(x)) \cdot 1 \in H$. A ring homomorphism carries $x$, $y$, products, complements and the inverse of $1 - xy$ to the same expressions in $\mathbb{Q}$, so $f_1$ and $f_2$ are solutions on $H$, with the values above at $4$ and $-4$.

Suppose $f_1 = c_1 f_0$ and $f_2 = c_2 f_0$ with $c_1, c_2 \in R$. Apply $\varepsilon$ to the values at $4$ and $-4$, and write $\gamma_i = \varepsilon(c_i \cdot 1)$. In $\mathbb{Q}$ this gives
$$
2 = \gamma_1\, \varepsilon(f_0(4)), \qquad 0 = \gamma_2\, \varepsilon(f_0(4)), \qquad 2 = \gamma_2\, \varepsilon(f_0(-4)) .
$$
The first equation says $\varepsilon(f_0(4)) \ne 0$, so the second gives $\gamma_2 = 0$, against the third. The argument takes place in $\mathbb{Q}$, so nothing is asked of $R$, and $H$ may have torsion. $\square$
