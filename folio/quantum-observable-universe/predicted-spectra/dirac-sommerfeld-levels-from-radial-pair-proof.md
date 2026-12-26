The method is the one of Proposition \ref{prop:coulomb-ladder-from-radial-equation}: read the equations coefficient by coefficient. The pair is first order, so it links the coefficients of $P_0$ and $P_1$ in neighbouring degrees. The lowest degree fixes the exponent $\nu$. The top degree fixes the rate $p$. One degree below the top, a combination in which the unknown lower coefficients cancel fixes the level.

*The coefficient equations.* Write $P_0 = \sum_k c_kX^k$ and $P_1 = \sum_k d_kX^k$. The coefficient of $X^{k}$ in $\theta P$ is $(k + \nu)$ times the $k$-th coefficient of $P$, minus $p$ times the $(k-1)$-st. So the constant terms of the pair give
$$
  (\nu + \kappa)\,c_0 = \alpha\,d_0, \qquad (\nu - \kappa)\,d_0 = -\alpha\,c_0 ,
$$
and the coefficients of $X^{k+1}$ give
$$
  (k + 1 + \nu + \kappa)\,c_{k+1} - p\,c_k = \alpha\,d_{k+1} + (E + 1)\,d_k, \qquad
  (k + 1 + \nu - \kappa)\,d_{k+1} - p\,d_k = -\alpha\,c_{k+1} - (E - 1)\,c_k .
$$

*Part 1.* **Exponent.** Multiply the first constant equation by $\nu - \kappa$ and use the second: $(\nu^2 - \kappa^2)c_0 = \alpha(\nu - \kappa)d_0 = -\alpha^2c_0$. So $(\nu^2 - \kappa^2 + \alpha^2)c_0 = 0$, and cancelling the regular $c_0$ gives $\nu^2 = \kappa^2 - \alpha^2$.

**Rate.** At $k = n$ the coefficients $c_{n+1}, d_{n+1}$ vanish, which leaves $-p\,c_n = (E + 1)d_n$ and $p\,d_n = (E - 1)c_n$. Multiply the second by $E + 1$ and substitute the first: $-p^2c_n = (E^2 - 1)c_n$. Cancelling $c_n$ gives $E^2 + p^2 = 1$. The exponential rate is tied to the energy.

**Ladder.** Take the coefficient equations of $X^n$, which is the case $k + 1 = n$ (for $n = 0$ use the constant equations). Multiply the first by $E - 1$ and the second by $p$, and add. The coefficients $c_{n-1}$ cancel, and $d_{n-1}$ is left with the factor $E^2 - 1 + p^2$, which is $0$ by the rate. What remains involves only the top coefficients:
$$
  (E - 1)\bigl((N + \kappa)c_n - \alpha d_n\bigr) + p\bigl((N - \kappa)d_n + \alpha c_n\bigr) = 0 .
$$
Now eliminate $d_n$ using the top relations. Multiply by $p$ and replace $p\,d_n$ by $(E - 1)c_n$: the bracket becomes $(E - 1)\bigl(2pN - \alpha(E - 1)\bigr)c_n + \alpha p^2c_n$. Multiply once more by $E + 1$ and use $(E - 1)(E + 1) = -p^2$. Everything collects into
$$
  2p^2\,c_n\,(E\alpha - pN) = 0 .
$$
Since $2$, $p$ and $c_n$ are not zero divisors, $E\alpha = pN$. This is the relativistic counterpart of the ladder $b = p(n + \nu)$, with the coupling $E\alpha$ in place of $b$.

**Level.** Combine the rate and the ladder: $E^2N^2 + E^2\alpha^2 = E^2N^2 + p^2N^2 = (E^2 + p^2)N^2 = N^2$.

*Part 2.* This is a direct check. Write $L = L_{\nu,p,n}$. Applying $\theta$ to $P_0$ and $P_1$ produces $L''$ only through $\theta S$, in the form $\nu XL''$. The Laguerre equation of Proposition \ref{prop:coulomb-ladder-from-radial-equation} at $b = p(n + \nu)$ reads $XL'' = -2(\nu - pX)L' - 2pn\,L$, so it removes $L''$. Both sides of each equation of the pair then become combinations of $L$, $L'$, $XL$ and $XL'$. Their coefficients are polynomials in $\nu, p, \kappa, \alpha, E, n$, and the differences vanish once $\nu^2$, $p^2$ and $E\alpha$ are replaced by $\kappa^2 - \alpha^2$, $1 - E^2$ and $p(n + \nu)$. One feature of the ansatz can be seen without the computation. The constant term of $S$ is $\nu L'(0) + pn\,L(0) = pn\prod_{j=1}^{n-1}(2\nu + j)\,\bigl(-2\nu + 2\nu\bigr) = 0$, so the constant terms of $P_0$ and $P_1$ come from the multiples of $L$ alone. Their ratio is $(\kappa - \nu) : \alpha$, which is the ratio the constant equations force, since $\alpha^2 = (\kappa - \nu)(\kappa + \nu)$.

