Each factor $\Delta_p$ is undone by one sum along the powers of $p$, so the double sum collapses to three values of $F$. What is left
is to see that the volume function may be put in for $F$: it has to be continuous at $0$, where the Bloch–Wigner function is
defined through a logarithm that is infinite there.

*Item 1.* For fixed $a$, the sum over $b < N$ of
$\Delta_p(\Delta_p F)(p^{a+b}) = (\Delta_p F)(p^{a+b}) - (\Delta_p F)(p^{a+b+1})$ telescopes to
$(\Delta_p F)(p^a) - (\Delta_p F)(p^{a+N})$. The two parts telescope again over $a < N$, to $F(1) - F(p^N)$ and
$F(p^N) - F(p^{2N})$. Their difference is the right side.

*Item 2.* Away from $0$ and $1$, the function $D$ is differentiable, so it is continuous there: the two terms of the formula below jump
across the cut $(1, \infty)$, and the jumps cancel \cite{zagier-dilogarithm}. For $\lvert z \rvert < 1$ and $z \neq 0$,
$$
  D(z) = \mathrm{Im}\, \mathrm{Li}_2(z) + \arg(1 - z) \log \lvert z \rvert .
$$
As $z \to 0$ the first term tends to $\mathrm{Im}\,\mathrm{Li}_2(0) = 0$. In the second term the logarithm is infinite, but the argument
is small: $\lvert \arg(1-z) \rvert \leq \lvert \log(1-z) \rvert \leq \tfrac32 \lvert z \rvert$ for $\lvert z \rvert \leq \tfrac12$. So the
product is at most $\tfrac32\, \lvert z \rvert\, \bigl\lvert \log \lvert z \rvert \bigr\rvert$, which tends to $0$. Hence $D$ is continuous at
$0$, with $D(0) = 0$. The reflection $D(1 - z) = -D(z)$ carries this to the point $1$. For real $z < 1$ both terms of the formula are $0$, and
$D(1/z) = -D(z)$ gives the real $z > 1$; with the values at $0$ and $1$, $D$ vanishes on $\mathbb{R}$.

*Item 3.* By item 2, $F$ is continuous and $F(0) = 2D(0) = 0$. On the unit circle
$D(e^{i\theta}) = \mathrm{Im}\,\mathrm{Li}_2(e^{i\theta}) = \sum_{n \geq 1} \sin(n\theta)/n^2 = \mathrm{Cl}_2(\theta)$, the Clausen function, so
$F(1) = 2\,\mathrm{Cl}_2(\pi/3)$. This is [the volume of $\mathbb{H}^3/\Gamma$](#meqou-geometry-and-mass:prop:figure-eight-volume-below-five-two): by Poincaré's
polyhedron theorem two regular ideal tetrahedra form a fundamental domain of $\Gamma$, and each has volume $\mathrm{Cl}_2(\pi/3)$. Finally
$p^N \to 0$ and $p^{2N} \to 0$, so $F(p^N)$ and $F(p^{2N})$ tend to $F(0) = 0$, and the right side of item 1 tends to $F(1)$. Divide by
$(1-p)^2$. $\square$
