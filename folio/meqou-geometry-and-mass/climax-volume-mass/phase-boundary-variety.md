*Work in the real realisation $R = \mathbb{R}$. Fix a finite set $\Lambda$ of partitions (for instance all $\lambda \vdash k$ with $2 \leq k \leq N$), and let $Q \subseteq \mathbb{R}$ be an open set of aether deformation parameters on which every denominator $[k]_q! \cdot d_\lambda(q)$, $\lambda \in \Lambda$, is nonzero, so that each shadow price $y_\lambda = u_\lambda$ is a real rational function without poles on $Q$ ([shadow-price continuity](#prop:shadow-price-continuity)). For $\lambda_1 \neq \lambda_2$ in $\Lambda$ with $y_{\lambda_1}^2 \not\equiv y_{\lambda_2}^2$ (not equal as rational functions), the locus*

$$
  \mathcal{B}_{\lambda_1, \lambda_2}
  \;:=\;
  \{q \in Q : |y_{\lambda_1}(q)| = |y_{\lambda_2}(q)|\}
$$

*is the zero set in $Q$ of the nonzero rational function $y_{\lambda_1}^2 - y_{\lambda_2}^2$, hence a finite, **Zariski-closed** subset of $Q$ of codimension $1$. The **phase-boundary variety** is*

$$
  \mathcal{B}
  \;:=\;
  \bigcup_{\substack{\lambda_1 \neq \lambda_2 \\ y_{\lambda_1}^2 \not\equiv y_{\lambda_2}^2}}
    \mathcal{B}_{\lambda_1, \lambda_2}
  \;\cup\;
  \bigcup_{\lambda :\, u_\lambda \not\equiv 0}
    \{q \in Q : u_\lambda(q) = 0\}.
$$

*Pairs with $y_{\lambda_1}^2 \equiv y_{\lambda_2}^2$ are tied at every $q$, and shadow prices with $u_\lambda \equiv 0$, such as those of the one-dimensional representations $(k)$ and $(1^k)$, vanish at every $q$; neither marks a boundary, so both are left out. Then $\mathcal{B}$ is a finite subset of $Q$; in particular it is Zariski-closed and has Lebesgue measure zero.*
