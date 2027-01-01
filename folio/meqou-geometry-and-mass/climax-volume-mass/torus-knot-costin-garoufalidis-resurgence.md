Let $1 < s < t$ be coprime, let $\Phi$ be the [Habiro-ring](#def:habiro-ring) element of the torus knot $T(s, t)$, and define the formal power series in $1/x$ at $q = 1$ by $F(x) = e^{-c/x}\,\Phi(e^{-1/x})$ with $c = \frac{(st - s - t)^2}{4st} - \frac{(s - 1)(t - 1)}{2}$ \cite{crew2023}.

1. **Borel resurgence.** The Borel transform of $F$ is resurgent: its germ at $0$ continues analytically along every path from $0$ avoiding the discrete singularity set $\{\pi^2 l^2 / (st) : l > 0,\; s \nmid l,\; t \nmid l\}$.
2. **Median resummation and natural boundary.** For $\operatorname{Re} x > 0$, the median resummation $S(x)$ of $F$ exists and is analytic, admits a radial limit at every rational point of $\frac{1}{2\pi i}\mathbb{Q}$, and admits no analytic continuation across any point of the imaginary axis.
3. **Recovery of root-of-unity invariants.** For every nonzero rational $\alpha \in \mathbb{Q}^\times$,

$$
  \lim_{x \to -1/(2\pi i\alpha)} S(x) \;=\; e^{2\pi i\alpha c}\,\Phi(e^{2\pi i\alpha}).
$$
