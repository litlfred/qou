Let $(\mathbf{C}, \varTheta, G, \mathcal{S})$ be a QOU, let $\mathcal{S}_p \cong \mathbb{P}^1(\mathbb{C})$ be the :refterm[exceptional divisor]{#exceptional-divisor} at a :refterm[brane]{#brane} point $p$, and let $\mathcal{R}_p$ be the :refterm[Reeb bundle]{#reeb-bundle} over $\mathcal{S}_p$.

The **:defterm[vertex operator algebra]{#vertex-operator}** at $p$ is the triple $(V, Y, |0\rangle)$, with the vacuum state written in :refterm[categorical bra–ket notation]{#categorical-bra-ket} on the weight-zero carrier $A_0 \subseteq V$. The $\mathbb{Z}_{\geq 0}$-graded state space is the brane tower:

$$
  V = \bigoplus_{n \geq 0} V_n, \qquad V_n = A_n = J^n(A_0),
$$

where $A_0 = \mathcal{O}(\mathrm{SU}_q(2))$ and $J^n$ is the $n$-th jet prolongation. The grading $n$ is the conformal weight, defined as the eigenvalue of the zero-mode Reeb charge operator $L_0 = \xi_q^{(0)}$, the weight derivation of the grading; its eigenvalue is the charge in the reading of the [charge circle](#def:reeb-charge-circle).

The map $Y$ assigns to each state $a$ the **vertex operator**

$$
  Y(a, z) = \sum_{m \in \mathbb{Z}} a_m z^{-m-1},
$$

whose modes are operators on one level of the Hecke tower. Write $\iota \colon H_n \hookrightarrow H_{n+1}$ for the inclusion of the Hecke algebras on $n$ and $n+1$ strands, $\sigma_n \in H_{n+1}$ for the generator on the new strand, so that $\check{R}_{(a)} = a\,\sigma_n$ is the braid operator applied to a state $a \in H_{n+1}$, and $E_n \colon H_{n+1} \to H_n$ for the conditional expectation of the [Jones–Markov trace](#thm:jones-markov-trace): a linear $H_n$-bimodule map, $E_n(\iota(x)\, c\, \iota(y)) = x\, E_n(c)\, y$, with $\mathrm{tr}_{n+1} = \mathrm{tr}_n \circ E_n$. The $m$-th mode is the operator

$$
  a_m \colon H_n \longrightarrow H_n, \qquad a_m(x) = E_n\bigl(a\, \sigma_n^{m}\, \iota(x)\bigr),
$$

for $m \in \mathbb{Z}$; negative powers are polynomials in $\sigma_n$, since $\sigma_n^{-1} = \sigma_n - (q - q^{-1})$. Each mode is a right $H_n$-module map, and nothing makes it commute with left multiplication by $H_n$. The Hecke relation gives $a_{m+2} = (q - q^{-1})\, a_{m+1} + a_m$, so every mode is a combination of the two channel modes $a_0$ and $a_1$. The Markov trace of the insertion is the trace of its mode at the vacuum, $\mathrm{tr}_M\bigl(a\,\sigma_n^{m}\bigr) = \mathrm{tr}_n\bigl(a_m(1)\bigr)$; the scalar $\mathrm{tr}_M\bigl(\check{R}_{(a)} z^m\bigr)$ is a trace and not itself an operator.

The vacuum is the unknot unit ket $|0\rangle \in \operatorname{Hom}_{\mathbf{C}}(\mathbf{1}, A_0)$, transporting under the fibre functor to $1 \in A_0$. The translation operator $T = L_{-1} = j \colon A_n \to A_{n+1}$ advances one level in the brane tower.
