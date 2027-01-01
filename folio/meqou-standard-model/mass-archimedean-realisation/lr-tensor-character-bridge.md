> *General Volume 1 foundation:* The model-independent statement holds over arbitrary quantum observable universes as [#meqou-geometry-and-mass:cor:hecke-parabolic-tensor-character-factorisation](#meqou-geometry-and-mass:cor:hecke-parabolic-tensor-character-factorisation); here we record its Standard Model reading.

*Let $R$ be a commutative ring in which $q$ and the quantum integers $[1]_q, \dots, [n]_q$ are units, and let $n = \sum_i n_i$. Let $\chi^\nu$ be the character of the free module $V_\nu$ on the standard tableaux of shape $\nu$, one factor of the [splitting of $H_n(R, q)$](#meqou-foundations:prop:hecke-separable-quantum-integers). For every partition $\nu \vdash n$ and product $\beta_1 \otimes \cdots \otimes \beta_k \in H_{n_1}(R, q) \times \cdots \times H_{n_k}(R, q)$, the tensor-product Hecke character factors exactly as:*

$$
  \boxed{\;
    \chi^\nu_{H_n}(\beta_1 \otimes \cdots \otimes \beta_k)
    \;=\;
    \sum_{(\lambda_1, \ldots, \lambda_k)} c^\nu_{\lambda_1, \ldots, \lambda_k}
      \cdot \prod_{i=1}^{k} \chi^{\lambda_i}_{H_{n_i}}(\beta_i)
  \;}
$$

*Here $c^\nu_{\lambda_1, \ldots, \lambda_k}$ is the iterated [Littlewood–Richardson coefficient](#meqou-foundations:prop:hecke-littlewood-richardson-branching). It is a natural number that does not depend on $R$ or $q$: over the field $\mathbb{Q}(t)$ it is the multiplicity of $V_{\lambda_1} \otimes \cdots \otimes V_{\lambda_k}$ in the restriction of $V_\nu$ to $H_{n_1} \otimes \cdots \otimes H_{n_k}$.*

The bridge replaces one character computation in $H_n$ by a sum of products of characters in the parabolic factors $H_{n_i}$. For an $A$-nucleon braid that is $H_{3A}$ against $A$ copies of $H_3$, whose irreducible blocks have dimensions $1, 2, 1$; the cost of the right-hand side is then carried by the number of Littlewood–Richardson tuples contributing to $\nu$ rather than by $\dim V_\nu$. No asymptotic complexity bound is claimed here for either side.

The coefficient $c^\nu_{\lambda_1, \ldots, \lambda_k}$ enters the identity as a *count*, not as a weight supplied by hand: it is the number of copies of $V_{\lambda_1} \otimes \cdots \otimes V_{\lambda_k}$ in $V_\nu$ over $\mathbb{Q}(t)$. That this number is also a number of Littlewood–Richardson tableaux is the [Littlewood–Richardson rule](#meqou-foundations:prop:hecke-littlewood-richardson-branching).
