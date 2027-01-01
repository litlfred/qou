By definition $E(n+1) = E(n) + e_{\lfloor n/2 \rfloor}$.

*(a)* Use induction on $k$. For $k = 0$ both sides are zero. From $k$ to $k + 1 \le n$ the left side changes by
$$
  \bigl(E(n+k+1) - E(n+k)\bigr) - \bigl(E(n-k) - E(n-k-1)\bigr) = e_{\lfloor (n+k)/2 \rfloor} - e_{\lfloor (n-k-1)/2 \rfloor},
$$
which is the new term of the sum. If the levels do not decrease, every term of the sum is $\ge 0$, because $n + j \ge n - 1 - j$.

*(b)* The first expression is $e_{\lfloor (2m+2)/2 \rfloor} - e_{\lfloor (2m+1)/2 \rfloor} = e_{m+1} - e_m$. The second is $e_{\lfloor (2m+1)/2 \rfloor} - e_{\lfloor 2m/2 \rfloor} = e_m - e_m = 0$.

*(c)* Let $\delta f(Z) = f(Z+1) - f(Z)$. Each application of $\delta$ lowers the degree of a polynomial, so $\delta^m P = 0$ on the integers $Z \ge 0$. On the other side, $\delta\bigl((-1)^Z\bigr) = -2\,(-1)^Z$, so $\delta^m\bigl(p\,(-1)^Z\bigr) = (-2)^m p\,(-1)^Z$. The value at $Z = 0$ uses only $P(0), \dots, P(m)$. It gives $(-2)^m p = 0$, that is $2^mp = 0$. $\square$
