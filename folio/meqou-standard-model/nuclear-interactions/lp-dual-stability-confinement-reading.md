Specialising [LP-dual stability](#meqou-geometry-and-mass:prop:lp-dual-stability) to the six-channel $H_3(q)$ bilinear Gram matrix $G_{ij} = \mathrm{tr}_M(b_i b_j)$ at the :refterm[aether]{#meqou-annexes:aether} with canonical Markov parameter $z = q^3/(q^2+1)$ distinguishes what follows from linear-programming duality from properties of $G(q)$ itself:

- **Radical quotient and shadow-price conditioning.** Because the three-row Ocneanu weight vanishes ($y_{(1^3)} = 0$) at $z = q^3/(q^2+1)$, $G(q)$ has rank $5$ and signature $(4, 1, 1)$ for every $q > 0$, with one-dimensional radical $\ker G(q) = \mathrm{span}\{(1, -q^{-1}, -q^{-1}, q^{-2}, q^{-2}, -q^{-3})\}$, negative eigenvalue $\lambda_{\min}(G(q)) = -(q^4+q^2+1)/(q^2+1)^2$ ($\approx -0.7527$ at $q_0$), three-fold positive eigenvalue $+(q^4+q^2+1)/(q^2+1)^2$, and Perron eigenvalue $\lambda_{\max}(G(q)) = (q^8+q^6+2q^4+q^2+1)/(q^2+1)$ ($\approx 4.2303$ at $q_0$). On the full six-dimensional normal-form space the condition number is infinite ($\det G = 0$). Passing to the five-dimensional Temperley--Lieb quotient $H_3(q)/\ker G$ gives the finite quotient condition number

$$
  \kappa_{\mathrm{quot}}(G(q))
  \;=\;
  \frac{\lambda_{\max}(G(q))}{\min_{\lambda \neq 0} |\lambda(G(q))|}
  \;=\;
  \frac{(q^2+1)(q^8+q^6+2q^4+q^2+1)}{q^4+q^2+1}
  \;\approx\; 5.6202 \quad (q = q_0).
$$

  Linear-programming duality alone does not bound dual shadow prices $|y_i^*|$ by $\kappa_{\mathrm{quot}}(G)\,\|t\|$; any norm bound on $y^*$ requires an explicit conditioning bound on the optimal active basis.
- **Sub-braid positivity versus normal-form demand.** Under $z = q^3/(q^2+1)$, the channel vector $Gx$ is strictly positive in all six channels, and hence :refterm[LP-stable]{#meqou-geometry-and-mass:lp-stable}, for every $q > 0$ on the individual quark crossings $\sigma_0$ and $\sigma_0^{-1} = \sigma_0 - \hbar_\times$, on the single Borromean unit $\sigma_0\sigma_1^{-1}$, and on the Hopf link $\sigma_0^2$, as well as on both nine-crossing confined nucleons at $q_0$ ([table](#tbl:lp-dual-stability-table-data)), where $\hbar_\times = q - q^{-1}$. Specifically,

$$
  G(q)\cdot(\sigma_0\sigma_1^{-1})
  \;=\;
  \Bigl(
    \frac{q^2}{(q^2+1)^2},\;
    \frac{q^4+1}{q(q^2+1)^2},\;
    \frac{q^3}{q^2+1},\;
    \frac{q^6}{(q^2+1)^2},\;
    \frac{q^4+1}{q^2+1},\;
    \frac{q^3(q^4+1)}{(q^2+1)^2}
  \Bigr)
  \;>\; 0 \qquad (\forall\,q > 0).
$$

  Consequently, the inequality $Gx \geq 0$ alone does not separate the complete three-fold Borromean braid $\mathcal{B}_3 = (\sigma_0\sigma_1^{-1})^3$ from its single sub-unit $\sigma_0\sigma_1^{-1}$. What separates elementary negative-crossing words from positive-cone points is normal-form sign ($x_{\min}(\sigma_0^{-1}) = x_{\min}(\sigma_0\sigma_1^{-1}) = -\hbar_\times \approx -0.2091 < 0$, violating $x \geq 0$) together with the topological Brunnian linking condition on three strands.

Because $\lambda_{\min}(G(q_0)) \approx -0.7527 < 0$ and $\ker G(q_0) \neq \{0\}$ ([Frobenius Gram matrix](#meqou-geometry-and-mass:prop:frobenius-gram-matrix)), an unconstrained quadratic or trace minimisation over $\mathbb{R}^6$ degenerates along the radical and negative-eigenvalue directions; restricting to non-negative coordinates $x \geq 0$ or to realizable three-strand braids removes that degeneracy.
