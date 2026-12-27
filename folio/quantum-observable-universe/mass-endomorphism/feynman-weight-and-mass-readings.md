**Closed form of the weights.** At $z = q^3/(q^2+1)$ the Ocneanu weight of a two-row shape $\lambda = (\lambda_1, \lambda_2)$ equals $s_\lambda(1, q^2)/(1 + q^2)^n$, where $s_\lambda(1, q^2)$ is the Schur polynomial in two variables evaluated at $(1, q^2)$. Since

$$
  s_\lambda(1, q^2)
  = q^{2\lambda_2}\,\frac{q^{2(\lambda_1 - \lambda_2 + 1)} - 1}{q^2 - 1}
  = q^{\lambda_1 + \lambda_2}\,[\lambda_1 - \lambda_2 + 1]_q
$$

and $(1 + q^2)^n = q^n [2]_q^{\,n}$ with $\lambda_1 + \lambda_2 = n$, this gives

$$
  w_\lambda = \frac{[\lambda_1 - \lambda_2 + 1]_q}{[2]_q^{\,n}} = \frac{\dim_q(V_\lambda)}{\dim_q(V^{\otimes n})} ,
$$

the quantum dimension of the matching $\mathrm{SU}_q(2)$ irreducible divided by that of $V^{\otimes n}$. This matches the Schur–Weyl picture: $V^{\otimes n}$ splits into $V_\lambda \otimes S_\lambda$, with $V_\lambda$ nonzero only for shapes with at most two rows.

**Reading inside a quantum observable universe.** Take $(\mathbf{C}, A, \tau)$ a [quantum observable universe](#def:quantum-observable-universe) with $\mathbf{C} = \mathrm{Rep}(\mathrm{SU}_q(2))$ and $V$ the fundamental representation, and let $\varrho \colon \mathbf{1} \to A$ be a closed cycle with braid representative $\beta \in B_n$. By [categorical mass as Markov trace](#prop:categorical-mass-markov), the single-level categorical mass is the absolute value of the Markov trace of $\rho(\beta)$, read on the quotient by the radical of the trace pairing, so with [the Feynman–Markov identity](#prop:feynman-categorical-trace)

$$
  \mathfrak{m}(\varrho)\big|_{\text{single level}}
  = \bigl|\mathrm{tr}_M\bigl(\rho(\beta)\bigr)\bigr|
  = \bigl|\mathcal{A}_{\mathrm{eig}}\bigl(\rho(\beta)\bigr)\bigr| .
$$

The absolute value is needed, since $\mathrm{tr}_M(\rho(\beta))$ can be negative.

**Status.** Neither reading is formalised. The Lean behind [the Markov identification](#lem:feynman-markov-identification) and [the Feynman–Markov identity](#prop:feynman-categorical-trace) covers the trace identity, the vanishing of the three-row weights and the inverse-generator rule. It does not cover the quantum-dimension form of the weights, the setting in $\mathrm{Rep}(\mathrm{SU}_q(2))$, or the mass reading, which is why they are kept here.
