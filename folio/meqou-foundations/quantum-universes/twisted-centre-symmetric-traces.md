Let $R$ be a commutative ring, $A$ an $R$-algebra, $\lambda \colon A \to R$ an $R$-linear form and $\nu$ an $R$-algebra automorphism of $A$ with
$$
  \lambda(ab) = \lambda\bigl(b\,\nu(a)\bigr) \qquad \text{for all } a, b \in A ,
$$
and let $e_1, \dots, e_n, f_1, \dots, f_n \in A$ be dual Frobenius generating families for $\lambda$:
$$
  \sum_{i=1}^{n} \lambda(a\,e_i)\,f_i = a
  \qquad\text{and}\qquad
  \sum_{i=1}^{n} \lambda(f_i\,a)\,e_i = a
  \qquad \text{for all } a \in A .
$$
Let $N$ be an $R$-module, and let $A$ act on $A \otimes_R N$ on both sides through the first factor. Put
$$
  Z_\nu(N) = \bigl\{\, z \in A \otimes_R N : (b \otimes 1)\,z = z\,(\nu(b) \otimes 1) \text{ for all } b \in A \,\bigr\},
$$
$$
  T(N) = \bigl\{\, g \in \mathrm{Hom}_R(A, N) : g(ab) = g(ba) \text{ for all } a, b \in A \,\bigr\}.
$$
Then
$$
  z \longmapsto \Bigl(a \mapsto (\lambda \otimes \mathrm{id}_N)\bigl((a \otimes 1)\,z\bigr)\Bigr),
  \qquad
  g \longmapsto \sum_i e_i \otimes g(f_i)
$$
are mutually inverse $R$-linear bijections $Z_\nu(N) \to T(N)$ and $T(N) \to Z_\nu(N)$.

For $N = R$, using $A \otimes_R R \cong A$, this identifies the twisted centre $\{z \in A : bz = z\,\nu(b)\}$ with the trace functionals on $A$, the dual of $A/[A, A]$. When $\lambda$ is symmetric the twisted centre is the centre, and the bijection is the familiar identification of central elements with traces through a symmetric form. When $\lambda$ is not symmetric, it is the twisted centre that the bijection matches with the traces. The element $\sum_i e_i \otimes g(f_i)$ has the shape of the Casimir element $\sum_i e_i \otimes f_i$ behind the [Higman norm map](#lem:higman-norm-map), with $g$ applied to the second factor.
