Let $A$ be a Hopf algebra over a commutative ring $R$ with counit $\varepsilon$ and antipode $S$, and let $\xi \colon A \to A$ be an $R$-linear map that is left-invariant, $\Delta \circ \xi = (\mathrm{id} \otimes \xi) \circ \Delta$, such as the :refterm[categorical Reeb generator]{#categorical-reeb} of a torus action. Write one-forms as sums $\sum a\,db$ and let $\iota_\xi(a\,db) = a\,\xi(b)$.

1. For every $y \in A$ with $\Delta(y) = \sum y_{(1)} \otimes y_{(2)}$, the invariant form
$$
  \varTheta_y = \sum S(y_{(1)})\,dy_{(2)}
  \qquad\text{satisfies}\qquad
  \iota_\xi \varTheta_y = \varepsilon(\xi(y)) \cdot 1 .
$$
2. So if $\varepsilon(\xi(y)) = 1$ for some $y \in A$, there is a one-form $\varTheta_A$ with $\varTheta_A(\xi) = 1$.
3. If $\xi = 0$ and $A \neq 0$, no one-form satisfies $\varTheta_A(\xi) = 1$.

The condition in item 2 says that the torus acts non-trivially, with a weight that is a unit. On $\mathcal{O}(\mathrm{SU}(2))$, with $\xi$ scaled so that the matrix entry $\alpha$ has weight one, $y = \alpha$ satisfies it, and $\varTheta_\alpha$ is the Maurer–Cartan form dual to $\xi$. The trivial universe $A = R$ falls under item 3: it has no torus direction, and no Reeb form.
