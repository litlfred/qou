The deformed derivative $d_q$ is a combination of $d$ and its vertical part $\pi_V d$. Squaring it produces cross terms, and only $d^2 = 0$ is available to remove them. The argument below shows which terms survive, so that the failure of $d_q^2 = 0$ is located in a single expression, $\pi_V d\alpha$; the two vanishing cases and the reduction on $\xi$-invariant horizontal forms then follow.

**The expansion.** Write $a = q^{-1}$ and $b = 1 - q^{-1}$, so $d_q = a\,d + b\,\pi_V d$. Since $a$ and $b$ are scalars,

$$
  d_q^2\alpha = a^2\, d(d\alpha) + ab\, d(\pi_V d\alpha) + ab\, \pi_V d(d\alpha) + b^2\, \pi_V d(\pi_V d\alpha).
$$

The first and third terms contain $d\circ d$ and vanish because $d^2 = 0$ in the non-commutative de Rham complex. Using $a + b = 1$ in the remaining two,

$$
  d_q^2\alpha = (1 - q^{-1})\bigl(q^{-1}\, d\beta + (1 - q^{-1})\, \pi_V d\beta\bigr), \qquad \beta = \pi_V d\alpha .
$$

So $d_q^2$ is controlled by the vertical part $\beta$ of $d\alpha$, the part of $d\alpha$ along the contact form $\varTheta_A$, and by the deformation factor $1 - q^{-1}$.

**The two vanishing cases.** If $q = 1$ the factor $1 - q^{-1}$ is zero, $d_q = d$, and $d_q^2 = d^2 = 0$. If $\beta = 0$, both surviving terms vanish whatever $q$ is. For the second paragraph of the statement, recall that $\pi_V$ is the [contact projection](#def:categorical-reeb) $\varTheta_A \wedge \iota_\xi$ onto the vertical summand of $\Omega^k(A) = \Omega^k_H(A) \oplus \varTheta_A \wedge \Omega^{k-1}_H(A)$: it is the identity on $\varTheta_A \wedge \Omega^{k-1}_H(A)$ because $\varTheta_A(\xi) = 1$, and zero on horizontal forms because $\iota_\xi$ kills them. For a horizontal form $\alpha$, Cartan's formula $\mathcal{L}_\xi = \iota_\xi d + d\,\iota_\xi$ gives $\iota_\xi d\alpha = \mathcal{L}_\xi\alpha = [\xi, \alpha]$, so

$$
  \beta = \pi_V d\alpha = \varTheta_A \wedge [\xi, \alpha].
$$

This is where the Lie derivative enters: on horizontal forms the obstruction is a function of $[\xi, \alpha]$ alone, and $[\xi, \alpha] = 0$ forces $d_q^2\alpha = 0$.

**$\xi$-invariant horizontal forms.** Let $\alpha$ be horizontal with $[\xi, \alpha] = 0$. Then $\pi_V d\alpha = 0$ by the display above, so $d_q\alpha = q^{-1} d\alpha$. The form $d\alpha$ is again horizontal, since $\iota_\xi d\alpha = 0$, and again $\xi$-invariant, since $\mathcal{L}_\xi$ commutes with $d$. Applying the same reasoning to $d\alpha$ gives $d_q^2\alpha = q^{-2} d^2\alpha = 0$. This is the last sentence of the statement.

**Relation to the curvature conjecture and to Lean.** The expansion leaves $d_q^2\alpha$ as two terms in $\beta$. Combining them into the single curvature term $q^{-1}(1 - q^{-1})\,\omega_V \wedge_q [\xi, \alpha]$, and showing that $d_q^2\alpha \neq 0$ when $q \neq 1$ and $[\xi, \alpha] \neq 0$, would need a formula for $d\beta$ and $\pi_V d\beta$ in terms of $\omega_V$; that is the content of the [curvature conjecture](#conj:categorical-dq-squared-curvature) and is not used here. The Lean theorem `QOU.CategoricalDqSquared.categorical_dq_squared` proves the expansion for every form $\alpha$ over any commutative ring, from $d^2 = 0$ alone, and `categorical_dq_squared_vanishes` proves both vanishing cases, $q = 1$ and $\pi_V d\alpha = 0$. $\square$
