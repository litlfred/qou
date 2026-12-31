*In the spectral coordinates of the Briggs--Klein chart at an exceptional divisor $E_i$, the norm of the multiplicative integral of the connection--curvature pair $(\nabla_A q, L \wedge F^+)$ over $E_i$ is the symmetric $q$-dilogarithm:*

$$
  \bigl\lVert
  \mathrm{MI}\!\!\int_{E_i}
  \bigl(\nabla_A q, L \wedge F^+\bigr)
  \bigr\rVert
  =
  \int_0^{z_i} \frac{\ln_q(1+t)}{t}\, dt
  =
  -\mathrm{Li}_2^q(-z_i).
$$

*Here $\mathrm{Li}_2^q(z) = \sum_{n \ge 1} z^n/(n\,[n]_q)$ with the symmetric $q$-integer $[n]_q$. The series converges for $|z| < q$; for other $z_i > -1$ both sides are meant by analytic continuation. The algebraic chart relation itself imposes no restriction on the domain of $z_i$. This is not the product $\Phi_q(z) = \prod_{k\ge1}(1-q^{-k}z)^{-1}$; see the [disambiguation](#def:quantum-dilogarithm-disambiguation).*

The second equality is proved, by termwise integration of the series $\ln_q(1+t) = \sum_{n \ge 1} (-1)^{n+1} t^n/[n]_q$ for $|t| < q$. The first equality, the evaluation of the multiplicative integral in the chart, is the open part. The statement concerns the multiplicative integral of $(\nabla_A q, L \wedge F^+)$ and not the mass: the [mass](#def:mass-identity) is the framing-corrected braid trace divided by $[2]^{c(\hat\beta)}$, whose loop-integral form is the [archimedean realisation](#rem:mass-identity-C), so no part of it is computed here.
