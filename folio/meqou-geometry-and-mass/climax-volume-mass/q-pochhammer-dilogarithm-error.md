Let $0 < q < 1$, set $\ell = \log(1/q) > 0$, write $\Phi_n(x; q) = \prod_{k < n}(1 - x q^k)^{-1}$, and let $\Phi_\infty(x; q) = \lim_{n \to \infty} \Phi_n(x; q)$ \cite{zagier1986}.

1. **Finite partial product.** For every $0 \le x < 1$ and every $n \ge 0$, with $y = x q^n$,

$$
  \ell \log \Phi_n(x; q) = \mathrm{Li}_2(x) - \mathrm{Li}_2(y) + \frac{\ell}{2}\log\frac{1 - y}{1 - x} + E_n,
  \qquad
  0 \le E_n \le \frac{\ell^2}{12}\left(\frac{x}{1 - x} - \frac{y}{1 - y}\right).
$$

2. **Infinite product.** Letting $n \to \infty$,

$$
  \ell \log \Phi_\infty(x; q) = \mathrm{Li}_2(x) + \frac{\ell}{2}\log\frac{1}{1 - x} + E,
  \qquad
  0 \le E \le \frac{\ell^2}{12}\,\frac{x}{1 - x}.
$$

3. **Finite-$q$ Euler reflection.** For every $0 < x < 1$,

$$
  \ell \log\bigl(\Phi_\infty(x; q)\,\Phi_\infty(1 - x; q)\bigr)
  = \frac{\pi^2}{6} - \log x\,\log(1 - x) + \frac{\ell}{2}\log\frac{1}{x(1 - x)} + E',
$$

with $0 \le E' \le \frac{\ell^2}{12}\bigl(\frac{x}{1 - x} + \frac{1 - x}{x}\bigr)$.
