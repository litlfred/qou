The cyclotomic $\mathrm{Cl}_n$ values established as a basis for the depth-$n$ content over $\mathbb{Q}(\zeta_K)$ are $\mathbb{Q}(\zeta_K)$-linearly equivalent to Dirichlet $L$-values $L(\chi, n)$ for Dirichlet characters $\chi$ mod $K$ with $\chi(-1) = (-1)^{n+1}$, together with $\zeta(n)$ when $n$ is odd.

Here $\mathrm{Cl}_n$ is the standard Clausen function: $\mathrm{Cl}_n(\theta) = \sum_{m \geq 1} \cos(m\theta)/m^n$ for odd $n$ and $\sum_{m \geq 1} \sin(m\theta)/m^n$ for even $n$. Let $K \geq 3$ be prime, $n \geq 2$, and let $\chi$ be a non-trivial character mod $K$ with $\chi(-1) = (-1)^{n+1}$. Then

$$
  L(\overline{\chi}, n) \;=\; \frac{\varepsilon_n}{G(\chi)}\, \sum_{a = 1}^{K - 1} \chi(a) \cdot \mathrm{Cl}_n(2\pi a/K),
  \qquad
  \varepsilon_n = \begin{cases} 1, & n \text{ odd},\\ i, & n \text{ even},\end{cases}
$$

where $G(\chi) = \sum_{a = 1}^{K - 1} \chi(a) \zeta_K^a$ is the Gauss sum. This follows from $\sum_{a} \chi(a) \mathrm{Li}_n(\zeta_K^a) = G(\chi)\, L(\overline{\chi}, n)$, by taking real or imaginary parts. For $\chi$ of the opposite parity, $\chi(-1) = (-1)^n$, the sum on the right vanishes identically, so those characters do not appear. Inverting via character orthogonality, for $1 \leq a \leq K - 1$:

$$
  \mathrm{Cl}_n(2\pi a/K)
  \;=\;
  \frac{1}{K - 1} \Bigl( \delta_{n\,\mathrm{odd}}\,(K^{1-n} - 1)\,\zeta(n) \;+\; \sum_{\chi \neq 1,\ \chi(-1) = (-1)^{n+1}} \overline{\chi}(a)\, \frac{G(\chi)}{\varepsilon_n}\, L(\overline{\chi}, n) \Bigr).
$$

Each $\mathrm{Cl}_n(2\pi a/K)$ is therefore a $\mathbb{Q}(\zeta_K)$-linear combination of these $L$-values, and vice versa. At $K = 5$, $n = 3$ the only non-trivial even character is the quadratic character $\left(\tfrac{\cdot}{5}\right)$, with $G = \sqrt{5}$, and the genuinely new depth-3 generator is

$$
  \mathrm{Cl}_3(2\pi/5) - \mathrm{Cl}_3(4\pi/5) \;=\; \frac{\sqrt{5}}{2}\, L\!\left(\left(\tfrac{\cdot}{5}\right), 3\right) \;\approx\; 0.955723.
$$

The companion sine sums give the opposite-parity values. At $K = 4$ the sine sum at $n = 3$ gives the Dirichlet beta value

$$
  \beta(3) \;=\; L(\chi_4, 3) \;=\; \mathrm{Im}\,\mathrm{Li}_3(i) \;=\; \frac{\pi^3}{32},
$$

where $\chi_4$ is the non-trivial Dirichlet character mod 4 ($\chi_4(1) = 1, \chi_4(3) = -1$) and $\beta$ is the Dirichlet beta function. This value is classical (Euler) and is not an instance of the displayed formula, since $\chi_4$ is odd and $n = 3$ is odd.

**Constructive proof from Theorem A.**  By
[General Jonquière Tate-rationality](#quantum-observable-universe:prop:jonquiere-cyclotomic-tate-rationality)
at $(n, K) = (3, 4)$:

$$
  \mathrm{Im}\,\mathrm{Li}_3(\zeta_4) \;=\; \frac{(K - 1)(K - 2)\pi^3}{3 K^3}
  \;=\; \frac{3 \cdot 2 \cdot \pi^3}{3 \cdot 64} \;=\; \frac{\pi^3}{32}.
$$

Since $\zeta_4 = i$:

$$
  \mathrm{Im}\,\mathrm{Li}_3(i) \;=\; \sum_{m=0}^{\infty} \frac{\sin((2m+1)\pi/2)}{(2m+1)^3}
  \;=\; \sum_{m=0}^{\infty} \frac{(-1)^m}{(2m+1)^3}
  \;=\; \beta(3).
$$

So $\beta(3) = \pi^3/32$, a classical result, is a **corollary of
Theorem A**. $\square$

The numerical verification, the $N=5$ instance, the analytic-number-theory bridge, the Catalan-constant instance, and cross-references are recorded in the [details note](#rem:cyclotomic-l-value-decomposition-details).
