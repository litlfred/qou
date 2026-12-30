*Let $R$ be a nonzero commutative ring and $A$ a ring with central elements $e_\lambda$, indexed by a finite set $\Lambda$, that are idempotent ($e_\lambda^2 = e_\lambda$) and pairwise orthogonal ($e_\lambda e_\mu = 0$ for $\lambda \neq \mu$). Give each block an additive character $\chi_\lambda(w) = \tau_\lambda(e_\lambda w)$ with values in $R$, and weights $y_\lambda \in R$, and let*

$$
  t(w) \;=\; \sum_{\lambda \in \Lambda} y_\lambda\, \chi_\lambda(w).
$$

*Call a block **silent** when $y_\lambda = 0$ and **live** when $y_\lambda$ is a non-zero-divisor, and call $x$ **inaudible** when $t(xz) = 0$ for every $z \in A$. Then:*

1. *$t(e_\mu w) = y_\mu\,\chi_\mu(w)$: the trace hears a block only through its own weight;*
2. *every element $e_\mu x$ of a silent block is inaudible;*
3. *if block $\mu$ is live and its character form is non-degenerate (if $\chi_\mu(xz) = 0$ for all $z$ then $e_\mu x = 0$), every inaudible $x$ has $e_\mu x = 0$;*
4. *if every block is silent or live with non-degenerate character form and $\sum_\lambda e_\lambda = 1$, then $x$ is inaudible exactly when $e_\lambda x = 0$ for every live $\lambda$. The live blocks are the audible blocks;*
5. *so for $x$ inaudible and $\mu$ live, $\chi_\mu(w + x) = \chi_\mu(w)$. A condition on the live block characters, such as the [confinement](#def:confined-particle) constraints $\chi_\lambda \ge 0$ on the live blocks, is a condition on the class of $w$ modulo the inaudible elements.*

**Proof.** Everything follows from one observation: multiplying by $e_\mu$ wipes out every other block. In $t(e_\mu w) = \sum_\lambda y_\lambda \tau_\lambda(e_\lambda e_\mu w)$ the terms with $\lambda \neq \mu$ vanish by orthogonality, and $e_\mu^2 = e_\mu$ leaves $y_\mu \tau_\mu(e_\mu w)$, which is item 1. A silent block has $y_\mu = 0$, so item 1 applied to $w = xz$ gives $t(e_\mu x z) = 0$, which is item 2.

Item 3 runs the same observation backwards. Test an inaudible $x$ against the elements $e_\mu z$ of block $\mu$. Since $e_\mu$ is central, $x e_\mu z = e_\mu x z$, so item 1 gives $0 = t(x e_\mu z) = y_\mu\, \chi_\mu(xz)$. A live weight is a non-zero-divisor, so $\chi_\mu(xz) = 0$ for every $z$, and non-degeneracy gives $e_\mu x = 0$.

For item 4, one direction is item 3. For the other, write $xz = \sum_\lambda e_\lambda xz$ using $\sum_\lambda e_\lambda = 1$. Each term of $t(xz)$ then lies in a single block: on a live block $e_\lambda x = 0$ kills it, and on a silent block the weight does. For item 5, take $z = 1$ in the computation of item 3: it gives $\chi_\mu(x) = 0$ for a live $\mu$, with no condition on the character form, so $\chi_\mu(w + x) = \chi_\mu(w)$. $\square$

The weighted form of $t$ is the block decomposition of [the Markov trace](#meqou-foundations:thm:jones-markov-trace) on the Hecke algebra at generic $q$ \cite{wenzl1988, goodman-delaharpe-jones1989}: a block with at most two rows has a unit as its weight, a block with three or more rows has weight $0$, and an element is inaudible exactly when it acts as zero on every block with at most two rows. Each block is a full matrix algebra, whose trace form is non-degenerate. At the two-row Markov parameter used in [endpoint confinement and two-photon selection](#prop:gamma-gamma-endpoint-selection), the weights on $H_3(q)$ are $y^{(3)} = \bigl((q^4 + 1)/(q^2 + 1)^2,\; q^2/(q^2 + 1)^2,\; 0\bigr)$. So $(3)$ and $(2,1)$ are live wherever $q^4 + 1$ and $q$ are non-zero-divisors, and $(1,1,1)$ is silent. The silent block is the line of the $q$-antisymmetriser, which [the photons cannot hear](#prop:photons-cannot-hear-tl-kernel), and the audible quotient is $\mathrm{TL}_3$. The reading-3 integer program, least crossings subject to $\chi_\lambda \ge 0$ on every live block, therefore sees a candidate only through its audible class: two words that differ by an inaudible element are confined together or not at all.
