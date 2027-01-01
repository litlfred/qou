*Volume 1 core:* The general mathematical statement below is promoted to Volume 1 in [the Borel rational $K$-theory rank theorem](#meqou-geometry-and-mass:thm:number-order-borel-rank); this annex entry preserves the original cross-reference target and annex context.

Let $R$ be a commutative domain of characteristic zero that is finitely generated as a $\mathbb{Z}$-module, and let $K$ be its field of fractions. The ring of integers of a number field is an example; $R$ need not be integrally closed. Let $r_1$ be the number of ring homomorphisms $R \to \mathbb{C}$ with real values and $r_2$ the number of complex-conjugate pairs of the others. Write $K_i$ for Quillen's groups $\pi_i(B\mathrm{GL}^+)$.

1. For $n \geq 1$, $K_{2n}(R) \otimes \mathbb{Q} = 0$.
2. For $n \geq 2$, $K_{2n-1}(R) \otimes \mathbb{Q}$ has finite dimension

$$
\dim_{\mathbb{Q}} \bigl( K_{2n-1}(R) \otimes \mathbb{Q} \bigr) =
\begin{cases}
  r_2 & \text{if } n \text{ is even}, \\
  r_1 + r_2 & \text{if } n \text{ is odd}.
\end{cases}
$$

The same two statements hold with $K$ in place of $R$. For the ring of integers of a number field this is Borel's theorem \cite{borel1974}.
