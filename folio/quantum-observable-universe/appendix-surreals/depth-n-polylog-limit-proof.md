The limit is dominated convergence. For item 3, the inversion rule makes $f_c$ even along each ray, so a two-sided expansion exists exactly if the odd coefficients of the one-sided expansion vanish. This says that $c(x)\, e^x$, with $c(x) = \sum_{r<n} c_r x^r$, is even below degree $n$ and, for odd $n$, it also fixes $c_n$. This gives the combinations of $D_n$ with products.

*Item 1.* For $q > 0$ the numbers $q^j + q^{-j}$ are at least $2$, so $[k]_q \ge k$. Hence each term of $\mathrm{Li}_m^q(z)$ is at most $|z|^k / k^m$ in absolute value, and it tends to $z^k / k^m$ as $q \to 1$. The bound has a finite sum if $|z| < 1$, and also if $|z| = 1$ and $m \ge 2$. By dominated convergence $\mathrm{Li}_m^q(z) \to \mathrm{Li}_m(z)$ in these cases. The only other case is $m = 1$ and $|z| = 1$. There the factor $(\log|z|)^{n-1}$ is zero, because $n \ge 2$. So $f_c^q(z) \to f_c(z)$ for $|z| \le 1$, and for $|z| > 1$ the limit follows at $1/z$.

*Item 2.* For $|z| \ne 1$ this is the definition of $f_c$ outside the disc. For $|z| = 1$ we have $1/z = \bar z$. The polylogarithms commute with complex conjugation, which changes the sign of the imaginary part and keeps the real part.

*Item 3.* Fix $u \ne 1$ with $|u| = 1$ and put $F(t) = f_c(e^t u)$. The inversion rule and complex conjugation change the sign of $f_c$ in the same way, and $1/\overline{e^t u} = e^{-t} u$. So $F(-t) = F(t)$: the function is even, and the question is whether its two halves fit together at $t = 0$.

*Expansion of one half.* Write $\mathrm{Li}_m(u)$ for the series if $m \ge 2$, and put $\mathrm{Li}_1(u) = -\log(1 - u)$ and $\mathrm{Li}_0(u) = u/(1 - u)$. As $t \to 0$ from the left,
$$
  \mathrm{Li}_m(e^t u) = \sum_{i=0}^m \frac{t^i}{i!}\, \mathrm{Li}_{m-i}(u) + o(t^m) .
$$
This is proved by induction on $m$. For $m = 0$ it is the continuity of $z/(1 - z)$ at $u$. For the step, the derivative of $\mathrm{Li}_{m+1}(e^t u)$ is $\mathrm{Li}_m(e^t u)$, and $\mathrm{Li}_{m+1}$ is continuous along the radius up to $u$. So the difference of the two sides in weight $m + 1$ tends to $0$ and has a derivative that is $o(t^m)$. By the mean value inequality it is $o(t^{m+1})$. Since $\log|e^t u| = t$, the expansions give $F(t) = \sum_{k \le n} a_k t^k + o(t^n)$ from the left, with
$$
  a_k = S_k\, \Re_n \mathrm{Li}_{n-k}(u) \quad (k < n), \qquad S_k = \sum_{r=0}^{k} \frac{c_r}{(k-r)!},
$$
and, for odd $n$, $a_n = c_n - \tfrac12 \sum_{r<n} c_r/(n-r)!$, because $\operatorname{Re} \frac{u}{1-u} = -\tfrac12$ on the unit circle.

*The condition.* Since $F$ is even, its expansion from the right is $\sum (-1)^k a_k t^k$. A polynomial that is $o(t^n)$ has no terms of degree up to $n$. So $F$ has a two-sided expansion of order $n$ exactly if $a_k = 0$ for every odd $k \le n$. For odd $k < n$ the value $\Re_n \mathrm{Li}_{n-k}(u)$ is not zero for a suitable $u$. If $n$ is even, then $n - k$ is odd and the imaginary part is positive at $u = i$. If $n$ is odd, then $m = n - k$ is even, and at $u = -1$ the duplication formula $\mathrm{Li}_m(1) + \mathrm{Li}_m(-1) = 2^{1-m}\, \mathrm{Li}_m(1)$ gives a negative number. So the first condition of item 3 holds exactly if

- $S_k = 0$ for every odd $k < n$, and
- $c_n = \tfrac12 \sum_{r<n} c_r/(n-r)!$ if $n$ is odd.

*Products.* The numbers $S_k$ are, for $k < n$, the coefficients of the power series $S(x) = c(x)\, e^x$, where $c(x) = \sum_{r<n} c_r x^r$. If the odd ones vanish below degree $n$, then $c(x) = S(x)\, e^{-x}$ gives
$$
  c_r = \sum_{i \le r,\ i \text{ even}} S_i\, \frac{(-1)^{r-i}}{(r-i)!} \qquad (r < n) .
$$
The factor after $S_i$ is the coefficient of index $r - i$ in $D_{n-i}$. For odd $n$ the condition on $c_n$ gives in the same way $c_n = \sum_i S_i / (2 (n-i)!)$, by the identity $\sum_{r<m} (-1)^r / (r!\,(m-r)!) = 1/m!$ for odd $m$. Since $n - i$ has the parity of $n$, the same part $\Re_n$ is taken in all weights. So $f_c = \sum_i S_i (\log|z|)^i D_{n-i}$ with $S_0 = c_0 = 1$, first on the disc, and then on the plane because $(\log|z|)^i$ does not change under inversion.

Conversely, for $D_m$ the series $c(x)$ is $e^{-x}$ below degree $m$. So $S_k = 0$ for $0 < k < m$, and the same identity gives the condition on $c_m$ for odd $m$. Hence $D_m$ has a two-sided expansion of order $m$. The product with $(\log|e^t u|)^i = t^i$ then has one of order $m + i$. With $m = n - i$ every term of $D_n + \sum_i b_i (\log|z|)^i D_{n-i}$ has a two-sided expansion of order $n$.

*Item 4.* Here $n = 3$ and $c = (1, -1, \tfrac13, 0)$. Then $S_1 = c_1 + c_0 = 0$ and $S_2 = \tfrac13 - 1 + \tfrac12 = -\tfrac16$. The condition on $c_3$ is $0 = \tfrac12\bigl(\tfrac16 - \tfrac12 + \tfrac13\bigr)$, which is true. So the function is $D_3 - \tfrac16 (\log|z|)^2 D_1$. $\square$
