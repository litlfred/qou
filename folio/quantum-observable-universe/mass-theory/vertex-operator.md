Let $(\mathbf{C}, \varTheta, G, \mathcal{S})$ be a QOU, let $\mathcal{S}_p \cong \mathbb{P}^1(\mathbb{C})$ be the :refterm[exceptional divisor]{#exceptional-divisor} at a :refterm[brane]{#brane} point $p$, and let $\mathcal{R}_p$ be the :refterm[Reeb bundle]{#reeb-bundle} over $\mathcal{S}_p$.

The **:defterm[vertex operator algebra]{#vertex-operator}** at $p$ is the triple $(V, Y, |0\rangle)$, with the vacuum state written in :refterm[categorical bra–ket notation]{#categorical-bra-ket} on the weight-zero carrier $A_0 \subseteq V$. The $\mathbb{Z}_{\geq 0}$-graded state space is the brane tower:

$$
  V = \bigoplus_{n \geq 0} V_n, \qquad V_n = A_n = J^n(A_0),
$$

where $A_0 = \mathcal{O}(\mathrm{SU}_q(2))$ and $J^n$ is the $n$-th jet prolongation. The grading $n$ is the conformal weight, defined as the eigenvalue of the zero-mode Reeb charge operator $L_0 = \xi_q^{(0)}$, the weight derivation of the grading; its eigenvalue is the charge in the reading of the [charge circle](#def:reeb-charge-circle).

The map $Y \colon V \longrightarrow (\mathrm{End}V)[\![z, z^{-1}]\!]$ assigns to each state $a \in V_n$ the **vertex operator**:

$$
  Y(a, z) = \sum_{m \in \mathbb{Z}} a_m z^{-m-1},
$$

where the modes $a_m \in \mathrm{End}V$ derive from the $R$-matrix insertion:

$$
  a_m = \oint_{|z| = 1} Y(a, z) z^m \frac{dz}{2\pi i} = \mathrm{tr}_M\!\bigl(\check{R}_{(a)} z^m\bigr).
$$

Here $\check{R}_{(a)} = P \circ \mathcal{R}$ applies the braid operator to the state $a$, and $\mathrm{tr}_M$ is the Markov trace.

The vacuum is the unknot unit ket $|0\rangle \in \operatorname{Hom}_{\mathbf{C}}(\mathbf{1}, A_0)$, transporting under the fibre functor to $1 \in A_0$. The translation operator $T = L_{-1} = j \colon A_n \to A_{n+1}$ advances one level in the brane tower.
