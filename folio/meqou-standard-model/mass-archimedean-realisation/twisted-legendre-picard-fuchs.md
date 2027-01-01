Let $R$ be a commutative ring and $\alpha, \lambda \in R$. Put $f = x(x-1)(x-\lambda)$, $u = x - \lambda$ and $N = \alpha\, x(x-1)$ in $R[x]$. Then

$$
\lambda(1-\lambda)\,\alpha(\alpha+1) + 2\alpha^2(1-2\lambda)\,u - \alpha(3\alpha - 1)\,u^2
= N' u - N - \alpha^2 f'.
$$

Read the twisted form $\Phi = f^{-\alpha}$ formally, with $\partial_\lambda \Phi = \alpha \Phi / u$ and $\partial_\lambda^2 \Phi = \alpha(\alpha+1)\Phi / u^2$. Multiplied by $\Phi / u^2$, the identity says

$$
\lambda(1-\lambda)\,\partial_\lambda^2 \Phi + 2\alpha(1-2\lambda)\,\partial_\lambda \Phi - \alpha(3\alpha - 1)\,\Phi = \partial_x\!\left(\frac{N}{u}\,\Phi\right).
$$

So the twisted period $I(\lambda) = \int \Phi\, dx$ satisfies the Gauss equation $\lambda(1-\lambda) I'' + (c - (a+b+1)\lambda) I' - ab\, I = 0$ with $(a, b, c) = (\alpha, 3\alpha - 1, 2\alpha)$. When $2$ is invertible and $\alpha = \tfrac12$, the parameters are $(\tfrac12, \tfrac12, 1)$, the Legendre Picard--Fuchs equation of the elliptic family $y^2 = x(x-1)(x-\lambda)$. The three exponent differences, $1 - c$ at $0$, $c - a - b$ at $1$ and $b - a$ at $\infty$, are $1 - 2\alpha$, $1 - 2\alpha$ and $-(1 - 2\alpha)$.
