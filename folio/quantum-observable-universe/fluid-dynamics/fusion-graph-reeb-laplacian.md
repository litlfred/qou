The fusion graph of $\mathrm{Rep}\,U_q(\mathfrak{sl}_2)$ for the functor $-\otimes V_1$ has the simple objects $V_0, V_1, V_2, \dots$ as vertices and an edge $V_n \sim V_{n\pm1}$ by the Clebsch–Gordan rule. Its Laplacian is the classical second difference $f(n+1) + f(n-1) - 2f(n)$ on a path. This remark records which eigenvector the quantum dimensions are for that Laplacian.

Write $[n]$ for the quantum integers with $[0]=0$, $[1]=1$ and $[n+2] = (q+q^{-1})[n+1] - [n]$. The quantum dimension of $V_n$ is $[n+1]$. For every $n$,

$$
  [n+2] + [n] - 2\,[n+1] \;=\; (q + q^{-1} - 2)\,[n+1],
$$

so the vector of quantum dimensions is an eigenvector of the path Laplacian with eigenvalue the [quantum pressure](#prop:discrete-quantum-pressure) $q + q^{-1} - 2$. Moreover $(q - q^{-1})\,[n] = q^{n} - q^{-n}$, so $[n]$ is the difference of the two Reeb amplitudes $q^{n}$ and $q^{-n}$, each an eigenvector of the second difference with the same eigenvalue. The path on the weights $n \ge 0$ is the Weyl fold $n \mapsto -n-2$ of the unfolded weight path, and the antisymmetric combination of the two amplitudes is what the quantum dimension records.

This recovers the classical case: at $q = 1$ the eigenvalue is $0$ and $[n] = n$, which is the linear function annihilated by the second difference. The identities hold in any commutative ring with $q\,q^{-1} = 1$. They narrow where a bond length can live, since the one eigenvalue available on this graph is the quantum pressure; they do not fix a bond length, and no length is read from them here.
