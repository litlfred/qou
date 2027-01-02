The idea is that a ring homomorphism takes units to units, and that $\mathbb F_3$ is too small to hold four different elements $0$, $1$, $u$, $v$.

*Part (a).* Let $\varphi\colon R \to \mathbb F_3$ be a homomorphism, and let $u, v$ be a pair as above. Then $\varphi(u)$, $1 - \varphi(u)$, $\varphi(v)$, $1 - \varphi(v)$ and $\varphi(u) - \varphi(v)$ are units of $\mathbb F_3$, so none of them is $0$. So $\varphi(u)$ and $\varphi(v)$ are different from $0$ and $1$, which leaves only the value $2$ for both. But they are also different from each other. This is a contradiction, so there is no such pair and no relation. The group $\mathcal P(R)$ is then the free abelian group on the generators, and a generator of a free abelian group has infinite order.

*Part (b).* Suppose that the two equations hold. Dividing the first by the second gives $z_0(1 - z_1) = 1$. Subtract this from the second equation:
$$
  0 = z_1(1 - z_0) - z_0(1 - z_1) = z_1 - z_0 .
$$
So $z_0 = z_1 = \zeta$, and $\zeta(1 - \zeta) = 1$ is $\zeta^2 - \zeta + 1 = 0$. Conversely, if $\zeta^2 - \zeta + 1 = 0$, then $\zeta(1 - \zeta) = 1$. So $\zeta$ and $1 - \zeta$ are units, and both equations hold for $z_0 = z_1 = \zeta$.

A ring homomorphism from $A$ to $R$ is the choice of an element $\zeta \in R$ with $\zeta^2 - \zeta + 1 = 0$. It takes units to units, so it takes the generators and the relations of $\mathcal P(A)$ to those of $\mathcal P(R)$, and $[x]$ to $[\zeta]$.

*The example.* The units of $\mathbb Z[\zeta_6]$ are the six powers of $x$. Of the elements $1 - x^k$, the one with $k = 0$ is $0$, those with $k = \pm1$ are $x^{\mp1}$, those with $k = \pm2$ have the norm $3$, and the one with $k = 3$ is $2$. So only $k = \pm 1$ gives a generator.

*The relation over $A[\tfrac13]$.* The elements $1 - x^{\pm2}$ have the norm $3$, so they are units now. In the five-term relation put $u = x$ and $v = x^{-1}$ and use $1 - x = x^{-1}$ and $1 - x^{-1} = x$. The last three arguments are $x^{-2}$, $x^2$ and $x^{-2}$. $\square$
