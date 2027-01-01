> *General Volume 1 foundation:* Costin--Garoufalidis Borel resurgence and median resummation for all torus knots $T(s, t)$ are proved in Volume 1 ([torus-knot Costin--Garoufalidis resurgence](#meqou-geometry-and-mass:thm:torus-knot-costin-garoufalidis-resurgence)).

Let $1 < s < t$ be coprime. Let $\Phi$ be [the element of the Habiro ring](#thm:knot-cyclotomic-expansion) that belongs to the coloured Jones polynomials $J_N$ of [the torus knot $T(s,t)$](#thm:torus-knot-coloured-jones): its value at a root of unity $q$ with $q^N = 1$ is the value of $J_N$. Expanding at $q = 1$ gives a formal power series in $1/x$,
$$
  F(x) \;=\; e^{-c/x}\, \Phi(e^{-1/x}), \qquad c = \frac{(st - s - t)^2}{4st} - \frac{(s-1)(t-1)}{2} .
$$

1. The Borel transform of $F$ is resurgent: its germ at $0$ continues analytically along every path from $0$ that avoids the points $\pi^2 l^2/(st)$, where $l > 0$ is divisible neither by $s$ nor by $t$.

2. For $\operatorname{Re} x > 0$ the median resummation $S(x)$ of $F$ exists. It is analytic there, it has a radial limit at every point of $\frac{1}{2\pi i}\mathbb{Q}$, and it does not continue analytically across any point of the imaginary axis.

3. The limits give back the invariants at the roots of unity: for every rational $\alpha \ne 0$
$$
  \lim_{x \to -1/(2\pi i \alpha)} S(x) \;=\; e^{2\pi i \alpha c}\, \Phi(e^{2\pi i\alpha}) .
$$

Costin and Garoufalidis conjectured these properties for knots. Crew, Fantini, Goswami, Osburn and Wheeler proved them for the torus knots $T(2, 2u+1)$ and $T(3, 2^k)$ \cite[Cor. 1.5]{crew2023}; the theorem covers every torus knot. The median resummation is the mean of the two Borel sums that pass the singular points on the positive axis on the left and on the right. A radial limit at a point of the imaginary axis is a limit inside every cone in the half-plane with vertex at that point.
