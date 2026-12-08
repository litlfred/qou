**Proof.** An invariant vector must commute with every element of $\mathfrak{sl}_2(K)$, and it is enough to test it against the raising and lowering matrices $E = E_{01}$ and $F = E_{10}$: commuting with $E$ kills the lower-left entry and the diagonal, commuting with $F$ kills the upper-right entry. Write
$$
x = \begin{pmatrix} a & b \\ c & -a \end{pmatrix},
$$
using that $x$ is traceless.

*Testing against $E$.* A direct multiplication gives
$$
[E, x] = \begin{pmatrix} c & -2a \\ 0 & -c \end{pmatrix}.
$$
If this vanishes, then $c = 0$ and $2a = 0$. Since $K$ is an integral domain and $2 \neq 0$, the second equation gives $a = 0$.

*Testing against $F$.* Likewise
$$
[F, x] = \begin{pmatrix} -b & 0 \\ 2a & b \end{pmatrix},
$$
and its vanishing gives $b = 0$. So all entries of $x$ are zero.

Conversely $0$ is invariant, so the invariant vectors form the zero submodule. A module map $\mathbf{1} \to \mathfrak{sl}_2(K)$ is determined by the image of $1$, which must be an invariant vector; hence $\mathrm{Hom}(\mathbf{1}, \mathfrak{sl}_2(K)) = 0$.

The hypothesis $2 \neq 0$ is where the argument uses the characteristic: in characteristic $2$ the identity matrix is traceless and central, hence a non-zero invariant vector, and the step $2a = 0 \Rightarrow a = 0$ fails exactly there. The Lean theorem `exists_axiom_2_observability` states the result as `maxTrivSubmodule = ⊥` (the largest submodule on which $\mathfrak{sl}_2$ acts trivially is zero) and proves it by this entrywise test against $E_{01}$ and $E_{10}$, cancelling the factor $2$ with the trace condition. $\square$
