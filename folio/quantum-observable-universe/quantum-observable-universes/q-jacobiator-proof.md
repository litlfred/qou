**Proof.** The deformed bracket is the classical bracket scaled by $q^{-1}$ plus a correction along the Reeb field. For two horizontal fields the correction vanishes, but their bracket is no longer horizontal, because the contact distribution is not integrable. So when that bracket is fed into a second bracket the correction switches on, and it is this term, proportional to the Levi form, that survives the cyclic sum. The classical part cancels by the ordinary Jacobi identity.

**The inner bracket.** By [the $q$-deformed bracket](#ex:q-lie-bracket),

$$
  [V, W]_q = q^{-1}[V, W] + (1 - q^{-1})\bigl(\varTheta(V)\,\mathcal{L}_\xi W - \varTheta(W)\,\mathcal{L}_\xi V\bigr).
$$

For horizontal $V, W$, meaning $\varTheta(V) = \varTheta(W) = 0$, this is $X := [V, W]_q = q^{-1}[V, W]$. The formula $d\varTheta(V, W) = V\varTheta(W) - W\varTheta(V) - \varTheta([V, W])$ then gives $\varTheta(X) = -q^{-1}\,d\varTheta(V, W)$, which is non-zero wherever the Levi form pairs $V$ and $W$ non-trivially. So $X$ has a Reeb component.

**The outer bracket.** For a third horizontal field $U$, the defining formula applied to $X$ and $U$, with $\varTheta(U) = 0$, gives

```tex
\begin{align*}
  [[V,W]_q, U]_q
  &= q^{-1}[X, U] + (1-q^{-1})\,\varTheta(X)\,\mathcal{L}_\xi U \\
  &= q^{-2}[[V,W],U] - q^{-1}(1-q^{-1})\,d\varTheta(V,W)\,\mathcal{L}_\xi U .
\end{align*}
```

Summing cyclically over $(U, V, W)$, the $q^{-2}$ terms add up to $q^{-2}$ times the classical Jacobiator, which is zero. What is left is the stated formula for $\mathrm{Jac}_q(U, V, W)$.

**The Jacobiator is non-zero.** Work in Darboux coordinates, where $\varTheta = dz - y\,dx$ and $\xi = \partial_z$; this is the model in which the statement is made; that every contact form looks like this near any point is Darboux's theorem \cite{geiges2008}, and it enters only the remark after the statement. Polynomial coefficients suffice, so the fields below are derivations of the polynomial ring in $x, y, z$. Take $V = \partial_x + y\,\partial_z$ and $W = \partial_y$: both are horizontal, both commute with $\xi$ since their coefficients do not involve $z$, and $d\varTheta(V, W) = 1$. Put $U = fV$ with $\xi f \neq 0$, for instance $f = z$. In the cyclic sum $d\varTheta(V,W)\,\mathcal{L}_\xi U + d\varTheta(W,U)\,\mathcal{L}_\xi V + d\varTheta(U,V)\,\mathcal{L}_\xi W$, the last two terms vanish because $\mathcal{L}_\xi V = \mathcal{L}_\xi W = 0$, and the first is $\mathcal{L}_\xi(fV) = (\xi f)\,V$. So

$$
  \mathrm{Jac}_q(U, V, W) = -q^{-1}(1 - q^{-1})\,(\xi f)\,V ,
$$

which is non-zero when $q \neq 1$: applied to the coordinate function $x$ it gives the constant $-q^{-1}(1 - q^{-1})$, and a product of the non-zero scalars $q^{-1}$ and $1 - q^{-1}$ is non-zero over any integral domain.

**Not a Leibniz algebra.** The bracket is antisymmetric, since its defining formula changes sign when $V$ and $W$ are exchanged. For an antisymmetric bracket, the Leibniz identity $[U, [V, W]_q]_q = [[U, V]_q, W]_q + [V, [U, W]_q]_q$ is a rearrangement of the Jacobi identity, so it fails exactly when $\mathrm{Jac}_q \neq 0$. The example above therefore shows that the polynomial vector fields of the Darboux model, with $[\cdot,\cdot]_q$, form neither a Lie algebra nor a Leibniz algebra.

Every step is algebraic. The formula uses only the Jacobi identity of the classical bracket, linearity of $\varTheta$ and $\mathcal{L}_\xi$, and the relation $\varTheta([V, W]) = -d\varTheta(V, W)$ for horizontal fields, so it holds over any commutative ring; the non-vanishing needs only that the ground ring has no zero divisors. $\square$
