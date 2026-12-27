The idea is to write the form down. No decomposition into simple modules is needed, and so no condition on the ring or on the representation.

**The form on the symmetric square.** For item 1 put

$$
  B(xy, zw) \;=\; \omega(x, z)\,\omega(y, w) + \omega(x, w)\,\omega(y, z).
$$

The right side does not change when $x$ and $y$, or $z$ and $w$, are exchanged, so $B$ is well defined on $\mathrm{Sym}^2 V$. Exchanging $xy$ with $zw$ turns both arguments of two factors $\omega$ around in each term. This multiplies the term by $\varepsilon^2 = 1$, so $B$ is symmetric whether $\omega$ is symmetric or antisymmetric. Each $g \in \Gamma$ preserves $\omega$, hence $B$.

It remains to see that $B \neq 0$. Let $e_1, e_2$ be two members of a basis of $V$. As $V$ is self-dual by $\omega$, there are vectors $f_1, f_2$ such that $\omega(x, f_i)$ is the $i$-th coordinate of $x$. Then $B(e_1 e_2, f_1 f_2) = 1 \cdot 1 + 0 \cdot 0 = 1$. The two terms do not add up to $2$, so this works in characteristic $2$ as well.

**Rank two.** For item 2 take $\omega(x, y) = \det(x, y)$ in a basis $e_1, e_2$. An endomorphism $g$ multiplies it by $\det g = 1$, and it is antisymmetric. The linear form $f$ is $\omega(\,\cdot\,, y)$ for $y = f(e_1)\, e_2 - f(e_2)\, e_1$, so $V$ is self-dual by $\omega$, and item 1 applies. The products $e_1^2$, $e_1 e_2$, $e_2^2$ are a basis of $\mathrm{Sym}^2 V$.

**Trace-zero endomorphisms.** For item 3 take the trace form $B(x, y) = \operatorname{tr}(xy)$. It is symmetric, and conjugation by an automorphism preserves it; a scalar multiple of an automorphism gives the same conjugation. With $e_1, e_2$ as above, let $x$ be the endomorphism with $e_1 \mapsto e_2$ that kills the other basis vectors, and $y$ the one with $e_2 \mapsto e_1$. Both have trace $0$, and $xy$ is the projection to $e_2$, so $B(x, y) = 1$. The trace is a surjective linear form on a free module of rank $r^2$, and its kernel is free of rank $r^2 - 1$. $\square$
