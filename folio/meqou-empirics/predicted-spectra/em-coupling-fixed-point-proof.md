A fixed-point equation of the form $1/\alpha = (\text{polynomial in } \alpha)$ has the unknown on both sides, which makes it hard to read off its solutions. Multiplying through by $\alpha$ removes the reciprocal and turns it into a single polynomial equation, whose roots can then be studied by the usual algebraic means. The proof is this one step, together with a check that nothing is lost or gained in taking it.

The hypothesis of the theorem is the normalization hypothesis: at $(q, \alpha)$ the coupling is positive and satisfies

$$
  \frac{1}{\alpha} \;=\; T + \alpha H \bigl(1 - h^2 \alpha\bigr),
$$

where the constant term $T = q\,[9]_q[10]_q + 2/(3\pi)$ is the tree inverse coupling of the [electromagnetic coupling projection](#meqou-standard-model:prop:em-coupling-projection) plus the [photon zero-mode shift](#conj:photon-ir-zero-mode-bring) of Bring's surface, and $H\,(1 - h^2\alpha)$ with $H = [2]_q/(8\pi)$ is the self-energy normalization. That this normalization is exact at order $\alpha^2$, as the archimedean image of a class in $B_3(\mathbb{C})$, is an open hypothesis; the theorem assumes it and does not derive it.

Because $\alpha > 0$, multiplying both sides by $\alpha$ is reversible. It gives $1 = T\alpha + H\alpha^2 - h^2 H \alpha^3$, and moving every term to one side,

$$
  P(\alpha) \;=\; -h^2 H\,\alpha^3 + H\,\alpha^2 + T\,\alpha - 1 \;=\; 0 .
$$

Conversely, a nonzero root of $P$ satisfies the fixed-point equation, by dividing $P(\alpha) = 0$ by $\alpha$. The two descriptions therefore pick out the same nonzero couplings, so the cubic loses no information about the fixed point.

The cubic has at most three roots, and its constant term $-1$ excludes $\alpha = 0$. Which positive root is the physical coupling is not decided by this algebra. For $h = 0$ the cubic term drops out and $P$ is a quadratic. The same step works over any field containing $T$, $H$ and $h$, since the one property of $\alpha$ it uses is that $\alpha$ is invertible. $\square$
