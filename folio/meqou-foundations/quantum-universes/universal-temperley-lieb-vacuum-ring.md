The smallest category in which the [vacuum ring](#cor:vacuum-ring) is not a field is the universal Temperley–Lieb category: objects are the natural numbers $n$ (that many points on a line), morphisms are $\mathbb{Z}[d]$-linear combinations of planar matchings, composition stacks matchings and replaces each closed loop by the variable $d$, and the generator $V = 1$ is self-dual with cup $\cup$ and cap $\cap$ satisfying the [snake identities](#def:snake-identity) \cite{kauffman-lins1994, turaev1994}. Here $\mathrm{End}(\emptystrand) = \mathbb{Z}[d]$ and the [categorical dimension](#def:categorical-trace) of $V$ is the loop $d = \cap \circ \cup$. This is one choice of model, not an axiom of a quantum universe: any specialisation $d \mapsto d_0$ in a commutative ring gives another category with the same diagrams.

*Four strands.* Allow a snake sign: $(\cap \otimes \mathrm{id})(\mathrm{id} \otimes \cup) = \nu \cdot \mathrm{id}$ with $\nu^2 = 1$ (in the universal category $\nu = 1$). The two planar four-strand states $u_s = \cup \otimes \cup$ and $u_t = (\mathrm{id} \otimes \cup \otimes \mathrm{id}) \circ \cup$, paired against the costates $\cap \otimes \cap$ and $\cap \circ (\mathrm{id} \otimes \cap \otimes \mathrm{id})$, have Gram matrix

$$
  \begin{pmatrix} d^2 & \nu d \\ \nu d & d^2 \end{pmatrix},
  \qquad
  \det = d^2 (d^2 - 1).
$$

The diagonal entries close two separate loops; each off-diagonal entry contracts a zigzag, which contributes $\nu$, and closes one loop. The determinant does not depend on $\nu$. When $d(d^2 - 1)$ is a unit the determinant is a unit, so the two states are linearly independent: a combination $x u_s + y u_t$ that pairs to zero with both costates has $x = y = 0$. For general $n$ the Gram matrix of the planar $2n$-strand states is the meander matrix, whose determinant is a product of Chebyshev values of $d$ \cite{difrancesco-golinelli-guitter1997}.
