Let [$(\mathbf{C}, \varTheta, G, \mathcal{S})$](#ex:c-quantum-universe) be a QOU, let $\mathcal{S}_p \cong \mathbb{P}^1(\mathbb{C})$ be the :refterm[exceptional divisor]{#exceptional-divisor} at a :refterm[brane]{#brane} point $p$, and let $\mathcal{R}_p$ be the :refterm[Reeb bundle]{#reeb-bundle} over $\mathcal{S}_p$.

The **:defterm[vertex operator algebra]{#vertex-operator}** at $p$ is the triple $(V, Y, |0\rangle)$, with the vacuum state written in :refterm[categorical bra–ket notation]{#categorical-bra-ket} on the weight-zero level $V_0 \subseteq V$. The $\mathbb{Z}_{\geq 0}$-graded state space is the Hecke tower on which the modes below act:

$$
  V = \bigoplus_{n \geq 0} V_n, \qquad V_n = H_n,
$$

where $H_n = H_n(q)$ is the Hecke algebra on $n$ strands ($H_0 = H_1$ is the ground ring), and consecutive levels are joined by the inclusions $\iota \colon H_n \hookrightarrow H_{n+1}$. The grading $n$ is the conformal weight, defined as the eigenvalue of the zero-mode Reeb charge operator $L_0 = \xi_q^{(0)}$, the weight derivation of the grading; its eigenvalue is the charge in the reading of the [charge circle](#def:reeb-charge-circle).

The map $Y$ assigns to each state $a$ the **vertex operator**

$$
  Y(a, z) = \sum_{m \in \mathbb{Z}} a_m z^{-m-1},
$$

whose modes act on $V$ level by level: a state $a \in V_{n+1} = H_{n+1}$ has modes that are operators on $V_n = H_n$. Write $\sigma_n \in H_{n+1}$ for the generator on the new strand, so that $\check{R}_{(a)} = a\,\sigma_n$ is the braid operator applied to a state $a \in H_{n+1}$, and $E_n \colon H_{n+1} \to H_n$ for the conditional expectation of the [Jones–Markov trace](#thm:jones-markov-trace): a linear $H_n$-bimodule map, $E_n(\iota(x)\, c\, \iota(y)) = x\, E_n(c)\, y$, with $\mathrm{tr}_{n+1} = \mathrm{tr}_n \circ E_n$. The $m$-th mode is the operator

$$
  a_m \colon H_n \longrightarrow H_n, \qquad a_m(x) = E_n\bigl(a\, \sigma_n^{m}\, \iota(x)\bigr),
$$

for $m \in \mathbb{Z}$; negative powers are polynomials in $\sigma_n$, since $\sigma_n^{-1} = \sigma_n - (q - q^{-1})$, so a mode with $m < 0$ is a combination of the modes with $m \geq 0$. Each mode is a right $H_n$-module map, and nothing makes it commute with left multiplication by $H_n$. The Hecke relation gives $a_{m+2} = (q - q^{-1})\, a_{m+1} + a_m$, so every mode is a combination of the two channel modes $a_0$ and $a_1$. The Markov trace of the insertion is the trace of its mode at the vacuum, $\mathrm{tr}_M\bigl(a\,\sigma_n^{m}\bigr) = \mathrm{tr}_n\bigl(a_m(1)\bigr)$; the scalar $\mathrm{tr}_M\bigl(\check{R}_{(a)} z^m\bigr)$ is a trace and not itself an operator.

The vacuum is the unknot unit ket $|0\rangle \in \operatorname{Hom}_{\mathbf{C}}(\mathbf{1}, V_0)$, transporting under the fibre functor to $1 \in H_0$. The translation operator $T = L_{-1} = \iota \colon V_n \to V_{n+1}$ advances one level in the tower.
