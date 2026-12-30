The mechanism is a dictionary between two algebras acting on the
same space. Schur--Weyl duality says that $\mathcal{U}_q(\mathfrak{gl}_N)$ and $H_3(q)$ cut
$V^{\otimes 3}$ into the same blocks, one for each partition of $3$ with at most $N$ rows; in each block
the flavour group sees an irreducible $V_\lambda$ and the braid algebra sees an
irreducible $S^\lambda$. So the eightfold-way multiplets are the flavour side of
blocks that the braid side already labels, and their sizes are determined by $N$
alone. The proof computes those sizes for every $N$; the row cap $\ell(\lambda) \le N$ is what
removes the singlet when $N = 2$. Nothing in the proof supplies the value $N = 3$.

By [quantum Schur--Weyl duality](#meqou-foundations:prop:quantum-schur-weyl-duality), for $q$ not a root of unity the actions of $\mathcal{U}_q(\mathfrak{gl}_N)$ and
$H_n(q)$ on $V^{\otimes n}$ are mutual centralisers, and
$$
  V^{\otimes n} \cong \bigoplus_{\lambda \vdash n,\ \ell(\lambda) \le N}
  V_\lambda \otimes S^\lambda .
$$
For $n = 3$ the partitions are
$(3)$, $(2,1)$, $(1^3)$, and $\dim S^\lambda$ is the number of standard
Young tableaux of shape $\lambda$: $1, 2, 1$.

By the [dimension formula](#meqou-foundations:prop:weyl-module-dimension),
$\dim V_\lambda = \prod_{\square \in \lambda} (N + c(\square))/h(\square)$, where $c$ is the
content and $h$ the hook length. The shape $(3)$ has contents $0, 1, 2$ and hook lengths $3, 2, 1$; the
shape $(2,1)$ has contents $0, 1, -1$ and hook lengths $3, 1, 1$; the shape $(1^3)$ has contents
$0, -1, -2$ and hook lengths $3, 2, 1$. So
$$
  \dim V_{(3)} = \binom{N+2}{3}, \qquad
  \dim V_{(2,1)} = \frac{(N-1)N(N+1)}{3} = 2\binom{N+1}{3}, \qquad
  \dim V_{(1^3)} = \binom{N}{3}.
$$
At $N = 3$ these are $10, 8, 1$, and
$10 \cdot 1 + 8 \cdot 2 + 1 \cdot 1 = 27 = 3^3$, as required. The same count closes for every $N$: this is Worpitzky's identity
$N^3 = \binom{N+2}{3} + 4\binom{N+1}{3} + \binom{N}{3}$, which also follows by induction on
$N$ from Pascal's rule, using $N^2 = \binom{N+1}{2} + \binom{N}{2}$. At $N = 2$ they are $4, 2, 0$, and $4 \cdot 1 + 2 \cdot 2 + 0 = 8 =
2^3$: the alternating channel is the one that vanishes, since
$\binom{N}{3} = 0$ exactly when $N < 3$. Conversely $\binom{N+2}{3} = 10$
has the unique positive solution $N = 3$, and so does $\binom{N}{3} = 1$. Both hold because
$\binom{N+2}{3}$ and $\binom{N}{3}$ increase strictly with $N$ once they are positive. $\square$
