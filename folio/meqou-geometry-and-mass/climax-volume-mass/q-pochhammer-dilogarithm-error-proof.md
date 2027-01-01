The idea is to compare $\ell\log\Phi_n$ with the trapezoid rule for $\mathrm{Li}_2(x) = \int_0^x -\log(1-t)\,\frac{dt}{t}$ on the grid $xq^k$, which has equal steps $\ell$ in the variable $\log t$. In a power series in $x$ the error of each coefficient is explicit, and the bounds telescope along the grid.

**One step.** Write $L(t) = -\log(1-t) = \sum_{m\ge1} t^m/m$, and let $0 \le u < 1$. The trapezoid error on the step from $uq$ to $u$ is

$$
  \frac{\ell}{2}\bigl(L(u) + L(uq)\bigr) - \bigl(\mathrm{Li}_2(u) - \mathrm{Li}_2(uq)\bigr)
  \;=\; \sum_{m\ge1} \frac{u^m}{m^2}\left(\frac{s}{2}\,(1+e^{-s}) - (1-e^{-s})\right),
  \qquad s = m\ell,
$$

because $q^m = e^{-s}$. The bracket is $(1-e^{-s})\left(\tfrac{s}{2}\coth\tfrac{s}{2} - 1\right)$, and

$$
  0 \;\le\; r\coth r - 1 \;\le\; \frac{r^2}{3} \qquad (r > 0).
$$

The left inequality is $\tanh r \le r$. For the right one, $\bigl(\tfrac{r^2}{3}+1\bigr)\sinh r - r\cosh r$ vanishes at $0$ and has derivative $\tfrac{r}{3}(r\cosh r - \sinh r) \ge 0$. So the bracket lies between $0$ and $\tfrac{s^2}{12}(1-e^{-s})$. The factor $s^2 = m^2\ell^2$ cancels the $m^2$ in the denominator, and the step error lies between $0$ and

$$
  \frac{\ell^2}{12}\sum_{m\ge1}\bigl(u^m - (uq)^m\bigr) \;=\; \frac{\ell^2}{12}\left(\frac{u}{1-u} - \frac{uq}{1-uq}\right).
$$

This is the exchange of the limit with the sum over $m$: it is done term by term, with a bound that can be summed.

**Part 1.** Put $u = xq^k$ and add the steps $k = 0, \dots, n-1$. The dilogarithms and the upper bounds telescope. The trapezoid values add up to $\ell\sum_{k<n} L(xq^k) = \ell\log\Phi_n$, less half of the first term and plus half of the last, which is the term $\tfrac{\ell}{2}\log\frac{1-y}{1-x}$.

**Part 2.** Let $n \to \infty$. Then $y = xq^n \to 0$, and every term in $y$ tends to $0$.

**Part 3.** Add part 2 at $x$ and at $1-x$, and use Euler's formula $\mathrm{Li}_2(x) + \mathrm{Li}_2(1-x) = \frac{\pi^2}{6} - \log x\,\log(1-x)$.

**Sharpness of $\tfrac1{12}$.** As $r \to 0$, $r\coth r - 1 \sim r^2/3$. So $E/\ell^2 \to \frac{1}{12}\frac{x}{1-x}$ as $q \to 1$ with $x$ fixed, and no constant below $\tfrac1{12}$ works for all $q$. $\square$
