For $\mathrm{SU}(2)$, the :refterm[weight decomposition]{#weight-decomposition} is constructed explicitly via torus averaging. The :refterm[maximal torus]{#maximal-torus} $T = \mathrm{U}(1)$ acts on the coordinate ring $A = \mathcal{O}(\mathrm{SU}(2))$ by left translation. On the matrix generators $\alpha, \beta, \bar\alpha, \bar\beta$, the action is diagonal, rescaling each generator by a phase.

For any integer weight $m \in \mathbb{Z}$, the isotypic projector is the Fourier integral:

$$
  e_m(f) = \frac{1}{2\pi}\int_0^{2\pi}
    e^{-im\theta_q}\,(t_{\theta_q} \cdot f)\,d\theta_q.
$$

The horizontal projector is $\pi_H = e_0$, while the vertical projector is $\pi_V = \sum_{m \neq 0} e_m$. The decomposition extends to the differential forms $\Omega^k(A)$ via the Leibniz rule. Complementarity $\pi_H + \pi_V = \mathrm{id}$ follows from Fourier completeness, and idempotency from the orthogonality of characters.
