The [Taylor series of $\exp_q$](#prop:q-exponential-taylor) is proved to converge for real $q > 1$ only. Its behaviour in other regimes of $q$ is described here without proof.

The radius of convergence is $\rho = \liminf_n \lvert [n]_q! \rvert^{1/n}$. For $\lvert q\rvert > 1$, $\lvert [k]_q\rvert \geq (\lvert q\rvert^k - 1)/\lvert q - 1\rvert$ grows geometrically, so $[n]_q!$ grows faster than geometrically and the series should be entire. For $\lvert q\rvert < 1$, $[k]_q \to 1/(1-q)$, so $\lvert [n]_q!\rvert^{1/n} \to \lvert 1 - q\rvert^{-1}$ and the radius is $\lvert 1 - q\rvert^{-1}$. For $q = e^{2\pi i\theta}$ with $\theta$ irrational, $\lvert [n]_q!\rvert = \prod_{k=1}^n \lvert 2\sin(\pi k\theta)\rvert / \lvert 1-q\rvert^n$; for Diophantine $\theta$ the geometric mean of $\lvert 2\sin(\pi k\theta)\rvert$ should tend to $\exp\int_0^1 \log\lvert 2\sin \pi x\rvert\,dx = 1$, giving radius $\lvert 1-q\rvert^{-1}$, while for suitable Liouville $\theta$ the radius can be $0$.

| Regime | $[n]_q!$ asymptotic | $\exp_q(x)$ behaviour |
|--------|---------------------|---------------------|
| $q = 1$ | $n!$ (classical) | $\exp_q(x) = e^x$ (ordinary exponential) |
| $0 < q < 1$ | $(q;q)_\infty\,(1 - q)^{-n}\,(1 + O(q^n))$ | radius $1/(1-q)$ |
| $q > 1$ | $q^{\binom{n}{2}}\,[n]_{q^{-1}}!$ | entire |
| $q \to \infty$ | $q^{\binom{n}{2}}$ | entire, of order $0$ |

The row $q = 1$ is proved in Lean ($[n]_1! = n!$, `qExpSeries_classical_limit`). The existence of the series over $\mathbb{C}$ is a statement about the $\mathbb{C}$-fibre of the grouplikes over $\mathbb{Z}[q, q^{-1}]$, not a redefinition of $\exp_q$.
