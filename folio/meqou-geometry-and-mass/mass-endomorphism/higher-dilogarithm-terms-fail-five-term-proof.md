The idea is to let $x$ approach $1$. Then only the first of the five arguments approaches $1$, so the other four values stay finite, and the relation does not allow a pole in the first.

*The five arguments.* Let $e = 1 - x$, and let $S \subset K$ be the ring of rational functions that have no pole at $e = 0$. For the five arguments $z$ in (1) the elements $1 - z$ are
$$
  e, \qquad 1 - y, \qquad \frac{x - y}{x}, \qquad \frac{x - y}{x\,(1 - y)}, \qquad \frac{x - y}{1 - y} .
$$
At $e = 0$ we have $x = 1$ and $x - y = 1 - y \ne 0$. So the last four are units of $S$, and the first has a simple zero.

*(a)* Suppose that (1) holds and $P$ has degree $d \ge 1$ with leading coefficient $c \ne 0$. At the last four arguments $1/(1 - z)$ is in $S$, so these four values of $f$ are in $S$. By (1) the first value $P(1/e)$ is in $S$ too. Therefore $e^d\,P(1/e)$ is zero at $e = 0$. But
$$
  e^d\,P(1/e) = c + e\,(\text{a polynomial in } e) ,
$$
and this has the value $c$ at $e = 0$. So $c = 0$, which is a contradiction. Hence $P$ is a constant $c$, and (1) says $c - c + c - c + c = c = 0$.

*(b)* The orders of $1 - z$ at the five arguments are $1, 0, 0, 0, 0$. So (1) says $a = 0$. $\square$