For the non-vanishing, look at the coefficients of $X^n$. The derivative $L'$ has degree below $n$, and $L$ has top coefficient $(-2p)^n$. So the top coefficients of $P_0$ and $P_1$ are $(-2p)^n$ times
$$
  a = (\kappa - \nu)(\nu - E\kappa) + \alpha pn, \qquad b' = \alpha(\nu - E\kappa) + (\kappa - \nu)pn .
$$
If both components were $0$, then $a = b' = 0$, since $(-2p)^n \ne 0$ in a domain of characteristic $0$. The combination $\alpha a - (\kappa - \nu)b' = \bigl(\alpha^2 - (\kappa - \nu)^2\bigr)pn$ vanishes, and $pn \ne 0$ because $n \ge 1$, so $\alpha^2 = (\kappa - \nu)^2$. Subtracting $\nu^2 = \kappa^2 - \alpha^2$ gives $2\nu(\kappa - \nu) = 0$. Then $\nu \ne 0$ gives $\kappa = \nu$, so $\alpha^2 = 0$ and $\alpha = 0$, which is excluded. No sign of $\kappa$ was used.

*Part 3.* With $n = 0$ the top relation reads $-p\,c_0 = (E + 1)d_0$, and the constant equation reads $(\nu + \kappa)c_0 = \alpha d_0$. Multiply the first by $\alpha$ and substitute the second: $-\alpha p\,c_0 = (E + 1)(\nu + \kappa)c_0$, and cancelling $c_0$ gives the identity. Over an ordered ring the left side $\alpha p$ is positive. If $\kappa \ge 0$, then $(\kappa + \nu)(E + 1) \ge 0$, so the right side would be $\le 0$, which is impossible. Hence $\kappa < 0$.

*Part 4.* First, $\nu^2 = (\kappa - \alpha^2\varepsilon)^2 = \kappa^2 - \alpha^2\cdot\varepsilon(2\kappa - \alpha^2\varepsilon) = \kappa^2 - \alpha^2$. The relation for $\varepsilon$ is $\nu^2 = \kappa^2 - \alpha^2$ divided by $\alpha^2$, written so that $\alpha^2$ never has to be inverted.

Next, compare $\Lambda^2(N^2 + \alpha^2)$ with $(8M^4\kappa)^2N^2$ as polynomials in $\alpha^2$, where $N = M - \alpha^2\varepsilon$. The terms of order $\alpha^0$ and $\alpha^2$ agree identically: they say that $1 - \alpha^2/(2M^2)$ is the start of $N/\sqrt{N^2 + \alpha^2}$. Every term of order $\alpha^6$ or higher is $0$ by hypothesis. The only remaining difference is $64M^7\kappa\,\alpha^4(2\kappa\varepsilon - 1)$, and $\alpha^4(2\kappa\varepsilon - 1) = \alpha^4\bigl(\varepsilon(2\kappa - \alpha^2\varepsilon) - 1\bigr)$ because $\alpha^6 = 0$. So the difference is $0$ by the relation for $\varepsilon$. The coefficient $3\kappa - 4M$ is exactly what makes the order-$\alpha^4$ terms cancel, once the shift $\nu = \kappa - \alpha^2\varepsilon$ in $N$ is taken into account.

Finally, expanding the product shows
$$
  (8M^4\kappa E + \Lambda)(N^2 + \alpha^2)(8M^4\kappa E - \Lambda) = (8M^4\kappa)^2\bigl(E^2(N^2 + \alpha^2) - N^2\bigr) - \bigl(\Lambda^2(N^2 + \alpha^2) - (8M^4\kappa)^2N^2\bigr) .
$$
Both brackets vanish, by the hypothesis on $E$ and by the identity just proved. Cancelling the regular factor $(8M^4\kappa E + \Lambda)(N^2 + \alpha^2)$ gives $8M^4\kappa E = \Lambda$. The regularity hypothesis is what selects the root $E$ near $+1$ and excludes the root near $-1$.
