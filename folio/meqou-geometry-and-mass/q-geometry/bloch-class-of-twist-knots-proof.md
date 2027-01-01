*The quotients.* By definition $(q)_{m+1} = (q)_m(1 - q^{m+1})$. So
$$
  \frac{S(n+1, k)}{S(n, k)} = \frac{q\,(1 - qX)^3}{(1 - q^2XY)(1 - qX/Y)}, \qquad
  \frac{S(n, k+1)}{S(n, k)} = -q^{2p(k+1) + k}\,\frac{1 - q^{2k+3}}{1 - q^{2k+1}}\cdot\frac{1 - X/Y}{1 - q^2XY} .
$$
In the second formula $q^{2p(k+1) + k} = q^{2p}\,Y^{2p+1}$, and $q^{2k+1} = qY^2$. If $q \to 1$ with $X$ and $Y$ fixed, and $XY \ne 1$, $X \ne Y$, $Y^2 \ne 1$, the quotients become
$$
  \frac{(1 - X)^3}{(1 - XY)(1 - X/Y)} \qquad\text{and}\qquad -Y^{2p+1}\,\frac{1 - X/Y}{1 - XY} .
$$

*(a)* First $X \ne 1$: for $X = 1$ the first equation gives $(1 - Y)(1 - Y^{-1}) = 0$, so $Y = 1$ and $XY = 1$, which is excluded. So all symbols in $\beta$ are defined. Write the group $F^\times$ additively, with $x, y, c, a, b, e$ for $X$, $Y$, $1 - X$, $1 - XY$, $1 - X/Y$ and $-1$. The two equations say
$$
  3c = a + b, \qquad a - b = e + (2p + 1)\,y .
$$
Hence
$$
  \delta(\beta) = 3\,x\wedge c - (x + y)\wedge a - (x - y)\wedge b = x\wedge(3c - a - b) - y\wedge(a - b) = -\,y\wedge e - (2p + 1)\,y\wedge y = e\wedge y .
$$

*(b)* We have $2e = 0$, since $(-1)^2 = 1$. So $2\,\delta(\beta) = 0$. If $Y = W^2$, then $e\wedge y = e\wedge2w = 2e\wedge w = 0$.

*(c)* Let $t^3 - t^2 + 2t - 1 = 0$. Then $t \ne 0$. If $t = -1$ the cubic is $-5$, so $1 + t \ne 0$ because $5 \ne 0$. If $XY = t^2 + t = 1$, the cubic becomes $5t - 3 = 0$. Then $25(t^2 + t - 1) = 9 + 15 - 25 = -1$, a contradiction. And $X - Y = 1$. Now $1 - X/Y = -t^{-1}$ and $1 - XY = 1 - t - t^2$. The first equation is $-t^3 = -t^{-1}(1 - t - t^2)$, that is $t^4 + t^2 + t - 1 = 0$, and
$$
  t^4 + t^2 + t - 1 = (t + 1)(t^3 - t^2 + 2t - 1) .
$$
The second equation is $t^4 = 1 - t - t^2$, which is the same. Finally
$$
  (1 - t + t^2)^2 - t = (t - 1)(t^3 - t^2 + 2t - 1) = 0,
$$
so $Y = t$ is a square, and (b) applies. $\square$
