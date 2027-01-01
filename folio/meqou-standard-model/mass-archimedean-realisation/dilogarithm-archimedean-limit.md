> *General Volume 1 foundation:* Uniform convergence of the rescaled $q$-Pochhammer logarithm to $\mathrm{Li}_2$ below, above, and across the branch point is proved in Volume 1 ([$q$-Pochhammer dilogarithm limit](#meqou-geometry-and-mass:thm:q-pochhammer-dilogarithm-limit)).

Let $\Phi_n(x;q) = \prod_{k<n}(1 - xq^k)^{-1}$ be the [$q$-Pochhammer partial product](#def:q-pochhammer-partial-product), and let $\eta > 0$.

**Theorem.** *Let $q \to 1$ and $n \to \infty$ with $n\,|1-q| \to \infty$.*

1. *Below the branch point. For $q < 1$ and $0 \le x < 1$,*

$$
  (1-q)\,\log\Phi_n(x;q) \;\longrightarrow\; \mathrm{Li}_2(x),
$$

   *uniformly over all $x$ with $1 - x \ge \eta\,(1-q)$.*

2. *Above it. For $q < 1$ and fixed $x > 1$,*

$$
  (1-q)\,\log\lvert\Phi_n(x;q)\rvert \;\longrightarrow\; \operatorname{Re}\mathrm{Li}_2(x) \;=\; \frac{\pi^2}{3} - \frac{\log^2 x}{2} - \mathrm{Li}_2\!\left(\frac{1}{x}\right),
$$

   *along the $q$ with $\lvert 1 - xq^k\rvert \ge \eta\,(1-q)$ for all $k < n$.*

3. *Across it. For $q > 1$ and fixed $0 < x < 1$, remove from $\log\Phi_n = -\sum_{k<n}\mathrm{Log}(1-xq^k)$ the pole $\log(xq^k)$ and the phase $i\pi$ of each negative factor:*

$$
  R_n(x;q) \;=\; -\sum_{k<n} \mathrm{Log}(1-xq^k) \;+\! \sum_{\substack{k<n \\ xq^k > 1}} \bigl(\log(xq^k) + i\pi\bigr).
$$

   *Then $(1-q)\,R_n(x;q) \to \mathrm{Li}_2(x) - \frac{\pi^2}{3}$ along the $q$ with $\lvert 1 - xq^k\rvert \ge \eta\,(q-1)$ for all $k < n$.*

The distance condition in parts 2 and 3 cannot be dropped. The zeros $q = x^{-1/k}$ of the factors accumulate at $q = 1$, and near each of them the logarithm is unbounded.

The theorem is the algebraic half of the picture behind the [Kashaev–Murakami–Murakami volume conjecture](#conj:kashaev-volume-conjecture); the geometric half is the Bloch–Wigner dilogarithm.
