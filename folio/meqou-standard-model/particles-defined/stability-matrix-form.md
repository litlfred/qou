Let $x \in H_n(q)$.

1. *Any reduced words will do.* $x$ is :refterm[LP-stable]{#lp-stable} if and only if $\mathrm{tr}_M(\sigma_{i_1} \cdots \sigma_{i_k} \, x) \geq 0$ for every reduced word $s_{i_1} \cdots s_{i_k}$ in $S_n$.
2. *Matrix form.* Write $x = \sum_{w \in S_n} x_w \, T_w$ and let $\mathrm{G}_{vw} = \mathrm{tr}_M(T_v T_w)$ be the Gram matrix of the Markov trace on the standard basis. Then $x$ is LP-stable if and only if $\mathrm{G}\,(x_w)_w \geq 0$ in every coordinate.

<!-- chart-declaration: this statement is the chart of LP-stability used for computation; the definition itself uses no basis -->
