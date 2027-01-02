Put $u(k) = F(k+m)$ and $v(k) = F(k+n)$. Replace $k$ by $k + m$ and by $k + n$ in the equation:
$$
  t\,\bigl(u(k+1) + u(k-1)\bigr) - (1 + t^2)u(k) = -Q^{k+m}u(k), \qquad t\,\bigl(v(k+1) + v(k-1)\bigr) - (1 + t^2)v(k) = -Q^{k+n}v(k) .
$$
Multiply the first equation by $v(k)$ and the second by $u(k)$, and subtract. The terms with $1 + t^2$ cancel:
$$
  t\,\bigl(u(k+1)v(k) + u(k-1)v(k) - u(k)v(k+1) - u(k)v(k-1)\bigr) = (Q^n - Q^m)\,Q^k\,u(k)v(k) .
$$
Since $D(k) = u(k+1)v(k) - u(k)v(k+1)$, the left side is $t\,(D(k) - D(k-1))$. Sum over $k = a, \dots, a+N-1$. The left side telescopes. $\square$
