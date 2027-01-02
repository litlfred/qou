*Finiteness.* With $a = -c$ and $b = m+e-c$ the $c$-th term of $J(m,e)$ is $I(a+m,b)\,I(b-m,a)$. As $e$ and $c$ vary, $(a,b)$ runs over $\mathbb{Z}^2$ once. The [degree bound](#prop:tetrahedron-index-degree) and a check of the nine pairs of cones give
$$
  a^2 + b^2 \le 4\bigl(d(a+m,b) + d(b-m,a) + mb - ma\bigr) + 20(2m^2 + 1),
$$
and $m(b - a) = m(m+e)$. So in $\sum_e t^{me}J(m,e)$ only finitely many pairs contribute to each power of $t$. The two sums in (c) are the cases $m = 0$ and $m = 1$.

*(a)* Suppose the product is not zero. By the [degree bound](#prop:tetrahedron-index-degree) $a \ge d(-c,e-c)$ and $-a \ge d(e-c,-c)$. Both values of $d$ are non-negative, so $a = 0$ and $d(-c,e-c) = d(e-c,-c) = 0$. The term $\max(0,m,-e)$ of $d(m,e)$ must vanish, so $d(m,e) = 0$ requires $m \le 0 \le e$, and then $d(m,e) = -me = 0$. The first condition gives $-c \le 0 \le e - c$. The second gives $e - c \le 0 \le -c$. So $c = 0$ and $e = 0$. The product is $([t^0]I(0,0))^2 = 1$ by part (b) of that statement.

*(b)* Suppose the product is not zero. Then
$$
  d(1-c,\,1+e-c) + d(e-c,\,-c) \le -1 - e .
$$
Put $u = e - c$, so that $e = u + c$. The function $d$ is one quadratic on each of three cones. Going through the nine pairs of cones, the inequality has the single integer solution $u = -2$, $c = 0$. So $e = -2$, and the two degrees are $d(1,-1) = 1$ and $d(-2,0) = 0$. Their sum is $1 = -1 - e$, so both coefficients sit at the lowest degree and $a = 1$.

It remains to compute $[t^1]I(1,-1)\cdot[t^0]I(-2,0)$. The second factor is $1$. By the [symmetry](#prop:tetrahedron-index-triality) $I(1,-1) = (-t)\,I(-1,0)$, and $[t^0]I(-1,0) = 1$. So the first factor is $-1$.

*(c)* In $\sum_e J(0,e)$ the coefficient of $t^0$ is the sum of the products in (a). In $t\sum_e t^eJ(1,e)$ it is the sum of the products in (b).

*(d)* The first row of $\mathcal{L}N$ is $(-N_{11}, -N_{12})$. Multiply by the two columns of $\mathcal{R}$. $\square$
