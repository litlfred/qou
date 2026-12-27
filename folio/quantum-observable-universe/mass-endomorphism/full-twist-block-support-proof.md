**Idea.** The full twist is central, and on each block it is a single scalar $q^{2\kappa_\mu}$. A scalar $c$ fixes a vector exactly when $c - 1$ kills it, and at a generic $q$ the number $q^{2\kappa} - 1$ kills nothing unless $\kappa = 0$. So a fixed element must vanish on every block with $\kappa \neq 0$, and conversely anything supported on the blocks with $\kappa = 0$ is fixed.

**Step 1: the full twist is a scalar on each block.** On the seminormal module $S^\mu$ the Jucys–Murphy elements act diagonally on the tableau basis, and the full twist is their product, so it acts on $v_T$ by $q^{2c}$, where $c$ is the sum of the contents of the entries of $T$. That sum is the sum of the contents of all cells of $\mu$, which is $\kappa_\mu$ whatever the tableau \cite{murphy1992} \cite{mathas1999}. So $\Delta_n^2$ acts on $S^\mu$ as the scalar $q^{2\kappa_\mu}$ (proved in the corpus as the full-twist scalar theorem for seminormal modules).

**Step 2: a scalar fixes exactly what $c - 1$ kills.** For a scalar $c_\mu$ on each block, $c_\mu \Phi_\mu = \Phi_\mu$ is the same as $(c_\mu - 1)\Phi_\mu = 0$. If $c_\mu = 1$ this holds for every $\Phi_\mu$. If $c_\mu \neq 1$ and $c_\mu - 1$ is a non-zero-divisor, it holds only for $\Phi_\mu = 0$.

**Step 3: generic $q$.** With $c_\mu = q^{2\kappa_\mu}$: if $\kappa_\mu = 0$ then $c_\mu = 1$. If $\kappa_\mu \neq 0$ then $c_\mu - 1$ is invertible by hypothesis, so it is a non-zero-divisor, and it is not $0$ because $R$ is not the zero ring; hence $c_\mu \neq 1$. Step 2 then gives the equivalence.

**Step 4: two strands.** Suppose $\sigma^2\Phi = \Phi$. Since $\sigma^2 - 1 = h\sigma$, this says $h(\sigma\Phi) = 0$, so $\sigma\Phi = 0$ by the cancellation hypothesis. The element $\sigma$ is a unit with inverse $\sigma - h$, so $\Phi = (\sigma - h)\sigma\Phi = 0$. $\square$

The only inverses used are the units $q^{2k} - 1$, $k \neq 0$, that Hoefsmit's scalars already require. The two-strand statement assumes none: the inverse $\sigma - h$ of $\sigma$ comes from the quadratic relation.
