Let $R$ be a commutative ring, let $\mathbf{D}$ be an $R$-linear category, and let $D$ be the :refterm[odd Dirac operator]{#odd-dirac-operator} of an odd pair $x_+ \colon V_0 \to V_1$, $x_- \colon V_1 \to V_0$ on a biproduct $V_0 \oplus V_1$ with grading $\gamma$. Then:

1. **The square is the Laplacian.** The square of $D$ is block diagonal, with the two Laplacians on the diagonal:
$$
  D \circ D = i_0 \circ \Delta_0 \circ p_0 + i_1 \circ \Delta_1 \circ p_1 = \Delta_0 \oplus \Delta_1 .
$$
2. **The operator is odd.** It anticommutes with the grading: $D \circ \gamma + \gamma \circ D = 0$.
3. **Hodge pairs.** Let $X_0 \xrightarrow{d_0} X_1 \xrightarrow{d_1} X_2$ be morphisms with $d_1 \circ d_0 = 0$, and let $\delta_0 \colon X_1 \to X_0$ and $\delta_1 \colon X_2 \to X_1$ be morphisms with $\delta_0 \circ \delta_1 = 0$. On $V_0 = X_0 \oplus X_2$ and $V_1 = X_1$ take the odd pair
$$
  x_+ = d_0 \circ p_{X_0} + \delta_1 \circ p_{X_2}, \qquad x_- = i_{X_0} \circ \delta_0 + i_{X_2} \circ d_1 ,
$$
so that $D$ is the operator $d + \delta$. Its Laplacians are the Hodge Laplacians of the complex,
$$
  \Delta_0 = (\delta_0 \circ d_0) \oplus (d_1 \circ \delta_1), \qquad \Delta_1 = d_0 \circ \delta_0 + \delta_1 \circ d_1 ,
$$
and by item 1 the square $D \circ D$ is the Hodge Laplacian in all three degrees.

For the cochains of a cell complex, with $\delta$ the transposed coboundary, item 3 is the combinatorial Hodge theory of Eckmann \cite{eckmann1944}; for graphs and simplicial complexes see Lim \cite{lim2020}. Here $\delta$ is any morphism with $\delta_0 \circ \delta_1 = 0$, so weighted and non-symmetric codifferentials are included.
