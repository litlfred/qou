The idea is that $d_q$ is $d$ followed by a fixed rescaling of the output. The two projections split every morphism into $Y$ into a horizontal and a vertical part, so a morphism $D \colon X \to Y$ is known once both parts are known. Conditions (1) and (2) name both parts in terms of $d$ alone, which gives uniqueness at once; what has to be checked is that the explicit formula meets them, and that uses only that $\pi_V$ is idempotent.

**Uniqueness.** Let $D$ satisfy (1) and (2). Since $\pi_H + \pi_V = \mathrm{id}_Y$ and composition distributes over sums of morphisms,

$$
  D = \pi_H \circ D + \pi_V \circ D = q^{-1}\,\pi_H \circ d + \pi_V \circ d .
$$

The right-hand side does not mention $D$, so any two morphisms with (1) and (2) are equal. Substituting $\pi_H = \mathrm{id}_Y - \pi_V$ and collecting the multiples of $\pi_V \circ d$ turns it into $q^{-1}d + (1 - q^{-1})\,\pi_V \circ d = d_q$. This step does not use idempotency.

**The formula satisfies (1) and (2).** Idempotency $\pi_V^2 = \pi_V$ gives $\pi_H\pi_V = \pi_V - \pi_V^2 = 0$, so the horizontal projection kills the image of the vertical one. Applying the two projections to $d_q = q^{-1}d + (1 - q^{-1})\,\pi_V d$ and using that composition is $R$-bilinear,

$$
  \pi_V \circ d_q = q^{-1}\,\pi_V d + (1 - q^{-1})\,\pi_V^2 d = \pi_V d, \qquad
  \pi_H \circ d_q = q^{-1}\,\pi_H d + (1 - q^{-1})\,\pi_H\pi_V d = q^{-1}\,\pi_H d .
$$

These are (2) and (1). Together with uniqueness, $d_q$ is the one morphism with both properties; for the de Rham instance take $X = \Omega^k(A)$, $Y = \Omega^{k+1}(A)$ and $\pi_V$ a vertical projection.

**The contact case.** Take $\pi_V = \varTheta_A \wedge \iota_\xi$. All that the argument above needs is idempotency, and it follows from the hypotheses on $\iota_\xi$. The graded Leibniz rule on the $1$-form $\varTheta_A$ gives $\iota_\xi(\varTheta_A \wedge \beta) = \varTheta_A(\xi)\,\beta - \varTheta_A \wedge \iota_\xi\beta$; with $\beta = \iota_\xi\alpha$, the normalisation $\varTheta_A(\xi) = 1$ and $\iota_\xi^2 = 0$ this is $\iota_\xi(\pi_V\alpha) = \iota_\xi\alpha$, so $\pi_V(\pi_V\alpha) = \varTheta_A \wedge \iota_\xi\alpha = \pi_V\alpha$. $\square$

Expanding $T_q \circ d$ for $T_q = q^{-1}\pi_H + \pi_V$ gives $q^{-1}d + (1 - q^{-1})\,\pi_V \circ d$, so $d_q = T_q \circ d$: the operator $T_q$ leaves the vertical part of a form alone and multiplies the horizontal part by $q^{-1}$.

The conditions constrain the output of $d_q$, not its restriction to horizontal or vertical inputs. A description by inputs, that $d_q$ acts as $q^{-1}d$ on horizontal forms, would need $d$ to carry horizontal forms to horizontal forms, and the contact projection does not allow that: on $\mathbb{R}^3$ with $\varTheta = dz - y\,dx$ and $\xi = \partial_z$, the function $z$ is horizontal, yet $dz$ has vertical part $\varTheta \wedge \iota_\xi dz = \varTheta$, so $d_q z = q^{-1}dz + (1 - q^{-1})\varTheta \neq q^{-1}dz$ for $q \neq 1$.
