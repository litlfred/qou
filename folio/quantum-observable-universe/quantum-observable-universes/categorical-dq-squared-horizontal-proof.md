The deformation only acts through the vertical part of $d\alpha$, and that part is found by contracting $d\alpha$ with $\xi$. On a horizontal form this contraction is the Lie derivative, because the other term of Cartan's formula contains $\iota_\xi\alpha = 0$. Everything else follows from this one observation.

**The vertical part.** By definition $[\xi, \alpha] = \iota_\xi d\alpha + d(\iota_\xi\alpha)$, and the second term is zero. So $\iota_\xi d\alpha = [\xi, \alpha]$, and wedging with $\varTheta_A$ gives $\pi_V d\alpha = \varTheta_A \wedge [\xi, \alpha]$. Therefore

$$
  d_q\alpha = q^{-1} d\alpha + (1 - q^{-1})\,\varTheta_A \wedge [\xi, \alpha].
$$

**Invariant forms.** Suppose $[\xi, \alpha] = 0$. The formula just found gives $d_q\alpha = q^{-1} d\alpha$, and $\iota_\xi d\alpha = [\xi, \alpha] = 0$ says that $d\alpha$ is horizontal. The Lie derivative commutes with $d$: since $d^2 = 0$, both $[\xi, d\alpha]$ and $d[\xi, \alpha]$ are equal to $d\,\iota_\xi d\alpha$. Hence $[\xi, d\alpha] = d[\xi, \alpha] = 0$, so $d\alpha$ is $\xi$-invariant as well.

**Vanishing.** If $q = 1$, the coefficient $1 - q^{-1}$ is zero, $d_q = d$, and $d^2 = 0$. If $[\xi, \alpha] = 0$, then $d_q\alpha = q^{-1} d\alpha$, and applying $d_q$ once more gives a combination of $d(d\alpha)$ and $\pi_V d(d\alpha)$, both zero. $\square$
