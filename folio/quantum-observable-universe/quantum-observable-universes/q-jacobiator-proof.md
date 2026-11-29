**Proof sketch.** By [the $q$-deformed bracket](#ex:q-lie-bracket),
$[V, W]_q = q^{-1}[V, W] + (1 - q^{-1})\bigl(\varTheta(V)\mathcal{L}_\xi W - \varTheta(W)\mathcal{L}_\xi V\bigr)$.
For horizontal $V, W$ ($\varTheta(V) = \varTheta(W) = 0$) this reduces to
$X := [V,W]_q = q^{-1}[V,W]$, and $\varTheta(X) = q^{-1}\varTheta([V,W]) = -q^{-1}d\varTheta(V,W)$,
since $d\varTheta(V,W) = V\varTheta(W) - W\varTheta(V) - \varTheta([V,W])$.
For horizontal $U$, the definition gives

```tex
\begin{align*}
  [[V,W]_q, U]_q
  &= q^{-1}[X, U] + (1-q^{-1})\bigl(\varTheta(X)\mathcal{L}_\xi U - \varTheta(U)\mathcal{L}_\xi X\bigr) \\
  &= q^{-2}[[V,W],U]
    - q^{-1}(1-q^{-1})\,d\varTheta(V,W)\,\mathcal{L}_\xi U .
\end{align*}
```

Summing cyclically over $(U, V, W)$, the $q^{-2}$ terms assemble into
$q^{-2}\mathrm{Jac}(U,V,W) = 0$ by the classical Jacobi identity, which
leaves the stated formula for $\mathrm{Jac}_q(U,V,W)$. Non-degeneracy of
the Levi form $d\varTheta|_{H \times H}$ makes the right-hand side
non-zero for suitable horizontal $U, V, W$ when $q \neq 1$.

The final assertion of the statement, that $(\mathfrak{X}(M), [\cdot,\cdot]_q)$ is a Leibniz algebra, is not derived here.
