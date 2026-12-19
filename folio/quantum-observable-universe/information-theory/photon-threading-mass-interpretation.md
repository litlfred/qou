**Three computations of the same quantity.**

The mass $\mathfrak{m}_{\mathfrak{H}}$ has three candidate computations. The first two agree by [the rest energy of a braid class](#cor:braid-rest-energy); agreement of the third with them is [the photon-threading conjecture](#conj:photon-threading-mass), so what follows is conditional on it:

| Method | Domain | Computes $\mathfrak{m}_{\mathfrak{H}}$ as |
|--------|--------|------------------------------|
| Yekutieli MI | Analytic | $\lVert\mathrm{MI}\int_\Sigma(\nabla_A q, L \wedge F^+)\rVert$ |
| Ribbon trace | Algebraic | $\lVert\mathrm{tr}_{\mathrm{ribbon}}(\rho(\beta_{\mathfrak{H}}))\rVert \cdot (q-1)^2$ |
| Normal form of the threaded element | Computational | $(q-1)^2\,\mathrm{wt}(\gamma\,\beta_{\mathfrak{H}})$ |

The first represents the definition ([mass over $\mathbb{C}$](#ex:mass-identity-su2)). The second derives from the ribbon category structure ([rest energy of a braid class](#cor:braid-rest-energy)). The third is the content of the conjecture.

**Physical picture.**

The :refterm[photon]{#photon} $\gamma$ is the $B_3$-conjugacy class of $1 + \varphi_0\sigma_0 + \varphi_1\sigma_1 + \varphi_{01}\sigma_0\sigma_1^{-1}$, taken at that standard representative. It approaches the :refterm[hadron]{#hadron} $\mathfrak{H}$. To "measure" the hadron—to determine its mass—the photon must braid completely through $\mathfrak{H}$, moving from one side of the braid word to the other.

1. **Start.** The photon sits on strands $1, 2, 3$ of the hadron braid, before it: the threaded element is $\gamma\,\beta_{\mathfrak{H}} \in H_n$.
2. **Thread.** Braid relations and far-commutativity rearrange crossings without changing the element ([Gröbner--Shirshov energy](#thm:groebner-shirshov-energy)). The Hecke steps $\sigma_i^2 \to (q - q^{-1})\sigma_i + 1$ resolve each double crossing into a weighted single crossing plus the identity.
3. **End.** The reduction ends at the unique normal form $\gamma\,\beta_{\mathfrak{H}} = \sum_w c_w T_w$. The conjectured crossing energy is its weight $E_{\mathfrak{H}} = \sum_w c_w$, and mass--energy equivalence gives $\mathfrak{m}_{\mathfrak{H}} = E_{\mathfrak{H}} \cdot (q-1)^2$.

**Measurement mechanism.**

The photon couples to the gauge field ($F_A^+$) because it propagates as exceptional-divisor flux ([photon wavefront](#ex:photon-wavefront)). Multiplying it into $\beta_{\mathfrak{H}}$ creates double crossings wherever its letters meet those of $\beta_{\mathfrak{H}}$, and each one forces a Hecke reduction.

The **surface** $\Sigma$ in the Yekutieli integral $\mathrm{MI}\int_\Sigma$ spans the disc swept by the photon through the hadron. The vortex boundary $\partial\Sigma = \varrho$ bounds it. The interior of $\Sigma$ tracks the trajectory of $\gamma$ through $\beta_{\mathfrak{H}}$. The multiplicative integral accumulates the connection along this trajectory, providing the analytic counterpart to the algebraic Gröbner--Shirshov reduction.

**Path independence.**

The Gröbner--Shirshov basis is confluent via the Bergman diamond lemma, so every reduction order ends at the same normal form, and its weight does not depend on the order. The coefficients met along the way do depend on it, which is why the weight is read from the normal form and not summed along a path. This path independence is the algebraic form of the **gauge invariance** of the mass. The Yekutieli integral is independent of the choice of surface $\Sigma$ (for fixed $\partial\Sigma = \varrho$). The normal form of the threaded element is independent of the reduction path.

**Connection to the :refterm[speed of light]{#information-speed-of-light}.**

The conversion factor $(q-1)^2$ between crossing energy and mass is $1/c_q^2$:

$$
  \mathfrak{m}_{\mathfrak{H}} =  \frac{E_{\mathfrak{H}}}{c_q^2}
  =  (q-1)^2 \cdot E_{\mathfrak{H}}.
$$

The weight is counted in Skein units (spatial information). The factor $(q-1)^2 = (q\hbar_q)^2$ converts this to mass units (temporal information). It equals the square of the ratio of temporal to spatial coupling in the $q$-connection. The photon traverses the hadron at speed $c_q = 1/(q-1)$. The total traversal cost divided by $c_q^2$ is the mass.
