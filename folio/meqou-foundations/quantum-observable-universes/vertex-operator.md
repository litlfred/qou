In a QOU, let $\mathcal{S}_p \cong \mathbb{P}^1(\mathbb{C})$ be the :refterm[exceptional divisor]{#exceptional-divisor} at a :refterm[brane]{#meqou-annexes:brane} point $p$, and let $\mathcal{R}_p$ be the :refterm[Reeb bundle]{#reeb-bundle} over $\mathcal{S}_p$.

The **:defterm[vertex operator algebra]{#vertex-operator}** at $p$ is the triple $(V, Y, v_{\mathrm{vac}})$, with the vacuum vector $v_{\mathrm{vac}}$ in the weight-zero level $V_0 \subseteq V$. The $\mathbb{Z}_{\geq 0}$-graded state space is the Hecke tower on which the modes below act:

$$
  V = \bigoplus_{n \geq 0} V_n, \qquad V_n = H_n,
$$

where $H_n = H_n(q)$ is the Hecke algebra on $n$ strands ($H_0 = H_1$ is the ground ring), and consecutive levels are joined by the inclusions $\iota \colon H_n \hookrightarrow H_{n+1}$. The grading $n$ is the conformal weight, defined as the eigenvalue of the zero-mode Reeb weight operator $L_0 = \xi_q^{(0)}$, the weight derivation of the grading. Its eigenvalue is a weight, as on the [time loop](#def:reeb-time-loop), and is not read as electric charge.

The map $Y$ assigns to each state $a$ the **vertex operator**

$$
  Y(a, z) = \sum_{m \in \mathbb{Z}} a_m z^{-m-1},
$$

whose modes act on $V$ level by level: a state $a \in V_{n+1} = H_{n+1}$ has modes that are operators on $V_n = H_n$. Write $\sigma_n \in H_{n+1}$ for the generator on the new strand, so that $\check{R}_{(a)} = a\,\sigma_n$ is the braid operator applied to a state $a \in H_{n+1}$, and $E_n \colon H_{n+1} \to H_n$ for the conditional expectation of the [Jones–Markov trace](#thm:jones-markov-trace): a linear $H_n$-bimodule map, $E_n(\iota(x)\, c\, \iota(y)) = x\, E_n(c)\, y$, with $\mathrm{tr}_{n+1} = \mathrm{tr}_n \circ E_n$. The $m$-th mode is the operator

$$
  a_m \colon H_n \longrightarrow H_n, \qquad a_m(x) = E_n\bigl(a\, \sigma_n^{m}\, \iota(x)\bigr),
$$

for $m \in \mathbb{Z}$. By the Hecke relation, every mode is a combination of the two channel modes $a_0$ and $a_1$ ([properties of the modes](#rem:vertex-operator-modes)).

The vacuum vector is the unknot unit $v_{\mathrm{vac}} \in \operatorname{Hom}_{\mathbf{C}}(\mathbf{1}, V_0)$, transporting under the fibre functor to $1 \in H_0$. The translation operator $T = L_{-1} = \iota \colon V_n \to V_{n+1}$ advances one level in the tower.
