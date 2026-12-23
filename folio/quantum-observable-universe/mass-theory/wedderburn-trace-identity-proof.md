**Idea.** A trace cannot tell apart the diagonal idempotents of one matrix block, so on each block it is a multiple of the matrix trace. Evaluating at the identity counts each multiple $d_\lambda$ times. For the Markov trace the multiples are Schur polynomials in two letters, and for these the sum can also be computed directly, one cell at a time.

**(1) A trace on a split algebra.** Let $E^\lambda_{kl}$ be the matrix units of block $\lambda$, moved into $H_n$ by the isomorphism. From $E_{kl} = E_{k1}E_{1l}$ and $\tau(xy) = \tau(yx)$ we get
$$
  \tau(E^\lambda_{kl}) = \tau(E^\lambda_{1l}E^\lambda_{k1}) = \delta_{kl}\,\tau(E^\lambda_{11}) .
$$
Put $y_\lambda = \tau(E^\lambda_{11})$. An element $x$ is the sum of its matrix entries times the matrix units, so only the diagonal entries survive and $\tau(x) = \sum_\lambda y_\lambda \chi^\lambda(x)$. At $x = \mathbf{1}$ the character $\chi^\lambda(\mathbf{1})$ is $d_\lambda$, hence $\sum_\lambda d_\lambda y_\lambda = \tau(\mathbf{1}) = 1$. Nothing was divided, so $R$ can be any commutative ring.

**(2) The weights of the Markov trace.** When $[1]_q, \dots, [n]_q$ are units, the algebra [splits](#prop:hecke-separable-quantum-integers), with one block for each $\lambda \vdash n$ and a basis of $V_\lambda$ indexed by the standard tableaux of shape $\lambda$, on which the Jucys–Murphy elements act by the contents. So $d_\lambda = f^\lambda$. Over $\mathbb{C}$, for $q$ not a root of unity, the weights $s_\lambda(q, q^{-1})/[2]_q^{\,n}$ are part of the theorem on the [Jones–Markov trace](#thm:jones-markov-trace). The general case follows from this one. Let $A = \mathbb{Z}[t^{\pm 1}, [k]_t^{-1} : k \le \max(n, 2)]$. The algebra, the splitting and the trace at $z = t^3/(t^2+1)$ are all defined over $A$, since $1 + t^2 = t\,[2]_t$ is a unit there. Sending $t$ to a transcendental number embeds $A$ in $\mathbb{C}$, so $y_\lambda = s_\lambda(t, t^{-1})/[2]_t^{\,n}$ holds in $A$; sending $t$ to $q$ maps $A$ to $R$ and carries the formula to $H_n(R, q)$. Two things are used in the last step.

* The characters over $A$ map to the characters over $R$. The diagonal matrix unit of a tableau $T$ is, up to a unit factor, the product of factors $\tilde L_k - q^c[c]_q$ over a list of pairs $(k, c)$ that separates the contents of $T$ from those of the other tableaux, so it maps to the diagonal matrix unit of $T$. A character takes the value $1$ or $0$ on these and vanishes on the other matrix units.
* The trace over $A$ maps to the Markov trace over $R$, because the three defining properties determine a trace by induction on $n$: every element of $H_{n+1}$ is a combination of elements $x$ and $x\sigma_n y$ with $x, y \in H_n$.

**(3) The sum, without a condition on roots of unity.** Let $x, y$ be elements of any commutative ring. The claim is
$$
  \sum_{\lambda \vdash n} f^\lambda\, s_\lambda(x, y) = (x + y)^n ,
$$
and it is proved by induction on $n$. The case $n = 0$ is $1 = 1$. Two facts carry the step.

* Removing the largest entry of a standard tableau of shape $\lambda$ removes a corner cell, so $f^\lambda = \sum_\nu f^\nu$ over the diagrams $\nu$ obtained from $\lambda$ by removing one cell.
* Adding one cell to $\nu$ in all possible ways gives $\sum_\lambda s_\lambda(x, y) = (x+y)\, s_\nu(x, y)$. A diagram with three rows contributes $0$, because a column of length three cannot be filled strictly with two letters. For $\nu = (a, b)$ we have $s_\nu = (xy)^b h_{a-b}$ with $h_d = \sum_{i=0}^{d} x^{d-i}y^i$, and the claim is the recursion $h_{d+1} + xy\,h_{d-1} = (x+y)\,h_d$ (for $a = b$ only the first row can grow, and $h_1 = x + y$).

Insert the first fact into the sum for $n + 1$ and exchange the order: pairs ($\lambda$, removable cell) are the same as pairs ($\nu$, addable cell). The second fact then turns the inner sum into $(x+y)\,s_\nu(x, y)$, so the sum for $n+1$ is $(x+y)$ times the sum for $n$.

At $(x, y) = (q, q^{-1})$ the right side is $[2]_q^{\,n}$. Dividing by it, which needs only that $[2]_q$ is invertible, gives $\sum_\lambda f^\lambda y_\lambda(q) = 1$.

**These are not the Plancherel weights.** At $q = 1$ the weights are $y_\lambda = s_\lambda(1,1)/2^n$; for $n = 2$ they are $y_{(2)} = 3/4$ and $y_{(1,1)} = 1/4$. The Plancherel weights $d_\lambda/n!$ belong to the normalised regular trace of $\mathbb{C}[S_n]$, which is the Markov trace at $z = 0$. For it, (1) is the count $\sum_\lambda d_\lambda^2 = n!$. $\square$
