**Definition 2.1.5.** Let $B$ be a weak deformation of $A$ with respect to $A$. Denote the multiplication of $A$ by $\cdot$, and of $B$ by $\star$. We call, for $a_1, a_2 \in A$,

$$
\pi_\iota(a_1, a_2) := q\Bigl(\tfrac{1}{\lambda}\bigl(\iota(a_1)\star\iota(a_2) - \iota(a_2)\star(a_1)\bigr)\Bigr) \in A
$$

the *first order* or *weak deformation data* of $B$. We may also say that $\pi_\iota$ *weakly integrates* to $\star$.

> **Erratum E2.5.** "with respect to $A$" should be "with respect to $\mathcal{A}$" (the basis of [Definition 2.1.4](#def:weak-deformation)), and the second product is printed $\iota(a_2)\star(a_1)$; it is $\iota(a_2)\star\iota(a_1)$.

> **Erratum E2.6 (settled).** Since a weak deformation need not be flat, $B$ may have $\lambda$-torsion, and then $\frac1\lambda(\dots)$ is determined only up to elements $c$ with $\lambda c = 0$, whose image $q(c)$ need not vanish. For example, $B = k[[\lambda]]\oplus k$ with $\lambda$ acting by $0$ on the second summand, $A = k\times k$, $a_1 = (1,0)$, $a_2 = (0,1)$, $\iota(a_1) = (1,0)$, $\iota(a_2) = (0,1)$ satisfies the three conditions of 2.1.4, is commutative, and $0 = \lambda\cdot 0 = \lambda\cdot(0,1)$ gives the two values $0$ and $a_2$ for $\pi_\iota(a_1, a_1)$. So $\pi_\iota$ is well defined when $B$ has no $\lambda$-torsion (or, more weakly, when $\lambda c = 0$ implies $c \in \lambda B$). The weak deformations used later ([Proposition 6.2.9](#prop:weak-deformation-family)) should be checked against this. **Settled 2026-11-29 (delegated by the author):** Definition 2.1.5 is read with the hypothesis that $B$ has no $\lambda$-torsion (or, more weakly, that $\lambda c = 0$ implies $c\in\lambda B$), so that $\pi_\iota$ is well defined. Later uses are read under the same hypothesis.
