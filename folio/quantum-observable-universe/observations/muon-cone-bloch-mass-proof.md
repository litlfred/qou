Everything rests on one fact about the geometric series $G(p) = \sum_{a \ge 0} p^a$: in $R[[p]]$ it is the inverse of $1 - p$, because $(1 - p)G(p)$ telescopes to $1$ coefficient by coefficient. The cone sum is $G(p)^2$, so it inverts $(1 - p)^2$.

*Counting.* The coefficient of $p^n$ in $G(p)\,G(p)$ is the sum, over pairs $(a, b)$ with $a + b = n$, of the product of the coefficients, each equal to $1$. There are $n + 1$ such pairs, and they are exactly the $\gamma = (a, b) \in \mathbb{N}^2$ with $|\gamma|_1 = n$. So $G^2$ is the cone sum.

*The cone sum is $\hbar_q^{-2}$.* $(1 - p)^2 G^2 = \bigl((1 - p) G\bigr)^2 = 1$.

*The cone-sum Bloch mass.* A ring map preserves $1$, differences and products. Since $\varphi(p) = q^{-1}$, $\varphi(1 - p) = 1 - q^{-1} = \hbar_q$, and $\hbar_q \varphi(G) = \varphi((1 - p)G) = 1$, so $\hbar_q$ is a unit. Likewise $\hbar_q^2 \varphi(C) = \varphi((1 - p)^2 C) = 1$. Multiplying $\mu_{\mathrm{cone}} = \varphi(C)\, m_e\, \iota(2[\zeta])$ by $\hbar_q^2$ therefore leaves $m_e\, \iota(2[\zeta])$, which is the relation.

*Such a ring exists.* In $\mathbb{Z}[[p]][p^{-1}]$ the element $q = p^{-1}$ is a unit with inverse $p$. The ring is nonzero because $\mathbb{Z}[[p]]$ has no zero divisors and $p \ne 0$, so inverting the powers of $p$ is injective.

No step takes a limit of real numbers or uses a measured value; the infinite sums are formal power series. $\square$
