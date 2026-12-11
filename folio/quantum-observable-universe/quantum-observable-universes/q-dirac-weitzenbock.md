In the setting of [the square of $d_q$ with a varying parameter](#prop:dq-square-varying-parameter), let $\delta$ be an endomorphism of the forms with $\delta \circ \delta = 0$, a codifferential; as for the [odd Dirac operator](#def:odd-dirac-operator), no adjointness or inner product is assumed. Put
$$
  \mathcal{D}^q = d_q + \delta, \qquad \Delta^q = d_q \circ \delta + \delta \circ d_q, \qquad F^q = d_q \circ d_q .
$$
1. **Weitzenböck form.** The square of $\mathcal{D}^q$ is the Laplacian plus the curvature:
$$
  \mathcal{D}^q \circ \mathcal{D}^q = \Delta^q + F^q, \qquad F^q = T_q \circ \bigl( (1 - \hat q^{-1})\, d \circ \pi_V \circ d + \ell \circ \pi_H \circ d \bigr).
$$
2. **Grading.** Let $\gamma$ be a grading of the forms, an endomorphism with which $d_q$ and $\delta$ anticommute (for instance $\gamma = (-1)^k$ on $\Omega^k$). Then $\mathcal{D}^q$ anticommutes with $\gamma$, and the curvature $F^q$ commutes with it.
3. **Flat case.** $F^q = 0$, and so $\mathcal{D}^q \circ \mathcal{D}^q = \Delta^q$, when $q$ is constant and $(1 - q^{-1})\, d \circ \pi_V \circ d = 0$; in particular at $q = 1$, where $\mathcal{D}^q = d + \delta$ and its square is the Hodge Laplacian of [the odd Dirac operator](#thm:odd-dirac-square-laplacian).

This is the shape of the Weitzenböck and Lichnerowicz formulas, $D^2 = \nabla^*\nabla + \text{curvature}$ (Lichnerowicz \cite{lichnerowicz1963}): the square of the Dirac operator is a Laplacian plus a term of order zero in the derivatives of the section. Here the curvature is explicit and has two sources. The first, $(1 - \hat q^{-1})\,d \circ \pi_V \circ d$, is the failure of the splitting to commute with $d$, weighted by the backward $q$-step; the second, $\ell \circ \pi_H \circ d$, is the gradient of the parameter. For a graded-central parameter $\ell$ is multiplication by $-\hat q^{-2}\,d\hat q$. Unlike the classical formula, $F^q$ raises the degree by two, so the square of $\mathcal{D}^q$ no longer preserves degree: its degree-zero part is $\Delta^q$ and its degree-two part is $F^q$. The [categorical Lichnerowicz conjecture](#conj:categorical-lichnerowicz) concerns the degree-zero Dirac operator $\mathcal{D}_\nabla$ and an independently defined scalar curvature, which this proposition does not touch.
