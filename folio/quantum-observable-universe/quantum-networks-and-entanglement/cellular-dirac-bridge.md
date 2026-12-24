Let $R$ be a commutative ring and let $\mathbf{Mat}_R$ be the $R$-linear category whose objects are finite sets and whose morphisms $X \to Y$ are matrices with rows indexed by $X$ and columns by $Y$, composed by matrix multiplication. Let $V$, $E$ and $F$ be the finite sets of vertices, edges and faces of a $2$-dimensional cell complex, with coboundary matrices $d_0 \in R^{E \times V}$ and $d_1 \in R^{F \times E}$ satisfying $d_1 d_0 = 0$. Put
$$
  B = \begin{pmatrix} d_0^{\mathsf T} \\ d_1 \end{pmatrix} \in R^{(V \sqcup F) \times E}.
$$
Then:

1. **Biproducts.** The disjoint union $X \sqcup Y$ with the block inclusions and projections is a biproduct of $X$ and $Y$ in $\mathbf{Mat}_R$.
2. **The Hodge pair.** In $\mathbf{Mat}_R$ the complex $V \to E \to F$ has differentials $d_0^{\mathsf T}$, $d_1^{\mathsf T}$ and codifferentials $d_0$, $d_1$, and the odd pair of item 3 of [the square of the odd Dirac operator](#thm:odd-dirac-square-laplacian) is $x_+ = B$ and $x_- = B^{\mathsf T}$.
3. **The operator.** The :refterm[odd Dirac operator]{#odd-dirac-operator} on $(V \sqcup F) \sqcup E$ is the block matrix (rows indexed by the source, so the layout is the transpose of the column convention of the definition)
$$
  D = \begin{pmatrix} 0 & B \\ B^{\mathsf T} & 0 \end{pmatrix}.
$$
4. **The square.** The square of $D$ is the Hodge Laplacian of the complex:
$$
  D^2 = \begin{pmatrix} d_0^{\mathsf T} d_0 & 0 \\ 0 & d_1 d_1^{\mathsf T} \end{pmatrix} \oplus \bigl(d_0 d_0^{\mathsf T} + d_1^{\mathsf T} d_1\bigr) = B B^{\mathsf T} \oplus B^{\mathsf T} B ,
$$
the vertex and face Laplacians on the even part and the edge Laplacian on the odd part.

For a graph, take $F$ empty: the even part of $D^2$ is the vertex Laplacian $d_0^{\mathsf T} d_0$, which is the Laplacian of the [network](#def:electrical-network) with conductance $1$ on every edge. Transposition here reverses incidence and is not a dagger; a weighted network enters by changing the codifferential, which item 3 of the theorem allows. Eckmann \cite{eckmann1944} introduced this Hodge theory on complexes, Lim \cite{lim2020} surveys it on graphs, and Kenyon \cite{kenyon2002} studies discrete Dirac operators on critical planar graphs.
