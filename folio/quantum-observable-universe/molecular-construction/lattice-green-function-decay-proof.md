The idea is to write $G$ as the total time that a heat flow spends at $x$. After the time and the lattice are rescaled by $|x|_w$, the heat flow becomes a Gaussian, and the integral over time gives the power and the constant.

*The symbol.* On the zone $Z = [-\pi,\pi]^d$ the function $\psi$ vanishes only at $0$: if $\cos(y\cdot\theta) = 1$ for all $y$ in the support, then $y\cdot\theta \in 2\pi\mathbb{Z}$ for every lattice vector $y$, and taking unit vectors gives $\theta = 0$, since $|\theta_i| = 2\pi$ is too large. For the same reason $\mathcal{Q}(\theta) > 0$ for $\theta \neq 0$. Near $0$ the bound $1 - \cos u \geq 2u^2/\pi^2$ for $|u| \leq \pi$ compares $\psi$ with $\mathcal{Q}$, and away from $0$ compactness gives a positive minimum. So $\psi(\theta) \geq c\,|\theta|^2$ on $Z$ for some $c > 0$.

*The heat kernel.* For $t \geq 0$ let $p_t(x) = (2\pi)^{-d}\int_Z e^{-t\psi(\theta)}\cos(x\cdot\theta)\,d\theta$. The lower bound for $\psi$ gives $p_t(0) \leq C\,t^{-d/2}$, and always $p_t(0) \leq 1$. Since $d \geq 3$ this is integrable in $t$, so the integrals over $t$ and $\theta$ may be exchanged, and $G(x) = \int_0^\infty p_t(x)\,dt$. In particular $1/\psi$ is integrable on $Z$.

*Large $x$.* For a Laurent polynomial $f = \sum f_y z^y$, the coefficient $f_x$ is the mean over the torus $|z_i| = e^{l_i}$ of $f(z)\,z^{-x}$, for every $l \in \mathbb{R}^d$. By expanding the exponential the same holds for $e^f$. Apply this to $f = t\sum_y w(y)(z^y - 1)$, whose coefficients of the exponential are $p_t(x)$. On the torus with $l$ the real part of $f$ is $t\sum_y w(y)\bigl(\cosh(y\cdot l)\cos(y\cdot\theta) - 1\bigr)$, because $w$ is even. This is at most $t\,\mathcal{Q}(l) - t\,\psi(\theta)$ as long as $|y\cdot l| \leq 1$ on the support, since $\cosh u - 1 \leq u^2$ for $|u| \leq 1$. Hence
$$|p_t(x)| \leq e^{t\,\mathcal{Q}(l) - x\cdot l}\;p_t(0).$$
Choose $l$ in the direction dual to $x$, that is $l = a\,A^{-1}(A^{\mathsf T})^{-1}x$, so that $x\cdot l = a\,|x|_w^2$ and $\mathcal{Q}(l) = a^2|x|_w^2$, with $a = \varepsilon/\max(t, |x|_w)$. For a small $\varepsilon$, depending only on $w$, this gives
$$|p_t(x)| \leq \exp\!\left(-\frac{\varepsilon\,|x|_w^2}{2\max(t, |x|_w)}\right) p_t(0).$$

*The Gaussian limit.* Let $r = |x|_w$ and $t = s\,r^2$ with $s > 0$ fixed. Substituting $\theta = u/r$,
$$r^d\,p_{sr^2}(x) = \frac{1}{(2\pi)^d}\int_{rZ} e^{-s\,r^2\psi(u/r)}\cos\!\left(\tfrac{x}{r}\cdot u\right)du.$$
As $r \to \infty$, $r^2\psi(u/r) \to \tfrac12\mathcal{Q}(u)$, and the integrand is bounded by $e^{-sc|u|^2}$. So the exponentials converge in $L^1$, and the cosine is bounded by $1$, so the convergence is uniform in the direction of $x$. The limit is the Fourier transform of a Gaussian. After the substitution $v = Au$ it is
$$g(s) = \frac{1}{|\det A|}\,(2\pi s)^{-d/2}\,e^{-1/(2s)},$$
because $x/r$ has length $1$. It no longer depends on $x$.

*The integral over time.* Split $r^{d-2}G(x) = r^{d-2}\int_0^\infty p_t(x)\,dt$ at $t = r$. For $t \leq r$ the integrand is at most $e^{-\varepsilon r/2}$, so this part is at most $r^{d-1}e^{-\varepsilon r/2}$ and tends to $0$. For $t > r$ put $t = s\,r^2$. This part is $\int_{1/r}^\infty r^d\,p_{sr^2}(x)\,ds$, and its integrand is at most $C\,s^{-d/2}e^{-\varepsilon/(2s)}$, which is integrable on $(0,\infty)$ for $d \geq 3$. By dominated convergence it tends to $\int_0^\infty g(s)\,ds$. With $v = 1/s$,
$$\int_0^\infty g(s)\,ds = \frac{(2\pi)^{-d/2}}{|\det A|}\int_0^\infty v^{d/2-2}e^{-v/2}\,dv = \frac{\Gamma(\tfrac d2 - 1)}{2\,\pi^{d/2}\,|\det A|}.$$
This proves (2), and in particular $G(x) \to 0$.

*(1).* The odd part of $w(y)\sin(y\cdot\theta)$ cancels in the sum over $y$, so $\sum_y w(y)\bigl(\cos(x\cdot\theta) - \cos((x+y)\cdot\theta)\bigr) = \psi(\theta)\cos(x\cdot\theta)$. Dividing by $\psi$ and integrating gives $(LG)(x) = (2\pi)^{-d}\int_Z\cos(x\cdot\theta)\,d\theta = \delta_0(x)$. For uniqueness let $f$ be the difference of two solutions, so $Lf = 0$ and $f \to 0$ at infinity. If $f$ is positive somewhere, it has a maximum $m > 0$. At a point where $f = m$ every term of $(Lf)(x)$ is non-negative, so $f = m$ at all $x + y$ with $y$ in the support. The support generates $\mathbb{Z}^d$, so $f = m$ everywhere, which contradicts $f \to 0$. So $f \leq 0$, and by symmetry $f = 0$.

*(3).* Here $A = \sqrt c$, so $|x|_w = |x|/\sqrt c$ and $\det A = c^{d/2}$. For the steps $\pm e_i$ one has $\mathcal{Q}(\theta) = 2|\theta|^2$.

*(4).* Take the basis $b_1 = (0,1,1)$, $b_2 = (1,0,1)$, $b_3 = (1,1,0)$ of the lattice. The twelve neighbours are $\pm b_i$ and $b_i - b_j$. If $\theta_i = k\cdot b_i$, then $\mathcal{Q}(\theta)$ is the sum of $(k\cdot v)^2$ over the twelve neighbours $v$, which is $8|k|^2$. So $A\theta = \sqrt8\,k$, the length is $|X|/\sqrt8$, and $\det A = 8^{3/2}/2$, because the lattice has index $2$ in $\mathbb{Z}^3$. With $\Gamma(\tfrac12) = \sqrt\pi$, (2) gives $|X|\,G \to \sqrt8\cdot\sqrt\pi/(2\pi^{3/2}\cdot 8\sqrt2) = 1/(8\pi)$. $\square$
