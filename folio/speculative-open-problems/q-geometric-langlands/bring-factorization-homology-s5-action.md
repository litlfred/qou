Let $\Sigma_4$ be [Bring's surface](#meqou-foundations:def:brings-surface), the genus-four Riemann surface whose group of conformal automorphisms is $S_5$. Let $\mathcal{A}$ be the ind-completion of the finite-dimensional type-one $U_q(\mathfrak{sl}_2)$-modules, with $q > 1$, so that $q$ is not a root of unity. Two facts come first.

- **The action exists.** Factorization homology is functorial for diffeomorphisms \cite{ben-zvi-brochier-jordan2018-integrating, ben-zvi-brochier-jordan2018-character-varieties}. An automorphism of finite order of a hyperbolic surface is not isotopic to the identity, so $S_5$ embeds in the mapping class group of $\Sigma_4$. It therefore acts on the category $\int_{\Sigma_4} \mathcal{A}$ by linear autoequivalences, and on the algebra $A_{\Sigma_4} = \mathrm{End}(\mathrm{Dist}_{\Sigma_4})$ of endomorphisms of its distinguished object (the quantum character variety) by algebra automorphisms. These are not braided autoequivalences: the integral over a closed surface has no disks left to braid.
- **It permutes no handles.** The quotient $\Sigma_4/S_5$ is a sphere ([the Riemann–Hurwitz count](#meqou-geometry-and-mass:lem:brings-riemann-hurwitz)). Hence $H_1(\Sigma_4; \mathbb{Q})^{S_5} = H_1(\Sigma_4/S_5; \mathbb{Q}) = 0$. A permutation action on the eight handle generators of a gluing pattern would induce a permutation representation on $H_1$, and every permutation representation has a nonzero invariant vector. So no gluing pattern carries the $S_5$ action as a permutation of its handles: the action exists, but it is not visible on a presentation.

**Conjecture.** Let $c \in S_5$ be a $5$-cycle and $\zeta_5 = e^{2\pi i/5}$. There is a family of linear functionals $\omega_k \colon A_{\Sigma_4} \to \mathbb{C}(q)$, $k \in \mathbb{Z}/5$, not all zero, with the following three properties.
1. It is twisted by the cycle: $\omega_k(c \cdot x) = \zeta_5^{k}\, \omega_k(x)$ for every $x \in A_{\Sigma_4}$ and every $k$.
2. It is built from the categorical data alone, with no choice of handlebody filling.
3. For every simple closed curve $\gamma$ with Wilson loop $W_\gamma \in A_{\Sigma_4}$, the values $\omega_k(W_\gamma)$ have classical limits $q \to 1$ whose ratios are the $\zeta_5$ period ratios of Bring's surface.

**Why the family is twisted.** A single functional $\omega$ that is invariant under $S_5$ cannot do this. Its twisted averages
$$
T_k(\gamma) \;=\; \sum_{j=0}^{4} \zeta_5^{-jk}\, \omega\bigl(c^{j} \cdot W_\gamma\bigr)
$$
equal $(1 + w + w^2 + w^3 + w^4)\,\omega(W_\gamma)$ with $w = \zeta_5^{-k}$. That sum is zero for $k \not\equiv 0 \pmod 5$, so every twisted average vanishes for every curve and every $q$ (Lean `twisted_average_eq_zero`). Conversely, the twisted averages of any functional satisfy property 1 (`twisted_average_cycle`), so a functional that is not invariant under $c$ gives a family of this kind. The action of $S_5$ enters through the cycle and through property 2, not through invariance of each $\omega_k$.

**What is not known.** No family with these properties is known. The obvious states, from a handlebody bounding $\Sigma_4$, break the $S_5$ symmetry. Any candidate family must be named before anything is computed. Choosing among several candidates by comparing their $T_k$ with a target ratio would be a fit, not a test.
