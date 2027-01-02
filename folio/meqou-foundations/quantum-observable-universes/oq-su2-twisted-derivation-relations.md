*Let $R$ be a commutative ring, $q, u \in R^\times$, and let $A = \mathcal{O}_q(\mathrm{SU}(2))$ be the coordinate algebra of the [quantum gauge group](#def:quantum-gauge-group), with counit $\varepsilon$ and diagonal character $\chi_u \colon (\alpha, \beta, \gamma, \delta) \mapsto (u, 0, 0, u^{-1})$. Let $\varphi \colon A \to R$ be an $R$-linear map with*

$$
  \varphi(xy) = \varphi(x)\,\chi_u(y) + \varepsilon(x)\,\varphi(y) \qquad (x, y \in A).
$$

*Then $\varphi(1) = 0$, $\varphi(\delta) = -u^{-1}\varphi(\alpha)$, and $(1 - qu)\,\varphi(\beta) = 0 = (1 - qu)\,\varphi(\gamma)$.*

A left-invariant vector field of a covariant differential calculus on $A$ has the form $(\mathrm{id} \otimes \varphi)\Delta$ for a functional $\varphi$ with this twisted Leibniz rule, and the twist must be a character. When $q^2 - 1$ is a unit every character is some $\chi_u$ ([the maximal torus](#prop:quantum-gauge-group-maximal-torus)), so the lemma covers every twist. If $R$ is an integral domain, it follows that a twisted derivation that does not vanish on $\beta$ or $\gamma$ has twist $u = q^{-1}$, the point whose two-sided action is the Haar modular automorphism.
