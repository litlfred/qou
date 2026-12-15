The idempotent $\pi_V$ splits every morphism into $Y$ into a vertical part $\pi_V \circ f$ and a horizontal part $\pi_H \circ f$, with $f = \pi_H \circ f + \pi_V \circ f$. The formula for $d_q$ adds to $q^{-1} d$ a correction $(1 - q^{-1})\,\pi_V \circ d$ that lives entirely in the vertical part. The correction is chosen to top the vertical part of $q^{-1} d$ back up to the vertical part of $d$, and, being vertical, it cannot disturb the horizontal part. Both claims rest on one fact: projecting twice onto the vertical part is the same as projecting once.

*(2) The vertical part is unchanged.* Applying $\pi_V$ to the formula and using $\pi_V \circ \pi_V = \pi_V$ on the correction term,
$$
  \pi_V \circ d_q = q^{-1}\, \pi_V \circ d + (1 - q^{-1})\, \pi_V \circ \pi_V \circ d = \bigl(q^{-1} + 1 - q^{-1}\bigr)\, \pi_V \circ d = \pi_V \circ d .
$$
The two scalar coefficients add to $1$ because idempotence lets the correction term land on the same morphism $\pi_V \circ d$ as the first term. Without idempotence the correction would contribute $(1 - q^{-1})\,\pi_V^2 \circ d$ instead, and the vertical part would be changed by $(1 - q^{-1})(\pi_V^2 - \pi_V) \circ d$.

*(1) The horizontal part is rescaled.* Since $\pi_H = \mathrm{id}_Y - \pi_V$, the horizontal part of $d_q$ is $d_q$ minus its vertical part, and by (2) that vertical part is $\pi_V \circ d$:
$$
  \pi_H \circ d_q = d_q - \pi_V \circ d = q^{-1} d + (1 - q^{-1})\, \pi_V \circ d - \pi_V \circ d = q^{-1}\bigl(d - \pi_V \circ d\bigr) = q^{-1}\, \pi_H \circ d .
$$
So the whole effect of the deformation is the factor $q^{-1}$ on the horizontal part; every step uses only composition, the $R$-module structure and addition in $\mathrm{Hom}(X, Y)$, which the $R$-linear preadditive structure provides.

*The de Rham instance.* With $X = \Omega^k(A)$, $Y = \Omega^{k+1}(A)$, $d$ the differential of the non-commutative de Rham complex and $\pi_V = \varTheta_A \wedge \iota_\xi$ the contact projection of the [categorical Reeb derivation](#def:categorical-reeb), the one fact the computations need, idempotence, follows from the three properties of $\iota_\xi$. The graded Leibniz rule on a $1$-form gives $\iota_\xi(\varTheta_A \wedge \beta) = \varTheta_A(\xi)\,\beta - \varTheta_A \wedge \iota_\xi\beta$. Take $\beta = \iota_\xi\alpha$: the normalisation $\varTheta_A(\xi) = 1$ keeps the first term as $\iota_\xi\alpha$ and $\iota_\xi^2 = 0$ kills the second, so $\iota_\xi(\pi_V\alpha) = \iota_\xi\alpha$ and hence $\pi_V(\pi_V\alpha) = \varTheta_A \wedge \iota_\xi\alpha = \pi_V\alpha$. The two computations then apply verbatim for each $k$. $\square$
