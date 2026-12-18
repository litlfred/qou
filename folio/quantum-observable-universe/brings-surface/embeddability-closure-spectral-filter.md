The [embeddability closure](#thm:embeddability-closure) rests on how each generation move acts on the Seifert genus, together with a spectral filter at genus $4$.

*Hopf linking $\ell_H$ and Color-tube threading $\ell_c$* preserve each component's knot type and Seifert genus. The structures live in the total space and do not increase the genus of any individual component. 

*Skein crossing change $\sigma$* alters the Seifert genus by at most $\pm 1$:
$$
  |g(L_+) - g(L_-)| \leq 1, \qquad
  g(L_0) \leq \max\{g(L_+), g(L_-)\}.
$$
While a crossing change might produce a knot of genus $5$, :refterm[Bring's surface]{#brings-surface} imposes a spectral filter: only knots with $g(K) \leq 4$ admit :refterm[localized knot]{#localized-knot} structures. The physical state space $V_{\mathrm{phys}} = \varinjlim V^{\otimes n}$ vanishes for $g = 5$ descendants because the fibre functor $\tau$ cannot evaluate them.

This spectral filter acts directly at the level of the Skein resolution:
$$
  q  [L_+] - q^{-1} [L_-]
  = (q^{1/2} - q^{-1/2}) [L_0].
$$
Terms with $g > 4$ lie in the kernel of the mass functional $\mathfrak{m}$. The physical mass receives contributions only from embeddable terms. Every knot in the standard dictionary has $g(K) \leq 4$. Skein descendants like $4_1$ typically exhibit lower genus than their parent generators.

*Localized knots and descent.* Suppose that every knot of Seifert genus at most $4$ admits a :refterm[localized knot]{#localized-knot} structure; this is the spectral filter above, taken as a hypothesis; its proof is pending. Then every knot $K$ covered by [the embeddability closure](#thm:embeddability-closure) admits a localized knot structure $(c, K) \in \mathrm{Hom}(\mathbf{1}, A^{\mathrm{co}T}) \times \mathrm{Knot}$ at some point $c$. Because $c$ is a morphism of $\mathbf{C}$, its image under $\tau$ is defined, and any two such morphisms are related by the braiding of $\mathbf{C}$; read physically, every generated particle interacts with every other through the categorical braiding.
