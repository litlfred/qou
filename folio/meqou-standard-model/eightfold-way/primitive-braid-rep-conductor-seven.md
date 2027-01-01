*Let $k$ be a field of characteristic zero, and let $\rho \colon B_3 \to \mathrm{GL}_3(k)$ be an
absolutely irreducible representation of the three-strand braid group whose image is finite modulo
scalars. Suppose that*

- *$\rho$ is primitive: no three independent lines are permuted by $\rho(\sigma_1)$ and
  $\rho(\sigma_2)$;*
- *$\rho$ is not projectively self-dual: $\rho^{*} \not\cong \rho \otimes \lambda$ for every
  character $\lambda$ of $B_3$.*

*Then $\rho(\sigma_1)^n$ is a scalar if and only if $7 \mid n$. In short, $\rho$ has* conductor
*$7$. Over $\mathbb{C}$ such a representation exists.*

Absolutely irreducible means that $\rho$ is irreducible and only scalars commute with it. Over
$\mathbb{C}$ the second condition follows from the first by Schur's lemma, so there the statement
holds for every irreducible $\rho$.

*Example.* Let $\theta = (1 + \sqrt{-7})/2$, so that $\theta^2 = \theta - 2$. The operators

$$
\rho(\sigma_1) = \begin{pmatrix} 0 & 0 & 1 \\ -1 & \theta & 1 - \theta \\ 0 & 1 & 0 \end{pmatrix},
\qquad
\rho(\sigma_2) = \begin{pmatrix} \theta & 1 - \theta & -1 \\ 1 & 0 & 0 \\ 0 & 1 & 0 \end{pmatrix}
$$

satisfy the braid relation and all hypotheses.

> **Scope.** Primitivity is a hypothesis. An imprimitive (monomial) representation with image
> $(\mathbb{Z}/7)^2 \rtimes S_3$ is irreducible, not projectively self-dual, and has conductor $14$.
> Projective self-duality cannot be weakened to a real character: the representation
> $B_3 \to \mathrm{PSL}(2, \mathbb{Z}/5) \cong A_5 \to \mathrm{SO}(3)$, with $\sigma_1$ sent to an
> element of order $5$, twisted by the character $\sigma_i \mapsto i$, is primitive with non-real
> character and conductor $5$.

> **Comparison.** The finite primitive subgroups of $\mathrm{PGL}_3(\mathbb{C})$ are classified
> \cite{blichfeldt1917}. The proof below does not use the classification.
