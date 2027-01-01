Let $\mathbf{C}$ be a :refterm[braided monoidal category]{#meqou-annexes:braided-monoidal-category} linear over a commutative ring $R$, and let $Y$ be an object. Write $M = T_{Y,Y} = \beta_{Y,Y}^2 \colon Y \otimes Y \to Y \otimes Y$ for the [double braiding](#def:strand-force) of $Y$ with itself, one full turn of the strand around itself. The strand $Y$ is :defterm[elementary]{#elementary-strand} when

1. its only endomorphisms are scalars: every morphism $Y \to Y$ is $r \cdot \mathrm{id}_Y$ for some $r \in R$;
2. $M$ has infinite order: $M^n \neq \mathrm{id}_{Y \otimes Y}$ for every $n \ge 1$.

The strand may be a [line](#def:strand-degree), which represents an abelian charge. In that case $M$ acts as a scalar, and condition 2 states that this scalar is not a root of unity whenever the [vacuum ring](#cor:vacuum-ring) satisfies $\mathrm{End}(\varnothing) = R$ and $R$ acts faithfully.
