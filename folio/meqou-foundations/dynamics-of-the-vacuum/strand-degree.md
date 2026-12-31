Let $\mathbf{C}$ be a :refterm[braided monoidal category]{#meqou-annexes:braided-monoidal-category} linear over a commutative ring $R$, with $R$-bilinear tensor product; let $Y$ be an object and let $c \in R$. A morphism $f \colon Y^{\otimes k} \to Z$ is *antisymmetric with scalar $c$* when $f \circ \beta_i = c\, f$ for each of the $k-1$ crossings $\beta_i$ of neighbouring factors. When the self-crossing $\beta_{Y,Y}$ has eigenvalues $u$ and $-u^{-1}$ for a unit $u \in R^{\times}$, one takes $c = -u^{-1}$. A *line* is an object $L$ with a [dual](#def:rigid-monoidal-category) for which the evaluation $\mathrm{ev}_L \colon L^* \otimes L \to \emptystrand$ is an isomorphism.

1. The *exterior power* $\Lambda^k Y$ is the universal antisymmetric quotient: a morphism $\pi_k \colon Y^{\otimes k} \to \Lambda^k Y$, antisymmetric with scalar $c$, through which every antisymmetric morphism on $Y^{\otimes k}$ factors uniquely. No integer is inverted.
2. The strand $Y$ has :defterm[degree]{#strand-degree} $k$ when $\Lambda^k Y$ is a line and every antisymmetric morphism on $Y^{\otimes (k+1)}$ is zero. The line $\det Y = \Lambda^k Y$ is its :defterm[determinant]{#strand-determinant}, and it is *trivial* when $\det Y \cong \emptystrand$.
3. The :defterm[type]{#force-type} of the :refterm[force]{#strand-force} of $Y$ is the pair $(k, \det Y)$.

Degree, determinant, and type are relative to the scalar $c$, which is part of the data.

Every degree $k \ge 1$ is allowed. Degree $0$ does not occur for a nonzero strand, since it would force every morphism out of $Y$ to vanish. The degree records only the exterior termination order and imposes no restriction on the strength of a coupling.
