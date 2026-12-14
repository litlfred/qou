Let $\Sigma_4$ be [Bring's surface](#quantum-observable-universe:def:brings-surface), the genus-four Riemann surface whose group of conformal automorphisms is $S_5$. Let $\mathcal{A}$ be the ind-completion of the finite-dimensional type-one $U_q(\mathfrak{sl}_2)$-modules, with $q > 1$, so that $q$ is not a root of unity. Two facts come first.

- **The action exists.** Factorization homology is functorial for diffeomorphisms \cite{ben-zvi-brochier-jordan2018-integrating, ben-zvi-brochier-jordan2018-character-varieties}. An automorphism of finite order of a hyperbolic surface is not isotopic to the identity, so $S_5$ embeds in the mapping class group of $\Sigma_4$. It therefore acts on the category $\int_{\Sigma_4} \mathcal{A}$ by linear autoequivalences, and on the algebra $A_{\Sigma_4} = \mathrm{End}(\mathrm{Dist}_{\Sigma_4})$ of endomorphisms of its distinguished object (the quantum character variety) by algebra automorphisms. These are not braided autoequivalences: the integral over a closed surface has no disks left to braid.
- **It permutes no handles.** The quotient $\Sigma_4/S_5$ is a sphere ([the Riemann–Hurwitz count](#quantum-observable-universe:lem:brings-riemann-hurwitz)). Hence $H_1(\Sigma_4; \mathbb{Q})^{S_5} = H_1(\Sigma_4/S_5; \mathbb{Q}) = 0$. A permutation action on the eight handle generators of a gluing pattern would induce a permutation representation on $H_1$, and every permutation representation has a nonzero invariant vector. So no gluing pattern carries the $S_5$ action as a permutation of its handles: the action exists, but it is not visible on a presentation.

**Conjecture.** Let $c \in S_5$ be a $5$-cycle and $\zeta_5 = e^{2\pi i/5}$. There is a linear functional $\omega \colon A_{\Sigma_4} \to \mathbb{C}(q)$ with the following three properties.
1. It is invariant under $S_5$.
2. It is built from the categorical data alone, with no choice of handlebody filling.
3. For every simple closed curve $\gamma$ with Wilson loop $W_\gamma \in A_{\Sigma_4}$, the twisted averages
$$
T_k(\gamma) \;=\; \sum_{j=0}^{4} \zeta_5^{-jk}\, \omega\bigl(c^{j} \cdot W_\gamma\bigr), \qquad k \in \mathbb{Z}/5,
$$
have classical limits $q \to 1$ whose ratios are the $\zeta_5$ period ratios of Bring's surface.

**What is not known.** No functional with these properties is known. The obvious states, from a handlebody bounding $\Sigma_4$, break the $S_5$ symmetry. Any candidate $\omega$ must be named before anything is computed. Choosing among several candidates by comparing their $T_k$ with a target ratio would be a fit, not a test.
