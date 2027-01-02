The fusion graph of $\mathrm{Rep}\,U_q(\mathfrak{sl}_2)$ for the functor $-\otimes V_1$ has the simple objects $V_0, V_1, V_2, \dots$ as vertices and an edge $V_n \sim V_{n\pm1}$ by the Clebsch–Gordan rule. Its Laplacian is the classical second difference $f(n+1) + f(n-1) - 2f(n)$ on a path. The quantum dimensions are an eigenvector of that Laplacian at every interior vertex.

Write $[n]$ for the quantum integers with $[0]=0$, $[1]=1$ and $[n+2] = (q+q^{-1})[n+1] - [n]$. The quantum dimension of $V_n$ is $[n+1]$. For every $n \ge 0$, at the vertex $V_{n+1}$ with neighbours $V_n$ and $V_{n+2}$,

$$
  [n+2] + [n] - 2\,[n+1] \;=\; (q + q^{-1} - 2)\,[n+1],
$$

so the vector of quantum dimensions satisfies the eigenvector equation of the path Laplacian at every interior vertex with eigenvalue the :refterm[quantum pressure]{#quantum-pressure} $q + q^{-1} - 2$ of [the discrete quantum pressure](#prop:discrete-quantum-pressure). Moreover $(q - q^{-1})\,[n] = q^{n} - q^{-n}$, so $[n]$ is the difference of the two Reeb amplitudes $q^{n}$ and $q^{-n}$, each an eigenvector of the second difference with the same eigenvalue. Reading the fusion path as the Weyl fold $n \mapsto -n-2$ of the weight path on $\mathbb{Z}$ is an interpretation and is not used in the identities above.

At $q = 1$ the eigenvalue is $0$ and $[n] = n$, the linear function annihilated by the second difference, the classical case. The identities hold in any commutative ring with $q\,q^{-1} = 1$. The one eigenvalue available on this graph is the quantum pressure, which limits where a bond length can live. Fixing a bond length needs a further datum, which these identities do not supply.
