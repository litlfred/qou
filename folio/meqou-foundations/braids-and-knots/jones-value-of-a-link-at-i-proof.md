The idea is that the value at $t = i$ is a sum of signs of a quadratic form on a surface. Such a sum is controlled by the vectors that are orthogonal to everything, and these come from the components of the link.

*Step 1: a sum of signs.* Let $L$ be the closure of a braid word with $\ell$ letters on $m + 1$ strands, and let $F$ be the surface of $m + 1$ discs and $\ell$ bands. Steps 1 to 3 of the [proof for knots](#prop:arf-invariant-from-the-jones-polynomial) do not use that the closure has one component. They give
$$
  V_L = \bigl(-(s + s^{-1})\bigr)^m\, c^{\,\ell}\, \sum_{x \in H} (-1)^{\theta(x)}, \qquad c = -\tfrac12 (s + s^{-1}), \quad (s + s^{-1})^2 = 2 .
$$
Here $H$ is the first homology of $F$ modulo $2$, and $\theta(x)$ is the linking number modulo $2$ of $x$ with its copy pushed off $F$. Since $2c^2 = 1$,
$$
  V_L^2 = 2^{\,m - \ell}\,\Bigl(\sum_{x \in H} (-1)^{\theta(x)}\Bigr)^2 .
$$

*Step 2: the radical.* Let $b(x, y) = \theta(x + y) + \theta(x) + \theta(y)$, which is the intersection form of $F$ modulo $2$. Let $H_0$ be the set of $y$ with $b(x, y) = 0$ for all $x$. Then
$$
  \Bigl(\sum_{x} (-1)^{\theta(x)}\Bigr)^2 = \sum_{x, y} (-1)^{\theta(x + y) + \theta(x)} = \sum_{y} (-1)^{\theta(y)} \sum_x (-1)^{b(x, y)} = |H| \sum_{y \in H_0} (-1)^{\theta(y)} .
$$
On $H_0$ the function $\theta$ is additive. So the last sum is $|H_0|$ if $\theta = 0$ on $H_0$, and $0$ otherwise.

*Step 3: counting.* Let $F$ have $k$ connected parts. Every part has a boundary. Since $\chi(F) = m + 1 - \ell$, the dimension of $H$ is $k - \chi(F) = k - m - 1 + \ell$. In each part the vectors orthogonal to everything are those that come from the boundary. So the boundary components span $H_0$, and in each part there is one relation between them, namely that their sum is $0$. So $H_0$ has dimension $p - k$. If $\theta = 0$ on $H_0$, then
$$
  V_L^2 = 2^{\,m - \ell}\cdot 2^{\,k - m - 1 + \ell}\cdot 2^{\,p - k} = 2^{\,p-1} .
$$

*Step 4: the linking numbers.* Let $C$ be a component of $L$, and let $C^+$ be $C$ pushed off $F$. The surface $F$ has boundary $L$ and does not meet $C^+$. So $\mathrm{lk}(C^+, L) = 0$, that is, $\mathrm{lk}(C^+, C) = -\mathrm{lk}(C, L - C)$. Hence $\theta(C)$ is the linking number of $C$ with $L - C$ modulo $2$. The components span $H_0$ and $\theta$ is additive there. So $\theta = 0$ on $H_0$ exactly when all these numbers are even.

*Step 5: the second value.* Let $p$ be odd. Then $V_L = w(t)$ for a Laurent polynomial $w$ with integer coefficients. By [step 2 for the value near one](#prop:jones-polynomial-of-a-knot-near-one), $V_L = (-1)^{p-1} = 1$ when $t$ is a primitive third root of unity. So $w(t) - 1$ is divisible by $t^2 + t + 1$ over the integers, $w(t) = 1 + (t^2 + t + 1)\,u(t)$. If $t^2 - t + 1 = 0$, then $t^2 + t + 1 = 2t$ and $V_L = 1 + 2t\,u(t)$. Since $t^{-1} = 1 - t$, the value $t\,u(t)$ is in $\mathbb{Z}[t]$. It is not $0$, because $1$ is not divisible by $2$ in $\mathbb{Z}[t]$. $\square$
