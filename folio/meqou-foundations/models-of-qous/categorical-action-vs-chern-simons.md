The classical Chern–Simons action \cite{witten1989}

$$
  S_{\mathrm{CS}}[A_{\mathrm{cl}}]
  =
  \frac{k}{4\pi}\!\int_M \mathrm{Tr}\!\left(
    A_{\mathrm{cl}} \wedge dA_{\mathrm{cl}}
    + \tfrac{2}{3}\, A_{\mathrm{cl}} \wedge A_{\mathrm{cl}} \wedge A_{\mathrm{cl}}
  \right)
$$

and the :refterm[categorical action]{#categorical-action} $\mathfrak{S} = \mathrm{tr}(\Phi)$ share a common skeleton. Both are scalar functionals built by tracing an internal morphism. (Here $A_{\mathrm{cl}}$ is a $\mathfrak{g}$-valued connection $1$-form on a $3$-manifold $M$, distinct from the QOU observable object $A \in \mathbf{C}$.) They diverge in their encoding of integration and trace:

| | Chern–Simons | Categorical |
|---|---|---|
| Domain | $3$-manifold $M$ | rigid monoidal $(\mathbf{C}, A, \tau)$ |
| Integration | $\int_M \{-\}$ | $\mathrm{ev}_A \circ (\mathrm{id}_{A^\vee} \otimes \{-\}) \circ \mathrm{coev}_A$ |
| Trace | Lie-algebra $\mathrm{Tr}_{\mathfrak{g}}$ | categorical (rigid) trace on $A$ |
| Dynamics | explicit $A_{\mathrm{cl}} \wedge dA_{\mathrm{cl}} + \tfrac{2}{3} A_{\mathrm{cl}}^{\wedge 3}$ | packaged inside $\Phi \in \mathrm{End}_{\mathbf{C}}(A)$ |

In the archimedean limit, the trace becomes $\int_M \{-\}\,\mathrm{dvol}$. The rigid loop closure $\mathrm{ev}_A \circ \{-\} \circ \mathrm{coev}_A$ yields spacetime integration without an independently postulated volume form. The rigid structure supplies it. The perturbative expansion $A_{\mathrm{cl}} = A_{\mathrm{cl}}^{(0)} + \mathcal{A}$ around a flat connection corresponds to fixing a background :refterm[categorical connection]{#categorical-connection} and expanding $\Phi_q = \mathcal{D}_\nabla^2 + \cdots$ in fluctuations.

The bulk categorical action does not recover classical Chern–Simons. In the archimedean reading the gravity summand of $\mathfrak{S}_q = \mathrm{tr}(\mathcal{L}_q) + \mathrm{tr}(q \cdot R_{\int})$, which is added and not produced by $\mathrm{tr}(\mathcal{L}_q)$, has an Einstein–Hilbert reading (named choice :refterm[N28]{#named-choice-n28}), and the state coupling is of Dirac type. The traced square $\mathrm{tr}(\mathcal{D}_\nabla^2)$ is linear in the curvature, and $\mathfrak{S}_q$ has no term quadratic in it. A term of Yang–Mills type appears in the coefficient $a_4$ of the spectral action of the finite spectral triple ([completeness theorem](#thm:generic-qou-completeness), item 5). Classical Chern–Simons enters the framework separately as a geometric knot invariant for non-hyperbolic torus knots.
