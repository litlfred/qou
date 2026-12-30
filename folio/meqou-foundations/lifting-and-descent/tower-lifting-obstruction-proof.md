The obstruction $\kappa_n$ answers one question: does this element have a lift? It says nothing about which lift to take, and a later step may depend on that.

**Item 1.** In a sequence of lifts every $v_n$ has the lift $v_{n+1}$, so $\kappa_n(v_n) = 0$. The converse is immediate.

**Item 2.** Suppose first that $v$ lifts through the tower, and take a sequence $(v_n)$ of lifts. Each $v_n$ lies over $v$, so $k_n = \kappa_n(v_n) = 0$. Conversely, let all $k_n$ be zero. Start with $v_0 = v$. If $v_n$ lies over $v$, then $\kappa_n(v_n) = k_n = 0$, so $v_n$ has a lift. Any lift may be taken as $v_{n+1}$, because it lies over $v$ again. This continues without end.

**Item 3.** Let $X_n = \mathrm{Hom}(\mathbb{Z}/2, \mathbb{Z}/2^n)$, with the maps induced by the reductions $\mathbb{Z}/2^{n+1} \to \mathbb{Z}/2^n$, whose kernels are $\mathbb{Z}/2$. The trivial homomorphism in $X_0$ lifts through the tower by trivial homomorphisms. The identity of $\mathbb{Z}/2$ is another of its lifts to level $1$. A lift of the identity to $\mathbb{Z}/4$ would send $1$ to an element of order $2$ that is odd, and there is none: $2 \cdot 1 = 2 \cdot 3 = 2 \neq 0$ in $\mathbb{Z}/4$.

**Item 4.** Call an element *good* if it has a chain of $m$ successive lifts for every $m$. The element $v$ is good, because a lift to level $m$ comes with the elements below it. Every good $x$ has a good lift. Otherwise each of its finitely many lifts would have only chains of bounded length, with a common bound $M$, and $x$ would have no chain of $M + 1$ lifts. Choosing good lifts one after the other gives the sequence.

**Item 5.** Let $X_0$ be a point, and let $X_{n+1}$ be the set of the integers $m \ge n$, with the inclusions as maps. Every $X_n$ is nonempty, so the point has a lift to every level. A sequence of lifts would be one integer $m$ with $m \ge n$ for all $n$. $\square$
