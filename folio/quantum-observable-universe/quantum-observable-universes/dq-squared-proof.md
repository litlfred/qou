**Proof.** The deformed differential $d_q = q^{-1} d + (1 - q^{-1})\,\varTheta \wedge \mathcal{L}_\xi$ mixes the full differential with its Reeb (vertical) part. Each of the two pieces squares to zero on its own, so $d_q^2$ can only come from the cross terms, and the computation below shows that the cross terms leave exactly one contribution, proportional to the curvature $d\varTheta$ of the contact distribution. Write $a = q^{-1}$ and $b = 1 - q^{-1}$, so $a + b = 1$. Then

```tex
\begin{align*}
  d_q^2\alpha
  &= d_q\bigl(ad\alpha + b\varTheta \wedge \mathcal{L}_\xi\alpha\bigr) \\
  &= a^2d^2\alpha
     + abd(\varTheta \wedge \mathcal{L}_\xi\alpha)
     + ab\varTheta \wedge \mathcal{L}_{\xi}d\alpha
     + b^2\varTheta \wedge \mathcal{L}_\xi(\varTheta \wedge \mathcal{L}_\xi\alpha).
\end{align*}
```

The first term vanishes since $d^2 = 0$. The second expands as
$abd\varTheta \wedge \mathcal{L}_\xi\alpha - ab\varTheta \wedge d\mathcal{L}_\xi\alpha$.
The third term cancels the second's negative part because
$[d, \mathcal{L}_\xi] = 0$ (by Cartan's formula $\mathcal{L}_\xi = d\iota_\xi + \iota_\xi d$) implies
$\varTheta \wedge \mathcal{L}_{\xi}d\alpha = \varTheta \wedge d\mathcal{L}_\xi\alpha$.
For the fourth term, the Reeb field satisfies
$\mathcal{L}_\xi\varTheta = 0$ (since $\iota_\xi d\varTheta = 0$ and $\varTheta(\xi)=1$), so
$\mathcal{L}_\xi(\varTheta \wedge \mathcal{L}_\xi\alpha) = \varTheta \wedge \mathcal{L}_\xi^2\alpha$;
the factor $\varTheta \wedge \varTheta = 0$ in $b^2\varTheta \wedge \varTheta \wedge \mathcal{L}_\xi^2\alpha$ kills this term. Hence
$d_q^2\alpha = abd\varTheta \wedge \mathcal{L}_\xi\alpha$: the obstruction to $d_q^2 = 0$ is the non-integrability of the horizontal distribution, measured by $d\varTheta$, acting on the Reeb derivative of $\alpha$.

Since $q$ is invertible, $ab = q^{-1}(1 - q^{-1})$ vanishes if and only if $q = 1$. Hence $d_q^2\alpha = 0$ whenever $q = 1$ or $\mathcal{L}_\xi\alpha = 0$. The converse, that $d_q^2\alpha = 0$ with $q \neq 1$ forces $\mathcal{L}_\xi\alpha = 0$, requires $d\varTheta \wedge \mathcal{L}_\xi\alpha = 0 \Rightarrow \mathcal{L}_\xi\alpha = 0$. By the Lefschetz property of the symplectic form $d\varTheta$ on $H$ (cited \cite{huybrechts2005-complex-geometry}; Lean statement pending), wedging with $d\varTheta$ is injective on horizontal forms of degree less than half the rank of $H$, so the converse holds, for instance, when $\mathcal{L}_\xi\alpha$ is such a form; in higher degrees wedging with $d\varTheta$ has a kernel, and the converse fails in general. For example, on $\mathbb{R}^3$ with $\varTheta = dz - y\,dx$ and $\alpha = z\,dx$, one has $\mathcal{L}_\xi\alpha = dx \neq 0$ but $d\varTheta \wedge dx = dx \wedge dy \wedge dx = 0$. The Lean theorem `dq_squared_operator` carries out the computation above in any algebra of operators on forms over a commutative ring, from exactly the identities used here: $d^2 = 0$, $\varTheta \wedge \varTheta = 0$, $[d, \mathcal{L}_\xi] = 0$, $\mathcal{L}_\xi\varTheta = 0$ and the Leibniz rule. The converse, `dq_squared_operator_converse`, takes the injectivity of wedging with $d\varTheta$ on $\mathcal{L}_\xi\alpha$ as its hypothesis; the Lefschetz property that supplies it in low degree is cited, not formalised. $\square$
