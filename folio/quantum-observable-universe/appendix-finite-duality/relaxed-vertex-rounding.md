Let $K$ be a linearly ordered commutative ring in which the product of two positive elements is positive. For a pair of candidates $a, b$ with costs $c_a, c_b \in K$ and values $x_a, x_b \in K$, put
$$
  \sigma(a, b) = c_b - c_a, \qquad \chi(a, b) = c_a\, x_b - c_b\, x_a .
$$
When $x_a < 0 < x_b$, $\sigma(a,b)$ is the numerator of the slope of the cost along the edge from $(x_a, c_a)$ to $(x_b, c_b)$, and $\chi(a,b)$ is the numerator of the cost of the mixture of $a$ and $b$ with value $0$; both have the positive denominator $x_b - x_a$.

1. For all $c_a, x_a, c_b, x_b \in K$, $\chi(a, b) = c_a\,(x_b - x_a) - x_a\, \sigma(a, b)$.
2. *(Mixture.)* If $x_a < 0 < x_b$ and $d = x_b - x_a$, then $0 < x_b < d$, and the weights $x_b$ on $a$ and $d - x_b$ on $b$ satisfy
$$
  x_b\, x_a + (d - x_b)\, x_b = 0, \qquad x_b\, c_a + (d - x_b)\, c_b = \chi(a, b) .
$$
3. *(Slopes decide.)* Let $c_j, x_j \in K$ for a third candidate $j$. If $x_a < 0$, $x_b > 0$ and $x_j > 0$, then
$$
  \chi(a, b)\,(x_j - x_a) \le \chi(a, j)\,(x_b - x_a) \iff \sigma(a, b)\,(x_j - x_a) \le \sigma(a, j)\,(x_b - x_a) .
$$
4. *(Margin criterion.)* Let $X, \delta \in K$. If $x_a < 0 < x_b$, $0 < x_j \le X$, $c_a < c_b$, $c_b + \delta \le c_j$ and
$$
  (c_b - c_a)\,(X - x_b) \le \delta\,(x_b - x_a) ,
$$
then $\sigma(a, b)\,(x_j - x_a) \le \sigma(a, j)\,(x_b - x_a)$.
5. Under the hypotheses of part 4, $\chi(a, b)\,(x_j - x_a) \le \chi(a, j)\,(x_b - x_a)$.
6. *(The relaxed optimum lies on a candidate or an edge.)* Let $(c_i, x_i)$, $i \in I$, be finitely many candidates and let $w_i \ge 0$ be weights with $W = \sum_i w_i > 0$ and $\sum_i w_i x_i \ge 0$. Then there is a candidate $j$ with $x_j \ge 0$ and $c_j\,W \le \sum_i w_i c_i$, or there are candidates $a, b$ with $x_a < 0 < x_b$ and
$$
  \chi(a, b)\,W \le (x_b - x_a)\, \textstyle\sum_i w_i c_i .
$$

All statements are cleared of the positive denominators $x_b - x_a$ and $x_j - x_a$, so no division occurs. Over an ordered field one may divide, and it follows at once that the weights of part 2 divided by $d$ are a convex combination with value $0$ and cost $\chi(a,b)/d$, and that part 5 reads $\chi(a,b)/(x_b - x_a) \le \chi(a,j)/(x_j - x_a)$: under the margin condition the value-$0$ mixture on the edge $[a, b]$ costs no more than the one on the edge $[a, j]$. The intended application is to round the optimum of the linear relaxation of a one-constraint selection problem (choose the cheapest candidate with value $\ge 0$): if the relaxation has a feasible point, then by part 6 its optimum is attained at a candidate with value $\ge 0$, which is then the optimum of the selection problem too, or at the value-$0$ mixture on an edge $[a,b]$ with $x_a < 0 < x_b$. Such an edge has exactly one endpoint with value $\ge 0$, namely $b$.
