Over $\mathbb{R}^n$ with the archimedean realisation of the $q$-Laplacian, assume, as the [expansion of $\Delta_q$](#meqou-foundations:rem:q-laplacian-expansion) gives, that on Reeb-invariant functions $-\Delta_q$ acts as $q^{-2}\nabla^2$, where $\nabla^2 = \sum_i \partial_i^2$. Let $q > 0$. The Reeb-invariant $q$-Gaussian
$$
  G_q(t, x) = \bigl(4\pi q^{-2} t\bigr)^{-n/2} \exp\!\left(-\frac{q^2  |x|^2}{4t}\right)
$$
is a fundamental solution of the $q$-heat equation:
$$
  \partial_t G_q = -\Delta_q G_q \quad (t > 0), \qquad \lim_{t \downarrow 0} G_q(t, \cdot) = \delta_0 ,
$$
where the limit means $\int_{\mathbb{R}^n} G_q(t, x)\, g(x)\, dx \to g(0)$ for every integrable $g$ continuous at $0$. Moreover $G_q(t, \cdot) > 0$ and $\int_{\mathbb{R}^n} G_q(t, x)\, dx = 1$ for every $t > 0$.
