Let $K$ be a commutative ring and $A$ a $K$-algebra that is finitely generated and projective as a $K$-module.

1. *Self-duality.* Let $\int_A \colon A \to K$ be a linear form such that every linear form on $A$ is $\int_A \mu(a \otimes -)$ for some $a \in A$. When $K$ is a field, this says that the pairing $(a, b) \mapsto \int_A \mu(a \otimes b)$ is non-degenerate. Then $a$ is unique, and $a \mapsto \int_A \mu(a \otimes -)$ is a linear isomorphism $A \xrightarrow{\sim} A^{\vee}$ onto $A^{\vee} = \mathrm{Hom}_K(A, K)$.
2. *The involution and its inverse.* Let $R$ be a commutative ring in which $2$ is a unit, and work on the endomorphism algebra $\mathrm{End}_R(V)$ of a rank-$2$ free $R$-module $V$. Then $\rho \mapsto 2\rho - 1$ is a bijection from the projectors of trace $1$, $\rho^2 = \rho$ and $\operatorname{tr}\rho = 1$, onto the traceless involutions, $X^2 = 1$ and $\operatorname{tr} X = 0$, with inverse $X \mapsto \tfrac12(X + 1)$. Since $2\rho - 1 = 2\sigma(\rho)$ for the shift $\sigma(\rho) = \rho - \tfrac12\mathrm{id}_V$, the map $\sigma$ is a bijection from these projectors onto the set of traceless $X$ with $(2X)^2 = 1$; in particular it is injective and sends a point of the :refterm[projective line object]{#projective-line-object} $\mathbb{P}(V)$, for $V = \mathbb{C}^2$ a self-adjoint rank-1 projector, into the traceless part $\mathrm{Ad}(A)$.
3. *Observability for $\mathfrak{sl}_2$.* Over a commutative ring, the adjoint module of $\mathfrak{sl}_2$ has no nonzero invariant vector exactly when $2$ is not a zero divisor. In that case $\mathrm{Hom}(\emptystrand, \mathrm{Ad}(A)) = 0$ when $\mathrm{Ad}(A)$ is the adjoint representation of $\mathfrak{sl}_2$.

When the fibre is identified with $A$, so that $\mathrm{Ad}(A)$ sits inside $A$, the injections of items 2 and 1 compose as in the diagram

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

For $G = \mathrm{SU}(2)$ and self-adjoint projectors on $\mathbb{C}^2$ the trace form carries the image of $\sigma$ to a coadjoint orbit, and in general observability holds for every group acting irreducibly and non-trivially on $\mathrm{Ad}(A)$; the first follows from [the orbit and observability proposition](#prop:fiber-adjoint-orbit-observability) together with the [projector orbit theorem](#thm:fai-projector-coadjoint-orbit-full), the second from the proposition alone.
