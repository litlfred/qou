For $\operatorname{Re} b > 0$ let $\varphi_b$ be Faddeev's quantum dilogarithm: the meromorphic function that is
$$
  \varphi_b(w) = \exp\Bigl( -\int_{\mathbb{R} + i0} \frac{e^{wx}}{(e^{bx} - 1)(e^{x/b} - 1)}\, \frac{dx}{x} \Bigr)
$$
for $0 < \operatorname{Re} w < \operatorname{Re}(b + b^{-1})$. The *normalised state integral* of the figure-eight knot $4_1$ is
$$
  J(b) = e^{-\pi i (b^2 + b^{-2} + 3)/6} \int_{-\infty}^{\infty} \varphi_b(w)^2\, e^{-\pi i (w^2 - (b + b^{-1}) w)}\, dy ,
  \qquad w = h + iy ,
$$
for any $h$ with $0 < h < \tfrac12 \operatorname{Re}(b + b^{-1})$. Let $V = 2\,\mathrm{Cl}_2(\pi/3)$, where $\mathrm{Cl}_2(\theta) = \sum_{n \ge 1} \sin(n\theta)/n^2$. This $V$ is the volume $\mathrm{Vol}(4_1)$ of [the figure-eight complement](#meqou-geometry-and-mass:thm:figure-eight-complement).

There are complex numbers $c_0, c_1, c_2, \ldots$ with $c_0 = 3^{-1/4}$ and the following properties.

1. *(Asymptotic series.)* For every $N$ there is a constant $C$ with
$$
  \Bigl| J(\sqrt{t}\,)\, e^{V/(2\pi t)} - \sum_{n < N} c_n (-t)^n \Bigr| \le C\, t^N \qquad \text{for } 0 < t \le \tfrac18 .
$$

2. *(Borel transform.)* The series $B(\zeta) = \sum_{n \ge 0} c_{n+1}\, \zeta^n / n!$ converges for $|\zeta| < V/\pi$ and is holomorphic there.

3. *(First singularity.)* For every $s$ with $0 < s < V/\pi$ there is a function $h$, holomorphic on the disc of radius $s$ about $V/\pi$, such that at every point $\zeta$ of that disc with $|\zeta| < V/\pi$
$$
  B(\zeta) = \frac{3}{2\pi} \left( \frac{c_0}{V/\pi - \zeta} + B\bigl(V/\pi - \zeta\bigr) \log\bigl(V/\pi - \zeta\bigr) \right) + h(\zeta) ,
$$
with the principal branch of the logarithm.

**What the three parts say**

The state integral decays like $e^{-V/(2\pi t)}$, so its rate of decay is the hyperbolic volume. The corrections form a divergent power series. Dividing the $n$-th coefficient by $(n-1)!$ makes it convergent, with radius at least $V/\pi$. At the point $V/\pi$ the sum is singular, because $c_0 \neq 0$ gives a pole, so the radius is exactly $V/\pi$. The singular part is built from the same function $B$, multiplied by a constant. A series whose Borel transform reproduces itself in this way at its singularities is called *resurgent*, and the constant is a *Stokes constant*. Here it is the integer $3$.

**The two constants $3$**

The [Stokes matrices of $4_1$](#prop:figure-eight-stokes-leading) are matrices of $q$-series, and the upper entry of $S^{+}(0) = \begin{pmatrix} 1 & 3 \\ 0 & 1 \end{pmatrix}$ is $3$. That proposition is algebraic. The theorem here is the analytic counterpart for that entry: the $3$ is the factor by which the Borel transform reproduces itself at its first singularity.

**Known results**

Garoufalidis, Gu and Mariño conjectured the resurgent structure of the series attached to $4_1$ and $5_2$ \cite{garoufalidis-gu-marino2021,garoufalidis-gu-marino2023peacock}. Fantini and Wheeler proved that these series are Borel summable and that their sums are combinations of the state integrals of Andersen and Kashaev \cite{fantini-wheeler2024,andersen-kashaev2014}. They deform the contour of integration to steepest descent curves. The proof here takes another route, through the $q$-series and the second-order $q$-difference equation of $4_1$ \cite{garoufalidis-wheeler-modular}.

**Non-claims**

Only the singularity nearest to $0$ is treated here. [The next theorem](#thm:figure-eight-borel-all-singularities) describes the further ones. Borel summability along other directions is not stated.
