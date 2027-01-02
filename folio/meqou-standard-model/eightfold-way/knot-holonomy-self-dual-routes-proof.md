The idea is to write the form down. No decomposition into simple modules is needed, and so no condition on the ring or on the representation.

**The form on the symmetric square.** For item 1 put

$$
  B(xy, zw) \;=\; \omega(x, z)\,\omega(y, w) + \omega(x, w)\,\omega(y, z).
$$

The right side does not change when $x$ and $y$, or $z$ and $w$, are exchanged, so $B$ is well defined on $\mathrm{Sym}^2 V$. Exchanging $xy$ with $zw$ turns both arguments of two factors $\omega$ around in each term. This multiplies the term by $\varepsilon^2 = 1$, so $B$ is symmetric whether $\omega$ is symmetric or antisymmetric. Each $g \in \Gamma$ preserves $\omega$, hence $B$.

It remains to see that $B \neq 0$. Let $e_1, e_2$ be two members of a basis of $V$. As $V$ is self-dual by $\omega$, there are vectors $f_1, f_2$ such that $\omega(x, f_i)$ is the $i$-th coordinate of $x$. Then $B(e_1 e_2, f_1 f_2) = 1 \cdot 1 + 0 \cdot 0 = 1$. The two terms do not add up to $2$, so this works in characteristic $2$ as well.

**Rank two.** For item 2 take $\omega(x, y) = \det(x, y)$ in a basis $e_1, e_2$. An endomorphism $g$ multiplies it by $\det g = 1$, and it is antisymmetric. The linear form $f$ is $\omega(\,\cdot\,, y)$ for $y = f(e_1)\, e_2 - f(e_2)\, e_1$, so $V$ is self-dual by $\omega$, and item 1 applies. The products $e_1^2$, $e_1 e_2$, $e_2^2$ are a basis of $\mathrm{Sym}^2 V$.

**Trace-zero endomorphisms.** For item 3 take the trace form $B(x, y) = \operatorname{tr}(xy)$. It is symmetric, and conjugation by an automorphism preserves it; a scalar multiple of an automorphism gives the same conjugation. With $e_1, e_2$ as above, let $x$ be the endomorphism with $e_1 \mapsto e_2$ that kills the other basis vectors, and $y$ the one with $e_2 \mapsto e_1$. Both have trace $0$, and $xy$ is the projection to $e_2$, so $B(x, y) = 1$. For the rank, let $e_{ij}$ be the endomorphism that sends the $j$-th basis vector to the $i$-th and kills the others. The $r^2 - r$ endomorphisms $e_{ij}$ with $i \neq j$ and the $r - 1$ differences $e_{ii} - e_{11}$ with $i \neq 1$ are a basis of the trace-zero endomorphisms.

**Twists.** For item 4 let $B$ be an invariant bilinear form on $\chi \otimes \mathrm{Sym}^2 V$. Write $u$ for the action of $g$ on $\mathrm{Sym}^2 V$ and $c = \chi(g)$, so that $c^2 B(us, ut) = B(s, t)$ for all $s, t$. First, $u - 1$ is nilpotent. Indeed, on $V \otimes V$ the operator $g \otimes g - 1$ is the sum of $(g - 1) \otimes g$ and $1 \otimes (g - 1)$. These are nilpotent and commute, so their sum is nilpotent, and $\mathrm{Sym}^2 V$ is a quotient of $V \otimes V$.

Now put $n = u - 1$. We show that $B(n^i s, n^j t) = 0$ for all $i, j \ge 0$ and all $s, t$, by descending induction on $i + j$. When $i + j$ is large, one of $n^i$ and $n^j$ is $0$. For smaller $i + j$ write $s' = n^i s$ and $t' = n^j t$. The invariance and $u = 1 + n$ give
$$
  B(s', t') = c^2 B(us', ut') = c^2 \bigl( B(s', t') + B(n s', t') + B(s', n t') + B(n s', n t') \bigr),
$$
and the last three terms vanish by the induction hypothesis. So $(c^2 - 1) B(s', t') = 0$, and $B(s', t') = 0$ because $c^2 - 1$ is not a zero divisor. The case $i = j = 0$ is $B = 0$.

For the determinant, let $r = 2$ and let $h$ be an endomorphism of $V$. In the basis $e_1^2$, $e_1 e_2$, $e_2^2$ a direct expansion gives $\det(\mathrm{Sym}^2 h) = (\det h)^3$, which is $1$ for the action of $\Gamma$. The scalar $\chi(h)$ on a module of rank $3$ contributes $\chi(h)^3$. $\square$
