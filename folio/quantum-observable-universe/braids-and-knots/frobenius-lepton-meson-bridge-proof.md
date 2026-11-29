For generic $q$ the algebras $H_2(q) \subset H_3(q)$ are
split semisimple and their irreducible representations are indexed by
partitions, with the same branching graph as the symmetric groups
$S_2 \subset S_3$ \cite{geckpfeiffer2000}: $V_\lambda\!\downarrow$ is the
multiplicity-free sum of the $V_\mu$ with $\mu$ obtained from $\lambda$
by removing one box. For $\lambda \vdash 3$:

$$
  V_{(3)} \downarrow = V_{(2)}, \qquad
  V_{(2,1)} \downarrow = V_{(2)} \oplus V_{(1,1)}, \qquad
  V_{(1^3)} \downarrow = V_{(1,1)}.
$$

The partition $(2,1)$ has two removable boxes, one in each row, which
gives the displayed restriction.

*Coupling and decoupling.* Realise $V_{(2,1)}$ in Hoefsmit's
seminormal basis $\{v_{T_1}, v_{T_2}\}$, indexed by the two standard
tableaux of shape $(2,1)$ \cite{hoefsmit1974}. In this basis $\sigma_1$
is diagonal, $\sigma_1 v_{T_1} = q\,v_{T_1}$ and
$\sigma_1 v_{T_2} = -q^{-1} v_{T_2}$, so $\mathbb{C}v_{T_1} \cong V_{(2)}$
and $\mathbb{C}v_{T_2} \cong V_{(1,1)}$ as $H_2$-modules. The generator
$\sigma_2$ acts by
$$
  \sigma_2 \mapsto \begin{pmatrix} a_\rho & b \\ b & a_{-\rho} \end{pmatrix},
$$
with $\rho$ the axial distance. The Hecke relation
$(\sigma_2 - q)(\sigma_2 + q^{-1}) = 0$ forces trace $q - q^{-1} = h$
and determinant $-1$. The trace condition holds identically:
with $x = q^{2\rho}$,
$a_\rho + a_{-\rho} = h\bigl[(1-x) + (1-x^{-1})\bigr]/\bigl[(1-x^{-1})(1-x)\bigr] = h$.
The determinant condition $a_\rho a_{-\rho} - b^2 = -1$ gives
$b^2 = a_\rho a_{-\rho} + 1$, which is the displayed formula for $b$.

A line $\mathbb{C}v_{T_i}$ is an $H_3$-submodule if and only if it is
stable under $\sigma_1$ and $\sigma_2$. It is always $\sigma_1$-stable,
and it is $\sigma_2$-stable exactly when the off-diagonal entry in its
column vanishes. Both off-diagonal entries equal $b$. Hence the two
$H_2$-channels are $H_3$-submodules, that is, they decouple, if and
only if $b = 0$.

*Frobenius reciprocity.* For a subalgebra $B \subset A$ of split
semisimple algebras, $\mathrm{Hom}_B(\mathrm{Res}\,V, W) \cong
\mathrm{Hom}_A(V, \mathrm{Ind}\,W)$ with $\mathrm{Ind}\,W = A \otimes_B W$.
Taking $V = V_{(2,1)}$ and $W = V_{(2)}$, the left side has dimension
equal to the multiplicity of $V_{(2)}$ in $V_{(2,1)}\!\downarrow$, which
is $1$ by the branching rule. Independently, adding a box to $(2)$ gives
$\mathrm{Ind}\,V_{(2)} = V_{(3)} \oplus V_{(2,1)}$, in which $V_{(2,1)}$
occurs once. Both sides equal $1$. The same argument with
$W = V_{(1,1)}$ gives multiplicity $1$, so each one-dimensional
irreducible representation of $H_2(q)$ occurs exactly once in the
restriction. $\square$
