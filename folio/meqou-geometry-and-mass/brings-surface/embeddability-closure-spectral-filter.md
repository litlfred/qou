The [embeddability closure](#thm:embeddability-closure) rests on how each generation move acts on the Seifert genus, together with a spectral filter at genus $4$.

*Hopf linking $\ell_H$ and Color-tube threading $\ell_c$* preserve each component's knot type and Seifert genus. The structures live in the total space and do not increase the genus of any individual component. 

*Skein crossing change $\sigma$* has no such control over the genus of $L_\pm$. For a skein triple $(L_+, L_-, L_0)$, Scharlemann–Thompson \cite{scharlemann-thompson1989} show that two of $\chi(L_+)$, $\chi(L_-)$, $\chi(L_0) - 1$ are equal and the third is no smaller, where $\chi$ is the largest Euler characteristic of a Seifert surface. The smoothing therefore never raises the genus past the larger of the two crossings:
$$
  g(L_0) \leq \max\{g(L_+), g(L_-)\}.
$$
The genera of $L_+$ and $L_-$ themselves can differ by more than one. The knot $6_2$ has genus $2$ and is undone by a single crossing change, and KnotInfo lists $13$-crossing knots of genus $5$ with unknotting number $1$. So one crossing change can leave the range $g \leq 4$ from any generator, which is why the [embeddability closure](#thm:embeddability-closure) does not admit arbitrary crossing changes. Here :refterm[Bring's surface]{#meqou-foundations:brings-surface} imposes a spectral filter: only knots with $g(K) \leq 4$ contribute to the physical state space. This is a condition on the genus of $K$, separate from the choice of a point at which $K$ is localized. The physical state space $V_{\mathrm{phys}} = \varinjlim V^{\otimes n}$ vanishes for descendants of genus $g \geq 5$ because the fibre functor $\tau$ cannot evaluate them.

This spectral filter acts directly at the level of the Skein resolution:
$$
  q  [L_+] - q^{-1} [L_-]
  = (\check{q} - \check{q}^{-1}) [L_0], \qquad \check{q}^2 = q.
$$
Terms with $g > 4$ lie in the kernel of the mass functional $\mathfrak{m}$. The physical mass receives contributions only from embeddable terms. Every knot in the standard dictionary has $g(K) \leq 4$. Skein descendants like $4_1$ typically exhibit lower genus than their parent generators.

*Localized knots and descent.* Every knot $K$ admits a :refterm[localized knot]{#meqou-foundations:localized-knot} structure $(\eta, K) \in \mathrm{Hom}(\emptystrand, A^{\mathrm{co}T}) \times \mathrm{Knot}$: the unit $\eta \colon \emptystrand \to A$ is coinvariant under $T$, so it is a point of the projective line, and the [definition](#meqou-foundations:def:localized-knot) sets no condition between the point and the knot type. In particular this holds for every knot covered by [the embeddability closure](#thm:embeddability-closure), whose genus is at most $4$, and any other point $c$ of the projective line may replace $\eta$. Because $c$ is a morphism of $\mathbf{C}$, its image under $\tau$ is defined, and any two such morphisms are related by the braiding of $\mathbf{C}$; read physically, every generated particle interacts with every other through the categorical braiding.
