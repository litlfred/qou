Let $(\mathbf{C}, A)$ be a [quantum universe](#def:quantum-universe) with differential calculus $\Omega^1(A)$. The **:defterm[higher differential forms]{#higher-forms}** are the graded $A$-bimodule:

$$
  \Omega^k(A) =  \bigwedge\nolimits_A^k \Omega^1(A), \qquad k = 0, 1, 2, \ldots
$$

Here $\Omega^0(A) = A$. For an object $V$, $\Lambda^k V$ denotes its $k$-th exterior power. The differential $d \colon \Omega^k(A) \to \Omega^{k+1}(A)$ extends the universal derivation by the graded Leibniz rule and satisfies $d^2 = 0$:

```tex
\begin{equation}\label{eq:de-rham-complex}
\begin{tikzcd}[column sep=2.5em]
  A = \Omega^0(A) \ar[r, "d"]
  & \Omega^1(A) \ar[r, "d"]
  & \Omega^2(A) \ar[r, "d"]
  & \cdots
\end{tikzcd}
\qquad (d^2 = 0)
\end{equation}
```

In degree two the exterior square is fixed by $d$ itself. The **maximal prolongation** is
$$\Omega^2(A) = \Omega^1(A) \otimes_A \Omega^1(A) \Big/ \Big\langle \textstyle\sum_i da_i \otimes db_i \;:\; \sum_i a_i\, db_i = 0 \Big\rangle, \qquad d(a\, db) = da \wedge db .$$
It is the largest choice for which $d$ extends with $d^2 = 0$: every other degree-two extension is a quotient of it. For a commutative $A$ with its Kähler forms, it equals $\bigwedge^2_A \Omega^1(A)$ whenever $2$ is invertible. Without that hypothesis it can be strictly larger: over $\mathbb{F}_2[X]$ the form $dX \otimes dX$ survives, while $dX \wedge dX = 0$. For a connection $\nabla \colon E \to \Omega^1(A) \otimes_A E$ on a left $A$-module, the curvature $\nabla^2 \colon E \to \Omega^2(A) \otimes_A E$ is left $A$-linear, with no symmetry or characteristic hypothesis. This holds for noncommutative $A$ too.
