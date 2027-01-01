The spectral form writes the knot factor as a weighted sum over the blocks of the Hecke algebra, one term per partition. Hypothesis (E) removes every non-trivial block that carries weight, and the trivial block contributes exactly its weight because the trivial representation is one-dimensional and sends a braid and its mirror to inverse scalars.

By the [spectral form of the knot factor](#meqou-geometry-and-mass:prop:knot-factor-spectral-form),

$$
  a_\mathcal{K}
  \;=\;
  \sum_{\lambda \,\vdash\, n}
    w_\lambda \,
    \frac{\chi_\lambda(\beta_\mathcal{K})\, \chi_\lambda(\beta_\mathcal{K}^*)}
         {d_\lambda^{\,2}} .
$$

Split the sum into three kinds of term. A partition $\lambda \neq (n)$ with $w_\lambda = 0$ contributes nothing whatever its characters are. A partition $\lambda \neq (n)$ with $w_\lambda \neq 0$ has a vanishing numerator by hypothesis (E), so it contributes nothing either. This leaves only $\lambda = (n)$.

The trivial representation is one-dimensional, so $d_{(n)} = 1$, and each generator $T_i$ acts on it by the scalar $q$ (the eigenvalue of $T_i$ on the symmetric line), hence $T_i^{-1}$ acts by $q^{-1}$. A braid word with exponent sum $e$ therefore acts by $q^{e}$, so $\chi_{(n)}(\beta_\mathcal{K}) = q^{e}$. The mirror replaces each $\sigma_i^{\pm 1}$ by $\sigma_i^{\mp 1}$ and so has exponent sum $-e$, giving $\chi_{(n)}(\beta_\mathcal{K}^*) = q^{-e}$. The product is $1 = d_{(n)}^2$, and the surviving term is $w_{(n)} \cdot 1$. Hence $a_\mathcal{K} = w_{(n)}$. $\square$

The same scalar argument on the sign representation, where $T_i$ acts by $-q^{-1}$, gives $\chi_{(1^n)}(\beta_\mathcal{K})\,\chi_{(1^n)}(\beta_\mathcal{K}^*) = 1$ for every braid. So (E) can hold only when $w_{(1^n)} = 0$, which is the case for $n \geq 3$ at the Markov parameter of the spectral form, where every block with three or more rows has weight zero.
