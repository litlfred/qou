Let $R$ be a commutative ring with a total order compatible with its ring structure, let $L$ be a Lie algebra over $R$, and fix $x \in L$. Say that $x$ *acts diagonalisably* on an $L$-module $M$ with eigenvalues in a finite set $S \subset R$ when $M$ is the sum of the eigenspaces of $x$ for the eigenvalues in $S$.

1. *Weights of an irreducible image.* Let $x$ act diagonalisably on $M$ with eigenvalues in $S$ and on $N$ with eigenvalues in $T$, and let $W$ be an irreducible $L$-module on which multiplication by a nonzero scalar is injective. If $\varphi \colon M \otimes_R N \to W$ is a nonzero map of $L$-modules, then every eigenvalue of $x$ on $W$ is a sum $s + t$ with $s \in S$ and $t \in T$. In particular, if every $s \in S$ has $\lvert s \rvert \le a$ and every $t \in T$ has $\lvert t \rvert \le b$, then every eigenvalue of $x$ on $W$ is at most $a + b$.
2. *Triangle selection rule.* Let $x$ act diagonalisably on $L$-modules $A$, $B$, $C$ with eigenvalues bounded in absolute value by $a$, $b$, $c$, and let $B$ and $C$ be irreducible, with injective multiplication by nonzero scalars, and contain eigenvectors of $x$ with eigenvalues $b$ and $c$. If there are nonzero maps of $L$-modules $A \otimes_R B \to C$ and $A \otimes_R C \to B$, then
$$
\lvert b - c \rvert \le a .
$$

For $L = \mathfrak{sl}_2$ and $x = h$, the irreducible module $V_j$ of spin $j$ has $h$-eigenvalues $2m$ for $m = -j, \dots, j$ \cite{fulton-harris1991}. Taking $A = V_k$, $B = V_j$, $C = V_{j'}$, a rank-$k$ tensor operator from spin $j$ to spin $j'$ and its adjoint are the two maps of item 2, so their matrix elements vanish unless $\lvert j - j' \rvert \le k$. Gamow--Teller transitions are the case $k = 1$, giving $\lvert J_i - J_f \rvert \le 1$.
