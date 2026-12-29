**The two sums.** By induction on $n$, $3\sum_{N \le n}(N+1)(N+2) = (n+1)(n+2)(n+3)$ and $4\sum_{N \le n}N(N+1)(N+2) = n(n+1)(n+2)(n+3)$. The first says $3A = (x-1)x(x+1) = x^3 - x$. Dividing the second by the first gives $\langle N \rangle = \tfrac34n$, so $\langle N \rangle + \tfrac32 = \tfrac34(n+2)$.

**The bounds.** From $x^3 - y^3 = x$ one gets $x > y$, because $x > 0$, and
$$
  x - y = \frac{x}{x^2 + xy + y^2} .
$$
Put $\delta = x/y - 1 > 0$. Then
$$
  3y^2\delta = \frac{3xy}{x^2 + xy + y^2} \le 1,
$$
since $x^2 + y^2 \ge 2xy$. This is the upper bound, $\delta \le \epsilon$ with $\epsilon = 1/(3y^2)$. For the lower bound divide numerator and denominator by $y^2$:
$$
  \frac{1}{3y^2\delta} = \frac{3 + 3\delta + \delta^2}{3(1+\delta)} = 1 + \frac{\delta^2}{3(1+\delta)} \le 1 + \epsilon^2 \le (1 + \epsilon)^2 . \qquad \square
$$
