When the sums $s_2, \dots, s_{n+1}$ are units the Hecke algebra [splits](#meqou-foundations:prop:hecke-separable-quantum-integers) into blocks $\mathrm{End}_R(V_\lambda)$, one for each Young diagram with $n+1$ boxes. Everything follows from one fact about the trace at $z = q^3/(q^2+1)$. By [the determinant of the trace form](#meqou-geometry-and-mass:prop:markov-trace-gram-determinant) it is $\tau(x) = \tau_0(Px)$, where $\tau_0$ is the coefficient of $1$ in the standard basis, whose form is perfect, and $P$ is a central element. On the block $\lambda$ it acts by the product of the scalars $1 + z\,q^{c}[c]_q$ over the contents $c$ of the cells. At this $z$ the factor of $c \geq -2$ is $s_{c+2}/s_2$, with $s_0 = 0$. So the scalar is $0$ if $\lambda$ has three or more rows, and a product of fractions $s_{c+2}/s_2$ with $-1 \leq c \leq n$ if it has at most two. So the trace sees nothing of the first kind of block and, where the $s_k$ are units, everything of the second.

Throughout, $\Phi \colon H_{n+1}(q) \to TL_{n+1}(q + q^{-1})$ is the surjection $\sigma_i \mapsto q - e_i$. By [the theorem identifying the radical with the Temperley–Lieb kernel](#meqou-geometry-and-mass:thm:hecke-radical-is-tl-kernel), and its proof, $\ker\Phi$ is the radical under the condition of item 2.

*Item 1.* An element $a$ is in the radical exactly when $Pa = 0$, because $\tau(ab) = \tau_0(Pa\,b)$ and the form of $\tau_0$ is perfect. On a block with at most two rows $P$ is a scalar that is not a zero divisor, so $Pa = 0$ forces $a$ to act as zero there. Conversely, if $a$ acts as zero on all blocks with at most two rows, then so does $Pa$. It also acts as zero on the others, where $P$ is $0$. So $Pa = 0$.

*Item 2.* This is the isomorphism of the cited theorem, induced by $\Phi$.

*Item 3.* The kernel of $\Phi$ lies in the radical, by [the Jones–Markov theorem](#meqou-foundations:thm:jones-markov-trace), so $\tau$ vanishes on it; this needs only that $q$ and $q + q^{-1}$ are units. Since $\Phi$ is surjective, $\tau$ descends in exactly one way, and it stays symmetric because $\tau$ is. For non-degeneracy, let $\tau(\Phi(x)\,y) = 0$ for all $y$. Then $\tau(xb) = 0$ for all $b$, so $x$ is in the radical, which is $\ker\Phi$ under the condition of item 2, and $\Phi(x) = 0$.

*Item 4.* Uniqueness of $a$ is non-degeneracy. For existence, let $f$ be a linear functional on $TL_{n+1}(q + q^{-1})$. The functional $f \circ \Phi$ on $H_{n+1}(q)$ is $\tau_0(a\,\cdot\,)$ for some $a$, because the form of $\tau_0$ is perfect. It remains to write $a = Pb$, for then

$$
  f(\Phi(y)) \;=\; \tau_0(Pb\,y) \;=\; \tau(by) \;=\; \tau(\Phi(b)\,\Phi(y)) .
$$

The element $b$ is found block by block.

- *Three or more rows.* Let $e$ be the element that acts as the identity on these blocks and as zero on the others. It is in the radical by item 1, so $\Phi(e) = 0$. Hence $\tau_0(ae\,y) = f(\Phi(ey)) = 0$ for all $y$, and $ae = 0$. Therefore $a$ acts as zero on these blocks, and $b$ can be taken to do the same.
- *At most two rows.* Here $P$ is a product of fractions $s_{c+2}/s_2$ with $c + 2 \leq n + 2$, which are units. So $b$ can be taken to act as $P^{-1}a$.

The splitting says that there is exactly one $b$ in $H_{n+1}(q)$ with these actions, and that $Pb = a$. $\square$
