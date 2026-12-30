Let $\mathbf{C}$ be a braided monoidal category linear over a commutative ring $R$, with $R$-bilinear tensor product, let $Y$ be an object and let $c \in R$. A morphism $f \colon Y^{\otimes k} \to Z$ is *antisymmetric with scalar $c$* when $f \circ \beta_i = c\, f$ for each of the $k-1$ crossings $\beta_i$ of neighbouring factors. For a strand whose crossing with itself has the eigenvalues $q$ and $-q^{-1}$ one takes $c = -q^{-1}$. A *line* is an object $L$ with a dual for which $\mathrm{ev}_L \colon L^* \otimes L \to \emptystrand$ is an isomorphism.

1. The *exterior power* $\Lambda^k Y$ is the universal antisymmetric quotient: a morphism $\pi_k \colon Y^{\otimes k} \to \Lambda^k Y$, antisymmetric with scalar $c$, through which every antisymmetric morphism on $Y^{\otimes k}$ factors in exactly one way. No number is divided by.
2. The strand $Y$ has :defterm[degree]{#strand-degree} $k$ when $\Lambda^k Y$ is a line and every antisymmetric morphism on $Y^{\otimes (k+1)}$ is zero. The line $\det Y = \Lambda^k Y$ is its :defterm[determinant]{#strand-determinant}, and it is *trivial* when $\det Y \cong \emptystrand$.
3. The :defterm[type]{#force-type} of the force of $Y$ is the pair $(k, \det Y)$.

Degree, determinant and type are relative to the scalar $c$, which is part of the data.

Every degree $k \ge 1$ is allowed. Degree $0$ does not occur for a strand that is not zero: it would say that there is no nonzero morphism out of $Y$. The degree says nothing about the size of a coupling.
