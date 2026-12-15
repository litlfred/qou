The overlap $U_0 \cap U_1$ is the locus where the affine coordinate $z$ is invertible, so a point of it with values in an $S_0$-algebra $A$ is a unit $z \in A^\times$, and a chart transition is a map of these units. The scaling is $s(z) = q z$ and the swap is $\iota(z) = z^{-1}$. The generic point is $z = T$ in the Laurent ring $A = S_0[T, T^{-1}]$, and a transition is determined by what it does there.

**Step 1: the bar relation.** Apply $\iota$, then $s^k$, then $\iota$: $z \mapsto z^{-1} \mapsto q^k z^{-1} \mapsto q^{-k} z$. So $\iota\, s^k\, \iota = s^{-k}$, and $\iota^2 = 1$ because $(z^{-1})^{-1} = z$. Conjugation by the swap inverts the scaling. This one computation drives the rest.

**Step 2: $\langle s \rangle$ is normal.** Conjugating a power of $s$ by $s$ leaves it alone, and conjugating it by $\iota$ gives another power of $s$, by Step 1. Since the two generators normalise $\langle s \rangle$, so does the whole group $H = \langle s, \iota \rangle$ they generate.

**Step 3: every element is $s^k$ or $s^k \iota$.** These two shapes contain the generators and the identity, and they are closed under products and inverses: whenever an $\iota$ stands to the left of a power of $s$, Step 1 lets it pass to the right at the price of inverting that power, $\iota\, s^b = s^{-b}\, \iota$, and two adjacent swaps cancel. So $H = \langle s \rangle \langle \iota \rangle$.

**Step 4: the two subgroups meet trivially.** The subgroup $\langle \iota \rangle$ is $\{1, \iota\}$. If $\iota$ were a power $s^k$, then at the generic point $T^{-1} = q^k T$. The left side is the monomial in degree $-1$ with coefficient $1$, and the right side is the monomial in degree $1$ with coefficient $q^k$. They differ, because $-1 \neq 1$ and $S_0$ is not the zero ring. Hence $\langle s \rangle \cap \langle \iota \rangle = 1$.

Steps 2 to 4 are the three conditions for an internal semidirect product. Hence $H \cong \langle s \rangle \rtimes \langle \iota \rangle$, with $\iota$ acting by inversion, by Step 1.

**Step 5: not direct.** At $z = 1$, $s\iota(1) = q$ while $\iota s(1) = q^{-1}$. If $s$ and $\iota$ commuted, then $q = q^{-1}$, that is $q^2 = 1$. So when $q^2 \neq 1$ the action is non-trivial and the product is not direct.
