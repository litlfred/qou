The smallest category in which the [vacuum ring](#cor:vacuum-ring) is not a field is the universal Temperley–Lieb category: objects are the natural numbers $n$ (that many points on a line), morphisms are $\mathbb{Z}[d]$-linear combinations of planar matchings, composition stacks matchings and replaces each closed loop by the variable $d$, and the generator $V = 1$ is self-dual with cup $\cup$ and cap $\cap$ satisfying the [snake identities](#def:snake-identity) \cite{kauffman-lins1994, turaev1994}. Here $\mathrm{End}(\emptystrand) = \mathbb{Z}[d]$ and the [categorical dimension](#def:categorical-trace) of $V$ is the loop $d = \cap \circ \cup$. This is one choice of model, not an axiom of a quantum universe: any specialisation $d \mapsto d_0$ in a commutative ring gives another category with the same diagrams.

*Four strands.* Take any monoidal category that is linear over a commutative ring $R$, with a self-dual object of loop value $d \in R$, and allow a snake sign $\nu \in R$: $(\cap \otimes \mathrm{id})(\mathrm{id} \otimes \cup) = \nu \cdot \mathrm{id}$ with $\nu^2 = 1$ (in the universal category $\nu = 1$). The two planar four-strand states $u_s = \cup \otimes \cup$ and $u_t = (\mathrm{id} \otimes \cup \otimes \mathrm{id}) \circ \cup$, paired against the costates $\cap \otimes \cap$ and $\cap \circ (\mathrm{id} \otimes \cap \otimes \mathrm{id})$, have Gram matrix

$$
  \begin{pmatrix} d^2 & \nu d \\ \nu d & d^2 \end{pmatrix},
  \qquad
  \det = d^2 (d^2 - 1).
$$

The diagonal entries close two separate loops; each off-diagonal entry contracts a zigzag, which contributes $\nu$, and closes one loop. The determinant does not depend on $\nu$. When $d(d^2 - 1)$ is a unit the determinant is a unit. If moreover the scalars act faithfully on the unit object, that is, $a \cdot \mathrm{id}_{\mathbf{1}} = 0$ only for $a = 0$, the two states are linearly independent: a combination $x u_s + y u_t$ with $x, y \in R$ that pairs to zero with both costates has $x = y = 0$. The condition holds in the universal category, and in every such category when $R = \mathrm{End}(\mathbf{1})$.

*Any number of strands.* For $n \geq 0$ let $\mathcal{P}_n$ be the finite set of planar $2n$-strand states, that is, of planar matchings of $2n$ points on a line, and for $D, E \in \mathcal{P}_n$ let $\ell(D, E)$ be the number of closed loops of $D$ followed by the mirror image of $E$. The matrix $\bigl(d^{\,\ell(D,E)}\bigr)_{D,E}$ is the meander matrix. Let $S_0 = 1$, $S_1 = x$ and $S_{j+1} = x S_j - S_{j-1}$ be the Chebyshev polynomials of the second kind, and for $1 \leq j \leq n$ let

$$
  a_j = \binom{2n}{n-j} - \binom{2n}{n-j-1},
$$

where the last binomial coefficient is $0$ for $j = n$. This is the number of planar diagrams with $2n$ ends of which $2j$ belong to strands that pass. Over every commutative ring and for every loop value $d$ in it,

$$
  \det\bigl(d^{\,\ell(D,E)}\bigr)_{D, E \in \mathcal{P}_n} \cdot \prod_{j=1}^{n} S_{j-1}(d)^{a_j} \;=\; \prod_{j=1}^{n} S_j(d)^{a_j} .
$$

In $\mathbb{Z}[d]$ the product on the left has leading coefficient $1$, so the formula determines the determinant: it is a product of integer powers of Chebyshev values of $d$, the formula of Di Francesco, Golinelli and Guitter \cite{difrancesco-golinelli-guitter1997}. For $n = 2$ the exponents are $a_1 = 3$ and $a_2 = 1$, and the determinant is $d^3 (d^2 - 1) / d = d^2 (d^2 - 1)$, as above.

The formula is proved one strand at a time. Work first over a ring in which all $S_j(d)$ are units, and give the diagrams with $m$ ends and $k$ passing strands the Gram matrix that is read off below the Jones–Wenzl projector on $k$ strands. In a diagram with $m + 1$ ends the last strand passes, or it closes an arc. The projector on $k + 1$ strands makes the diagrams of the second kind orthogonal to those of the first kind, and this changes the basis by a triangular matrix with ones on the diagonal. Closing the last strand of that projector gives the factor $S_{k+1}(d)/S_k(d)$. So the determinant for $(m+1, k)$ is the product of the determinants for $(m, k-1)$ and $(m, k+1)$ and one such factor for each diagram of the second kind, and the formula follows by induction on $m$. It then holds in the field of fractions of $\mathbb{Z}[d]$, so in $\mathbb{Z}[d]$, and every pair of a commutative ring and an element $d$ is an image of $\mathbb{Z}[d]$.
