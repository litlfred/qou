The deformed derivative $d_q$ is a combination of $d$ and its vertical part $\pi_V d$. Squaring it produces cross terms, and only $d^2 = 0$ is available to remove them. The argument below shows which terms survive, so that the failure of $d_q^2 = 0$ is located in a single expression, $\pi_V d\alpha$, and it proves the two vanishing cases of the statement. The closed curvature formula of the statement is a further identification that is not derived here.

**The expansion.** Write $a = q^{-1}$ and $b = 1 - q^{-1}$, so $d_q = a\,d + b\,\pi_V d$. Since $a$ and $b$ are scalars,

$$
  d_q^2\alpha = a^2\, d(d\alpha) + ab\, d(\pi_V d\alpha) + ab\, \pi_V d(d\alpha) + b^2\, \pi_V d(\pi_V d\alpha).
$$

The first and third terms contain $d\circ d$ and vanish because $d^2 = 0$ in the non-commutative de Rham complex. Using $a + b = 1$ in the remaining two,

$$
  d_q^2\alpha = (1 - q^{-1})\bigl(q^{-1}\, d\beta + (1 - q^{-1})\, \pi_V d\beta\bigr), \qquad \beta = \pi_V d\alpha .
$$

So $d_q^2$ is controlled by the vertical part $\beta$ of $d\alpha$, the part of $d\alpha$ along the contact form $\varTheta_A$, and by the deformation factor $1 - q^{-1}$.

**The two vanishing cases.** If $q = 1$ the factor $1 - q^{-1}$ is zero, $d_q = d$, and $d_q^2 = d^2 = 0$. If $\beta = 0$, both surviving terms vanish whatever $q$ is. In the Reeb decomposition $\Omega^k(A) = \Omega^k_H(A) \oplus \varTheta_A \wedge \Omega^{k-1}_H(A)$ the vertical projection is $\pi_V = \varTheta_A \wedge \iota_\xi$, because $\varTheta_A(\xi) = 1$ and $\iota_\xi$ kills horizontal forms. For a horizontal form $\alpha$, Cartan's formula $\mathcal{L}_\xi = \iota_\xi d + d\,\iota_\xi$ gives $\iota_\xi d\alpha = \mathcal{L}_\xi\alpha = [\xi, \alpha]$, so

$$
  \beta = \pi_V d\alpha = \varTheta_A \wedge [\xi, \alpha].
$$

This is where the Lie derivative of the statement enters: on horizontal forms the obstruction is a function of $[\xi, \alpha]$ alone, and $[\xi, \alpha] = 0$ forces $d_q^2\alpha = 0$.

**$\xi$-invariant horizontal forms.** Let $\alpha$ be horizontal with $[\xi, \alpha] = 0$. Then $\pi_V d\alpha = 0$ by the display above, so $d_q\alpha = q^{-1} d\alpha$. The form $d\alpha$ is again horizontal, since $\iota_\xi d\alpha = 0$, and again $\xi$-invariant, since $\mathcal{L}_\xi$ commutes with $d$. Applying the same reasoning to $d\alpha$ gives $d_q^2\alpha = q^{-2} d^2\alpha = 0$. This is the last sentence of the statement.

**What remains conditional.** The statement's closed form $d_q^2\alpha = q^{-1}(1 - q^{-1})\,\omega_V \wedge_q [\xi, \alpha]$ needs the two surviving terms above to combine into a single curvature term. That requires a formula for $d\beta$ and for $\pi_V d\beta$ in terms of the curvature $\omega_V$ of the weight decomposition, and it is not derived here. The converse direction of the equivalence, that $d_q^2\alpha = 0$ with $q \neq 1$ forces $[\xi, \alpha] = 0$, further needs $\omega_V \wedge_q (\cdot)$ to be injective, which is not shown. The Lean theorem `QOU.categorical_dq_squared` in the core library proves only the case $q = 1$; the sibling file of this block treats the obstruction as the product $q^{-1}(1 - q^{-1})\cdot[\xi, \alpha]$ in an integral domain and proves the equivalence for that scalar model, so it assumes the closed form rather than deriving it. $\square$
