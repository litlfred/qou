> *General Volume 1 foundation:* The explicit two-sided finite-$q$ error bounds with constant $1/12$ and finite-$q$ Euler reflection are proved in Volume 1 ([finite-$q$ dilogarithm error bounds](#meqou-geometry-and-mass:thm:q-pochhammer-dilogarithm-error)).

Let $\Phi_n(x;q) = \prod_{k<n}(1 - xq^k)^{-1}$ be the [$q$-Pochhammer partial product](#def:q-pochhammer-partial-product) and $\Phi_\infty = \lim_n \Phi_n$. For $0 < q < 1$ write $\ell = \log(1/q)$.

**Theorem.** *Let $0 < q < 1$ and $0 \le x < 1$.*

1. *For every $n$, with $y = xq^n$,*

$$
  \ell\,\log\Phi_n(x;q) \;=\; \mathrm{Li}_2(x) - \mathrm{Li}_2(y) + \frac{\ell}{2}\,\log\frac{1-y}{1-x} + E_n,
  \qquad
  0 \;\le\; E_n \;\le\; \frac{\ell^2}{12}\left(\frac{x}{1-x} - \frac{y}{1-y}\right).
$$

2. *For the infinite product,*

$$
  \ell\,\log\Phi_\infty(x;q) \;=\; \mathrm{Li}_2(x) + \frac{\ell}{2}\,\log\frac{1}{1-x} + E,
  \qquad
  0 \;\le\; E \;\le\; \frac{\ell^2}{12}\,\frac{x}{1-x}.
$$

3. *For $0 < x < 1$, Euler's reflection formula holds at finite $q$ in the form*

$$
  \ell\,\log\bigl(\Phi_\infty(x;q)\,\Phi_\infty(1-x;q)\bigr) \;=\; \frac{\pi^2}{6} - \log x\,\log(1-x) + \frac{\ell}{2}\,\log\frac{1}{x(1-x)} + E',
$$

   *with*

$$
  0 \;\le\; E' \;\le\; \frac{\ell^2}{12}\left(\frac{x}{1-x} + \frac{1-x}{x}\right).
$$

This gives the rate in part 1 of the [dilogarithm limit](#thm:dilogarithm-archimedean-limit), for each $q$ and not only as $q \to 1$. The constant $\tfrac1{12}$ is the best possible.
