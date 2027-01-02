*Let $K$ be an ordered commutative ring in which the product of two positive elements is positive, let the multiplicative monoid of $K$ act on sets $E$ and $F$, let $E$ carry an addition, and let $u\colon K\times E \to F$, $T \in K$ and $x_0 \in E$. Call $\lambda > 0$ in $K$ a factor of $u$ if*
$$
  \lambda\,u\bigl(T - \lambda^2(T-t),\ x_0 + \lambda y\bigr) = u(t,\ x_0 + y) \qquad\text{for all } t < T \text{ and } y \in E .
$$

*(a) Products of factors are factors, and so is $\lambda^n$ for $n \ge 0$ if $\lambda$ is. If $\lambda$ is a factor and a unit with $\lambda^{-1} > 0$, then $\lambda^{-1}$ is a factor.*

*(b) Let $A$ be an additive monoid and $V$ a function on $A$. Then $V$ is constant if and only if $V(s+P) = V(s)$ for all $s$ and every $P \in A$. So a non-constant $V$ fails to be periodic for some $P$.*

For $K = \mathbb{R}$ and $E = F = \mathbb{R}^3$ the fields with a factor $\lambda \neq 1$ are those of [the discretely self-similar Leray profile](#def:leray-profile), and (a) says that the factors form a multiplicative group. In similarity time $s = -\log(T-t)$ a factor $\lambda$ is the period $P = 2\log\lambda$ of the profile, and by (b) the steady profiles are exactly those with every period.

This is why the exclusion of steady profiles in $L^3$ by Nečas, Růžička and Šverák \cite{necas-ruzicka-sverak1996} does not by itself exclude a non-steady profile that has some period $P > 0$. It is a statement about classes of functions. It does not produce a nonzero periodic solution of the Leray system.
