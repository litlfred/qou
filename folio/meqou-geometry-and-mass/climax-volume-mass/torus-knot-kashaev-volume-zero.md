Let $1 < s < t$ be coprime integers, and let $K_N$ be the evaluation of the $N$-dimensional Jones polynomial $J_N$ of the torus knot $T(s, t)$ at $q = e^{2\pi i/N}$ ($u = e^{\pi i/(2N)}$) \cite{kashaev-tirkkonen2014,dubois-kashaev2007}.

1. **Kashaev $R$-matrix agreement.** $K_N$ equals Kashaev's $N$-dimensional $R$-matrix invariant of $T(s, t)$.
2. **Exact asymptotic expansion.** There exists a sequence $R_N \to 1$ such that for every $N \ge 1$, with $c = \frac{(st - s - t)^2}{4st} - \frac{(s - 1)(t - 1)}{2}$ and $B_2(x) = x^2 - x + \frac{1}{6}$,

$$
  e^{2\pi i c/N}\, K_N \;=\; R_N + (2st)^{1/2}\, N^{3/2}\, e^{-3\pi i/4}\, F_N,
  \qquad
  F_N \;=\; \sum_{k=0}^{2st-1} (-1)^k \sin\frac{\pi k}{s}\,\sin\frac{\pi k}{t}\, B_2\!\left(\frac{k}{2st}\right) e^{-\pi i N k^2/(2st)}.
$$

3. **Polynomial growth band.** There exists a constant $A > 0$ such that $\frac{1}{2} \le |K_N| \le A\, N^{3/2}$ for all sufficiently large $N$.
4. **Volume conjecture for torus knots.** $\lim_{N \to \infty} \frac{2\pi}{N}\log|K_N| = 0$, matching [the vanishing simplicial volume of torus links](#prop:torus-link-simplicial-volume-zero).
