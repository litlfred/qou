Each item asks what a relation leaves free when every quantity in it is rescaled, and in each case the relation is homogeneous in a way that pins the rescaling down.

**Item 1.** Rescaling the mass, length and time units by $(\mu, \lambda, \theta)$ multiplies $\hbar = ML^2T^{-1}$ by $\mu\lambda^2\theta^{-1}$ and $c = LT^{-1}$ by $\lambda\theta^{-1}$. In exponent form both weights must vanish: $l - t = 0$ gives $t = l$, and then $m + 2l - l = 0$ gives $m = -l$. One integer parameter is left, so one $\mathbb G_m$ survives; it scales a length by $\lambda$ and an energy, of weight $(1, 2, -2)$, by $\lambda^{-l}\lambda^{2l}\lambda^{-2l} = \lambda^{-1}$.

**Item 2.** The braid relation is homogeneous of degree three, so the rescaled relation holds exactly when $\lambda_0^2\lambda_1 = \lambda_0\lambda_1^2$, that is $\lambda_0\lambda_1(\lambda_0 - \lambda_1) = 0$. Since $\lambda_0\lambda_1$ is a unit, $\lambda_0 = \lambda_1$. The abelianisation of the braid group is $\mathbb Z$, which is why only one scaling can survive.

**Item 3.** The Hecke relation is not homogeneous: its constant term $1$ has degree zero. Expanding $(\lambda\sigma)^2 = \lambda^2\sigma^2 = \lambda^2 h\sigma + \lambda^2$ and comparing with $h'\lambda\sigma + 1$ leaves $(\lambda^2 - 1)\cdot 1 = (\lambda h' - \lambda^2 h)\sigma$. If $1$ and $\sigma$ are independent both coefficients vanish, so $\lambda^2 = 1$; at $\lambda = -1$ the $\sigma$-coefficient reads $-h' - h = 0$, so $h' = -h$. The rescaled generator $-\sigma$ has eigenvalues $-q$ and $q^{-1}$, and $(-q) - (-q)^{-1} = -(q - q^{-1}) = -h$, so the sign acts on the parameter as $q \mapsto -q$.

**Item 4.** From $q\hbar_q = q - 1$ and $qq^{-1} = 1$ we get $P = q + q^{-1} - 2 = q^{-1}(q-1)^2 = q\hbar_q^2$. With $\tau_q\hbar_q = 1$ this gives $\tau_q^2P = q\,(\tau_q\hbar_q)^2 = q$.

All four items are checked in Lean over an arbitrary commutative ring, item 1 by integer arithmetic and items 2 to 4 by ring identities with no division ([`no_free_scale_statement`](#prop:no-free-scale)). $\square$
