The idea is that at zero external momentum the photon on a closed surface has nowhere to propagate, so the part of the field that survives is the part the Maxwell operator annihilates. Those modes are the harmonic $1$-forms, Hodge theory counts them by the first Betti number, and spreading that count over the surface gives a density whose denominator is the area. Three steps make this precise, and a fourth evaluates it at genus $4$.

*Zero modes are harmonic $1$-forms.* The photon field is a $1$-form $A$ with curvature $F = dA$. In Lorenz gauge $d^{*}A = 0$, the field equation becomes $\Delta_1 A = (dd^{*} + d^{*}d)A = 0$. On a closed Riemannian surface, integrating by parts gives

$$
  \langle \Delta_1 A, A \rangle \;=\; \lVert dA \rVert^2 + \lVert d^{*}A \rVert^2 ,
$$

so $\Delta_1 A = 0$ holds exactly when $dA = 0$ and $d^{*}A = 0$. By Hodge's theorem the space of such forms is isomorphic to $H^1(M_g;\mathbb{R})$. For a closed orientable genus-$g$ surface, the cell structure with one vertex, $2g$ edges and one face has vanishing boundary maps, so this space has dimension $b_1 = 2g$.

*The zero modes contribute $b_1$ per unit area.* The heat kernel of $\Delta_1$ has trace $\mathrm{Tr}\, e^{-t\Delta_1} = \sum_k e^{-t\lambda_k}$ over the eigenvalues. Every nonzero eigenvalue is positive, so as $t \to \infty$ the trace tends to $\dim \ker \Delta_1 = b_1$: at long distances the zero modes are what remains. Distributed over the surface, they contribute $b_1/\mathrm{Area}$ per unit area. Reading this density as the infrared shift of $1/\alpha_{EM}$ is the standard heat-kernel zero-mode identification. That the archimedean evaluation of the aether state sum lands on this Hodge datum is the content of [archimedean functor uniqueness](#prop:archimedean-functor-uniqueness), which is conditional on the [dilogarithm limit conjecture](#conj:dilogarithm-archimedean-limit). Both inputs are hypotheses of the statement, and this step uses nothing else from physics. The two invariants $b_1$ and $\mathrm{Area}$ do not depend on them: the remaining steps compute those invariants unconditionally.

*The area comes from Gauss–Bonnet.* With constant curvature $K = -1$, Gauss–Bonnet $\int_{M_g} K\, dA = 2\pi\chi(M_g)$ and $\chi = 2 - 2g$ give $\mathrm{Area}(M_g) = -2\pi\chi = 4\pi(g-1)$.

*Evaluation.* Combining the two invariants,

$$
  \frac{b_1(M_g)}{\mathrm{Area}(M_g)} \;=\; \frac{2g}{4\pi(g-1)} ,
$$

and at the genus $g = 4$ of [Bring's surface](#def:brings-surface) this is $8/(12\pi) = 2/(3\pi)$. The genus appears in the numerator through the doubling $b_1 = 2g$ of the $g$ holomorphic differentials into real harmonic forms, and in the denominator through $g - 1 = 3$. $\square$
