The proof has two ingredients. The first is bookkeeping with the one-step shift laws: it shows that $f$ and $g$ solve the same equation, and that $\mathsf{M}(t) = 1$ is the Jacobi triple product rewritten. The second is the triple product itself. Throughout, $a^{-1} = 0$ for $a = 0$; this convention still satisfies $(ab)^{-1} = a^{-1} b^{-1}$ and $(a^{-1})^{-1} = a$, so a factor can always be pulled out of an inverse.

*Step 1 (solution at $t = 0$).* For $|q| < 1$ the product $(x; q)_\infty$ converges and satisfies $(x; q)_\infty = (1 - x)\,(qx; q)_\infty$: the factor with $i = 0$ splits off. With $x = qt$ this reads $f(t) = (1 - qt)\, f(qt)$, so $(1 - qt)\, f(qt) - f(t) = 0$.

*Step 2 (solution at $t = \infty$).* Suppose also $qt \neq 1$. The factor gained by $\Theta$ under $t \mapsto qt$ cancels against the factor gained by $(t^{-1}; q)_\infty$, up to the factor $1 - qt$ the equation asks for. The shift law above with $x = (qt)^{-1}$, together with $(qt)^{-1} q = t^{-1}$, gives
$$
  \bigl((qt)^{-1}; q\bigr)_\infty = \bigl(1 - (qt)^{-1}\bigr)\, (t^{-1}; q)_\infty = u\, (t^{-1}; q)_\infty, \qquad u := -(qt)^{-1}(1 - qt),
$$
and $u \neq 0$, with $u^{-1} = -qt\,(1 - qt)^{-1}$. Reindexing the theta series gives $\Theta(qt, q) = -\Theta(t, q)\,(qt)^{-1}$. Write $D = (t^{-1}; q)_\infty\,(q; q)_\infty$, so that $g(t) = \Theta(t, q)\, D^{-1}$. The denominator of $g(qt)$ is $uD$, and $(uD)^{-1} = u^{-1} D^{-1}$ whether or not $D = 0$. Hence
$$
  g(qt) = -\Theta(t, q)\,(qt)^{-1} \cdot \bigl(-qt\,(1 - qt)^{-1}\bigr)\, D^{-1} = (1 - qt)^{-1}\, g(t),
$$
that is, $(1 - qt)\, g(qt) = g(t)$. So $f$ and $g$ solve the same equation, and $\mathsf{M}$ compares them.

*Step 3 (the monodromy is the triple product rewritten).* With $D$ as above, $g(t)^{-1} = (D^{-1})^{-1}\,\Theta(t, q)^{-1} = D\,\Theta(t, q)^{-1}$, so for every $t$
$$
  \mathsf{M}(t) = (qt; q)_\infty\, (t^{-1}; q)_\infty\, (q; q)_\infty\; \Theta(t, q)^{-1}.
$$
When $\Theta(t, q) \neq 0$, multiplying by $\Theta(t, q)$ shows that $\mathsf{M}(t) = 1$ exactly when
$$
  \Theta(t, q) = (qt; q)_\infty\, (t^{-1}; q)_\infty\, (q; q)_\infty .
$$

*Step 4 (the triple product holds).* For $t \neq 0$ and $0 < |q| < 1$ this identity is the Jacobi triple product. It comes from the finite bilateral Rothe identity of [the finite bilateral Rothe and Jacobi triple product theorem](#meqou-standard-model:thm:mtower-jacobi-triple-product-rothe), part 1 (second display, with $p = q$ and $k = r - N$):
$$
  \prod_{m=0}^{N-1} (1 - q^{m+1} t)(1 - q^m t^{-1}) = \sum_{k=-N}^{N} (-1)^k q^{k(k+1)/2} \begin{bmatrix} 2N \\ N + k \end{bmatrix}_q t^{k}.
$$
As $N \to \infty$ the left side tends to $(qt; q)_\infty\,(t^{-1}; q)_\infty$. On the right, each central weight $\begin{bmatrix} 2N \\ N+k \end{bmatrix}_q$ tends to $1/(q;q)_\infty$, and all of them are bounded by one constant, because $(q;q)_n$ and its inverse are convergent sequences. The theta series converges absolutely, so dominated convergence for series gives the limit $\Theta(t, q)/(q;q)_\infty$. Multiplying by $(q;q)_\infty$ gives the triple product. The same identity in formal power series is part 3 of [the finite bilateral Rothe and Jacobi triple product theorem](#meqou-standard-model:thm:mtower-jacobi-triple-product-rothe).

*Conclusion.* By Step 4 the right-hand condition of Step 3 holds, so $\mathsf{M}(t) = 1$ wherever $\Theta(t, q) \neq 0$. Moreover the triple product shows that $\Theta(t, q) \neq 0$ forces $D \neq 0$, so there $g$ is an honest quotient, and $f(t) = g(t)$ whenever $g(t) \neq 0$: the two solutions coincide.

*Finite products.* The finite products obey the same shift law exactly, over any commutative ring. The products $(qx; q)_k = \prod_{i=1}^{k}(1 - x q^{i})$ and $(x; q)_k = \prod_{i=0}^{k-1}(1 - x q^{i})$ share the factors $0 < i < k$. Multiplying the first by $1 - x$ and the second by $1 - x q^{k}$ supplies the missing end factor, so both sides equal $\prod_{i=0}^{k}(1 - x q^{i})$:
$$
  (1 - x)\,(qx; q)_k = (1 - x q^{k})\,(x; q)_k .
$$
With $x = qt$ and $f_k(t) = (qt; q)_k$ this reads $(1 - qt)\, f_k(qt) = (1 - q^{k+1} t)\, f_k(t)$. So $f_k$ solves the equation of Step 1 up to a remainder divisible by $q^{k+1}$:
$$
  (1 - qt)\, f_k(qt) - f_k(t) = -\,q^{k+1} t\, f_k(t) .
$$
