**Idea.** Fix the direction $\varphi = \arg z \in (0, \pi)$ and move $z$ along the ray $r \mapsto r e^{i\varphi}$. Both sides change at the same rate, so their difference is constant along the ray, and the difference is zero at $r = 1$, where the identity reduces to a classical fact about the Clausen function. The two-variable identity thus becomes a one-variable comparison, and the comparison holds because of the law of sines for the triangle with vertices $0, 1, z$.

**Notation.** Write $\theta_1 = \arg z$, $\theta_2 = \arg\frac{1}{1-z}$ and $\theta_3 = \arg\bigl(1 - \frac{1}{z}\bigr)$ for the dihedral angles. All three lie in $(0, \pi)$ and they sum to $\pi$. Write $\Lambda(\theta) = \tfrac12\mathrm{Cl}_2(2\theta)$ for the Lobachevsky function. Three facts about it are used: it satisfies $\Lambda'(\theta) = -\log\lvert 2\sin\theta\rvert$, it is odd and $\pi$-periodic, and it obeys the duplication formula $\Lambda(2\theta) = 2\Lambda(\theta) + 2\Lambda(\theta + \pi/2)$. They are proved in step 1 of the proof of [the volume formula](#thm:ideal-tetrahedron-volume), which does not depend on this identity. The left side is $D(z) = \Lambda(\theta_1) + \Lambda(\theta_2) + \Lambda(\theta_3)$. The right side is $E(z) = \mathrm{Im}\,\mathrm{Li}_2(z) + \log\lVert z\rVert\,\arg(1-z)$, where $\mathrm{Li}_2$ is the principal branch, which is analytic off $[1, \infty)$ and so on the whole upper half plane. Note that $\arg(1-z) = -\theta_2$.

**Step 1: the angle side along the ray.** On the ray, $\theta_1 = \varphi$ is constant, so $\Lambda(\theta_1)$ does not move. Since the angles sum to $\pi$, $\theta_3 = \pi - \varphi - \theta_2$, so $\theta_3' = -\theta_2'$ (primes denote $d/dr$). Hence
$$
\frac{d D}{dr}
= -\log(2\sin\theta_2)\,\theta_2' + \log(2\sin\theta_3)\,\theta_2'
= \log\frac{\sin\theta_3}{\sin\theta_2}\;\theta_2'.
$$
The classical law of sines $\lVert z\rVert = \sin\theta_2/\sin\theta_3$ is the statement that, in the triangle $0, 1, z$, the side $\lVert z\rVert$ faces the angle $\theta_2$ at the vertex $1$, while the side of length $1$ faces the angle $\theta_3$ at $z$. With $\lVert z\rVert = r$ it turns the logarithm into $-\log r$:
$$
\frac{dD}{dr} = -\log r\;\theta_2'.
$$

**Step 2: the dilogarithm side along the ray.** Since $\mathrm{Li}_2'(w) = -\log(1-w)/w$ and $dz/dr = e^{i\varphi} = z/r$,
$$
\frac{d}{dr}\,\mathrm{Li}_2(z) = -\frac{\log(1-z)}{r},
\qquad
\frac{d}{dr}\,\mathrm{Im}\,\mathrm{Li}_2(z) = -\frac{\arg(1-z)}{r} = \frac{\theta_2}{r}.
$$
The correction term is $\log r \cdot (-\theta_2)$, and its derivative is $-\theta_2/r - \log r\;\theta_2'$. Adding,
$$
\frac{dE}{dr} = \frac{\theta_2}{r} - \frac{\theta_2}{r} - \log r\;\theta_2' = -\log r\;\theta_2'.
$$
This explains the shape of the correction term: $\log\lVert z\rVert\,\arg(1-z)$ is exactly what cancels the $\theta_2/r$ drift of $\mathrm{Im}\,\mathrm{Li}_2$ and leaves the same rate as the angle side. The value of $\theta_2'$ is never needed. All that matters is that both sides move at $-\log r$ times it.

**Step 3: the difference is constant.** By Steps 1 and 2, $D - E$ has zero derivative on $(0, \infty)$ along the ray, so it is constant there. Every point of the upper half plane lies on such a ray, at radius $\lVert z\rVert$.

**Step 4: the unit circle.** At $r = 1$, $z = e^{i\varphi}$ and $\log\lVert z\rVert = 0$, so $E = \mathrm{Im}\,\mathrm{Li}_2(e^{i\varphi}) = \sum_{n\ge1}\sin(n\varphi)/n^2 = \mathrm{Cl}_2(\varphi)$; the series converges absolutely on the circle. On the angle side, $1 - e^{i\varphi} = -2i\sin(\varphi/2)\,e^{i\varphi/2}$ gives $\theta_2 = \theta_3 = (\pi - \varphi)/2$. Using oddness, $\pi$-periodicity and duplication,
$$
D = \Lambda(\varphi) + 2\Lambda\bigl(\tfrac{\pi}{2} - \tfrac{\varphi}{2}\bigr)
= \bigl[2\Lambda(\tfrac{\varphi}{2}) + 2\Lambda(\tfrac{\varphi}{2} + \tfrac{\pi}{2})\bigr] - 2\Lambda\bigl(\tfrac{\varphi}{2} + \tfrac{\pi}{2}\bigr)
= 2\Lambda(\tfrac{\varphi}{2}) = \mathrm{Cl}_2(\varphi).
$$
So $D = E$ at $r = 1$. By Step 3, $D = E$ along the whole ray, and hence on the whole upper half plane.

The identity is classical: Kummer's relation in the form used by Zagier for the Bloch–Wigner function \cite{zagier1986}. The radial reduction above proves it directly from the law of sines and the unit-circle case. ∎
