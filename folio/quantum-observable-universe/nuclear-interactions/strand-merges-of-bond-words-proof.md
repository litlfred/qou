*(a)* Let $\rho$ be a permutation and $\rho' = (a\,b)\rho$. For every strand $x$ either $\rho'(x) = \rho(x)$, or $\rho(x)$ is one of $a, b$ and $\rho'(x)$ is the other. So every cycle of $\rho'$ lies in a cycle of $\rho$ or in the union of the cycles of $\rho$ that contain $a$ and $b$. These sets partition the strands into at least $c(\rho) - 1$ classes, and each class contains a cycle of $\rho'$. So $c(\rho') \ge c(\rho) - 1$. The identity has $n$ cycles, and $\sigma$ is a product of $2w$ factors, each a transposition or the identity. So $c(\sigma) \ge n - 2w$.

A cycle of length $\ell$ has sign $(-1)^{\ell - 1}$, and the sum of $\ell - 1$ over all cycles is $n - c(\sigma)$. So $\operatorname{sign}\sigma = (-1)^{m(\sigma)}$. If $a \ne b$ and $b \ne c$, each factor $(a\,b)(b\,c)$ is even. Then $\sigma$ is even, and so is $m(\sigma)$.

*(b)* We have $m(\sigma) = \sum(\ell - 1)$ over the cycles, and $k(\ell - 1) \le (k - 1)\ell$ when $\ell \le k$. The lengths add up to $n$. If $\sigma^2 = 1$, every cycle has length at most $2$.

*(c)* A permutation of a nonempty set has at least one cycle, and a cycle through all strands has exactly one. $\square$
