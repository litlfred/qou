Let $R$ be a commutative ring and let $\mathbf{D}$ be an [$R$-linear category](#def:rigid-monoidal-category). An :defterm[odd pair]{#odd-pair} on two objects $V_0, V_1$ of $\mathbf{D}$ is a pair of morphisms
$$
  x_+ \colon V_0 \to V_1, \qquad x_- \colon V_1 \to V_0 .
$$
The morphism $x_-$ is independent data: it is not an adjoint of $x_+$, and no dagger, inner product or Hilbert space is assumed. The *Laplacians* of the pair are the two composites
$$
  \Delta_0 = x_- \circ x_+ \in \mathrm{End}(V_0), \qquad \Delta_1 = x_+ \circ x_- \in \mathrm{End}(V_1).
$$
Let $V_0 \oplus V_1$ be a biproduct, with inclusions $i_0, i_1$ and projections $p_0, p_1$ satisfying $p_i \circ i_i = \mathrm{id}$ and $p_i \circ i_j = 0$ for $i \neq j$. The :defterm[odd Dirac operator]{#odd-dirac-operator} of the pair is the endomorphism
$$
  D = i_1 \circ x_+ \circ p_0 + i_0 \circ x_- \circ p_1
  = \begin{pmatrix} 0 & x_- \\ x_+ & 0 \end{pmatrix}
  \colon V_0 \oplus V_1 \to V_0 \oplus V_1 ,
$$
and the *grading* of the biproduct is $\gamma = i_0 \circ p_0 - i_1 \circ p_1$.

The operator exchanges the two summands, as the Dirac operator of an even spectral triple exchanges the two halves of a $\mathbb{Z}/2$-graded space (Connes \cite{connes1994}). Here the grading, the operator and its square are morphisms of $\mathbf{D}$, so the construction needs only the ring $R$ and the additive structure of the category.
