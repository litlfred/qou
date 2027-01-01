*Volume 1 core:* The general mathematical statement below is promoted to Volume 1 in [the Hoefsmit--Conway sign-sequence embedding proposition](#meqou-geometry-and-mass:prop:hoefsmit-conway-sign-embedding); this annex entry preserves the original cross-reference target and annex context.

The Hoefsmit seminormal form ([Hoefsmit seminormal form](#meqou-foundations:prop:hoefsmit-seminormal-form)) diagonalises the Young--Jucys--Murphy elements of $H_n(q)$ on $V^{\otimes n}$ along a tower indexed by standard tableaux, each step of the tower adding one box to the first or the second row. Writing $\mathrm{Tab}(\lambda)$ for the standard tableaux of shape $\lambda$ and $g\colon \{+,-\}^{*} \to \mathbb{Q}$ for Gonshor's evaluation of a finite sign word (Conway's $\{L \mid R\}$ recipe run along the word from $0$), there is a canonical injective map

$$
  \Phi = g \circ s : \bigsqcup_{\lambda \vdash n,\, \ell(\lambda) \leq 2} \mathrm{Tab}(\lambda) \hookrightarrow \mathbb{Q},
$$

where $s(t) \in \{+,-\}^{n-1}$ is the sign sequence of $t$, such that:
1. The empty tableau at $n = 0$ and the singleton tableau at $n = 1$ both map to $0$. For $n \geq 2$, the one-row tableau $(n)$ maps to $n - 1 > 0$.
2. Each YJM-edge $t \to t'$ in the tableau forest corresponds to a unique sign-sequence extension $s \to s\!\cdot\! +$ (the new box enters row 1) or $s \to s\!\cdot\! -$ (the new box enters row 2). The sign sequence of a size-$n$ tableau has length $n - 1$, and $t \mapsto s(t)$ is injective.
3. For $n \geq 3$ some sign word of length $n - 1$ is the sign sequence of no tableau.

The reading of $\Phi$ as a map into the dyadic surreals of birthday at most $n - 1$, the eigencomponent recursion, the tableau-forest counting, and the consequences of this identification (birthday-refined crossing number, the Conway-recipe form of $\rho_\lambda(\sigma_i)$, and the surreal sign-sequence expansion of $J_K(q)$) are recorded in the [context note](#rem:hoefsmit-is-surreal-construction-context).
