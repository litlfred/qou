The whole proposition rests on one observation. In a commutative ring, $\sigma(u)\,u = 1$ says that $\sigma(u)$ is the inverse of $u$. If $u$ is also bar-even, then that inverse is $u$ itself, so $u^2 = 1$. In the archimedean picture, where $\sigma$ is complex conjugation, this is the familiar fact that a real number of modulus one is $\pm 1$. The proof holds in any commutative ring with an involution $\sigma$ and uses only that $\sigma$ preserves $1$ and products.

**Clause 1: the $\sigma$-unitaries form a monoid.** A ring homomorphism fixes $1$, so $\sigma(1)\cdot 1 = 1$. If $\sigma(u)u = 1$ and $\sigma(v)v = 1$, then because $\sigma$ is multiplicative and $R$ is commutative,
$$
\sigma(uv)\,(uv) = \sigma(u)\sigma(v)\,uv = \big(\sigma(u)u\big)\big(\sigma(v)v\big) = 1 .
$$
So products of phases are phases, just as $|uv| = |u|\,|v|$. Moreover, $\sigma(u)$ is again $\sigma$-unitary, since $\sigma(\sigma(u))\,\sigma(u) = u\,\sigma(u) = 1$. So every $\sigma$-unitary has a $\sigma$-unitary inverse, and they form a group.

**Clause 2: rigidity.** Suppose $\sigma(u)u = 1$ and $\sigma(u) = u$. Substituting the second equation into the first gives $u\cdot u = 1$.

**Clause 3: a genuine phase is not bar-even.** Clause 3 is the contrapositive of Clause 2. Let $u$ be $\sigma$-unitary with $u^2 \neq 1$. If $\sigma(u) = u$, Clause 2 would give $u^2 = 1$, which is false. So $\sigma(u) \neq u$. In terms of the [bar-parity decomposition](#meqou-foundations:prop:phi-b-bar-parity-decomposition), $2u$ splits as the bar-even part $u + \sigma u$ plus the bar-odd part $u - \sigma u$. By the preceding step, the bar-odd part is nonzero. A phase other than a square root of $1$ therefore always has a nonzero bar-odd component, and it cannot lie entirely in the bar-even face.

Only multiplicativity and $\sigma(1) = 1$ were used. The involution property $\sigma^2 = \mathrm{id}$ is needed only to show that $\sigma(u)$ is again unitary in Clause 1. The step from "$\Phi_b$ is unimodular at the fibre saddle" to "$\Phi_b$ is a $\sigma$-unitary" is the analytic input discussed after the statement. It is not part of this algebra. ∎
