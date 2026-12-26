*For an element $c$ of a commutative ring, let $C_j(c)$ be the Dickson polynomials, $C_0 = 2$, $C_1 = c$, $C_{j+2} = c\,C_{j+1} - C_j$, and put*

$$
\mathcal{K}_N(c) \;=\; \sum_{k=0}^{N-1} \;\prod_{j=1}^{k} \bigl(2 - C_j(c)\bigr),
\qquad
(q;q)_k \;=\; \prod_{j=1}^{k} \bigl(1 - q^j\bigr).
$$

1. *(Hermitian squares.) Let $F$ be a commutative ring with a ring involution $x \mapsto x^\star$, and let $q \in F$ satisfy $q^\star q = 1$. Then for every $N$*
$$
  \mathcal{K}_N(q + q^\star) \;=\; \sum_{k=0}^{N-1} (q;q)_k^\star\,(q;q)_k .
$$
2. *(Lower bound.) Suppose moreover that $F$ is a domain of characteristic $0$ with a star-ordered partial order: $x \le y$ exactly when $y - x$ is a finite sum of elements $s^\star s$. If $N \ge 2$ and $q$ is a primitive $N$-th root of unity with $q^\star q = 1$, then*
$$
  \mathcal{K}_N(q + q^\star) \;\ge\; N^2 + (N - 1)^2 .
$$
3. *(Every complex primitive root.) Let $N \ge 2$ and let $\zeta \in \mathbb{C}$ be any primitive $N$-th root of unity. In the partial order of $\mathbb{C}$, in which $z \le w$ means $\operatorname{Re} z \le \operatorname{Re} w$ and $\operatorname{Im} z = \operatorname{Im} w$,*
$$
  N^2 + (N - 1)^2 \;\le\; \mathcal{K}_N(\zeta + \zeta^{-1}) .
$$
   *In particular $\mathcal{K}_N(\zeta + \zeta^{-1})$ is a real number.*

As an immediate consequence, the figure-eight Kashaev invariant satisfies $\langle 4_1 \rangle_N \ge N^2 + (N-1)^2$ for $N \ge 2$, where $\langle 4_1 \rangle_N$ is Kashaev's invariant \cite{kashaev1997}. Indeed, at $\zeta_N = e^{2\pi i/N}$ the Dickson identity $C_j(\zeta + \zeta^{-1}) = \zeta^j + \zeta^{-j}$ turns $2 - C_j$ into $2 - 2\cos(2\pi j/N)$, so $\mathcal{K}_N(\zeta_N + \zeta_N^{-1})$ is the sum of [the Habiro reading](#prop:figure-eight-kashaev-habiro-reading). This improves the bound $\langle 4_1 \rangle_N \ge 1$ proved there. Since $\mathcal{K}_N$ has integer coefficients, the Galois conjugates of $\mathcal{K}_N(\zeta_N + \zeta_N^{-1})$ are the values $\mathcal{K}_N(\zeta + \zeta^{-1})$ at the other primitive roots $\zeta$. Part 3 gives the same bound at each of them, so $\langle 4_1 \rangle_N$ is totally positive. A direct computation shows that the bound is attained for $N = 2$ and $N = 3$, where the value is $1 + 4 = 5$ and $1 + 3 + 9 = 13$. It is polynomial in $N$, while $\langle 4_1 \rangle_N$ grows exponentially by [the volume conjecture for $4_1$](#thm:volume-conjecture-figure-eight-borromean) (see also [the asymptotic constant](#thm:figure-eight-kashaev-asymptotic-constant)); the growth sits in the middle terms, which the bound discards.
