Let $K$ be a field and $A$ a finite-dimensional $K$-algebra.

1. *Self-duality.* If the Frobenius form $\int_A \colon A \to K$ makes the pairing $(a, b) \mapsto \int_A \mu(a \otimes b)$ non-degenerate, then $a \mapsto \int_A \mu(a \otimes -)$ is an isomorphism $A \xrightarrow{\sim} A^{\vee}$.
2. *The involution and its inverse.* Suppose $2$ is invertible in $K$, and let $\rho$ be a projector of trace $1$ on a two-dimensional fibre, $\rho^2 = \rho$ and $\operatorname{tr}\rho = 1$. Then $2\rho - \mathrm{id}_V$ is an involution of $V$, the shift $\sigma(\rho) = \rho - \tfrac12\mathrm{id}_V$ is traceless, and $\rho = \sigma(\rho) + \tfrac12\mathrm{id}_V$, so $\sigma$ is injective on such projectors; it sends a point of the :refterm[projective line object]{#projective-line-object} $\mathbb{P}(V)$, a rank-1 projector, into the traceless part $\mathrm{Ad}(A)$.
3. *Observability for $\mathfrak{sl}_2$.* Over a domain in which $2 \neq 0$, the adjoint module of $\mathfrak{sl}_2$ has no nonzero invariant vector, so $\mathrm{Hom}(\mathbf{1}, \mathrm{Ad}(A)) = 0$ when $\mathrm{Ad}(A)$ is the adjoint representation of $\mathfrak{sl}_2$.

That the image of $\sigma$ is the coadjoint orbit of a highest-weight vector, and that observability holds for every gauge group acting irreducibly on $\mathrm{Ad}(A)$, is the [fibre–adjoint orbit conjecture](#conj:fiber-adjoint-involution-conjecture).

```tex
\begin{equation}\label{eq:fiber-adjoint-involution-diagram}
\begin{tikzcd}[row sep=2.5em, column sep=3em]
  \mathbb{P}(V)
    \ar[r, hook, "\sigma"]
  & \mathrm{Ad}(A)
    \ar[d, hook, "a \mapsto \int_A \mu(a \otimes -)"'] \\
  & A^{\vee}
\end{tikzcd}
\end{equation}
```
