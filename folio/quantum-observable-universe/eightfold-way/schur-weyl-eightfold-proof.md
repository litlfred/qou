**Proof.** The mechanism is a dictionary between two algebras acting on the
same space. Schur--Weyl duality says that $U_q(\mathfrak{gl}_N)$ and $H_3(q)$ cut
$V^{\otimes 3}$ into the same blocks, one for each partition of $3$; in each block
the flavour group sees an irreducible $V_\lambda$ and the braid algebra sees an
irreducible $S^\lambda$. So the eightfold-way multiplets are the flavour side of
blocks that the braid side already labels, and their sizes are determined by $N$
alone. The proof computes those sizes, and shows that $N$ enters only through the
row cap $\ell(\lambda) \le N$, which is what removes the singlet when $N = 2$.
The proposition is conditional on $\dim V = N = 3$; nothing in the proof supplies
that value.

By [quantum Schur--Weyl duality](#prop:quantum-schur-weyl-duality)
\cite{jimbo1986}, for generic $q$ the actions of $U_q(\mathfrak{gl}_N)$ and
$H_n(q)$ on $V^{\otimes n}$ are mutual centralisers, and
$$
  V^{\otimes n} \cong \bigoplus_{\lambda \vdash n,\ \ell(\lambda) \le N}
  V_\lambda \otimes S^\lambda .
$$
This duality is cited, not proved here. For $n = 3$ the partitions are
$(3)$, $(2,1)$, $(1^3)$, and $\dim S^\lambda$ is the number of standard
Young tableaux of shape $\lambda$: $1, 2, 1$.

The dimension of $V_\lambda$ for $\mathfrak{gl}_N$ is given by the
hook-content formula $\dim V_\lambda = \prod_{\square \in \lambda}
(N + c(\square))/h(\square)$, where $c$ is the content and $h$ the hook length.
For the three shapes this gives
$$
  \dim V_{(3)} = \binom{N+2}{3}, \qquad
  \dim V_{(2,1)} = \frac{(N-1)N(N+1)}{3}, \qquad
  \dim V_{(1^3)} = \binom{N}{3}.
$$
At $N = 3$ these are $10, 8, 1$, and
$10 \cdot 1 + 8 \cdot 2 + 1 \cdot 1 = 27 = 3^3$ confirms that no summand is
missing. At $N = 2$ they are $4, 2, 0$, and $4 \cdot 1 + 2 \cdot 2 + 0 = 8 =
2^3$: the alternating channel is the one that vanishes, since
$\binom{N}{3} = 0$ exactly when $N < 3$. Conversely $\binom{N+2}{3} = 10$
has the unique positive solution $N = 3$, and so does $\binom{N}{3} = 1$.

The arithmetic statements (the vanishing criterion, the two pinning
statements, and both channel sums) are checked in Lean in
`MathlibExt/RowCapObstruction.lean`, where $\dim V_{(1^3)}$ is defined as
$\binom{N}{3}$; the hook-content formula and the duality itself are cited
inputs there as here. The $\mathrm{Sym}^2$-gate sentence rests on
`QOU.EightfoldWay.Sym2GateFSTrichotomy` and on the proof that the
Günaydin--Gürsey triple is of complex type
(`QOU.StandardModel.ColourTripletComplexType.colourTriple_not_selfConjugate`).
The $N = 2$ facts about the Jimbo action are proved in
`BraidKnotOctonion/JimboActionKernel.lean`. That a construction
inside the framework supplies $N = 3$ is not proved, and the proposition does
not claim it. $\square$
