[The truncation conjecture](#conj:sm-gauge-truncation) asks for an embedding of groups. A weaker test uses numbers only. Record for a candidate $G_{\mathrm{arch}}$ the number of fibres it comes from, its rank, its dimension, the order $\gamma$ of the quotient $\Gamma$, and five hypercharges $y_Q, y_u, y_d, y_L, y_e$ in a commutative ring. Ask for rank at least $4$, dimension at least $12$, $\gamma$ dividing $6$, $y_Q \neq 0$, and vanishing gauge and gravitational anomalies. Every group containing the Standard Model group passes the first two conditions. Passing the test does not provide an embedding.

*One fibre fails.* A candidate of rank $1$ and dimension $3$ fails the test. [The $\mathrm{SU}(2)$-emergence theorem](#thm:su2-emergence) gives $G \subseteq \mathrm{SU}(2)$ for a single fibre under its hypotheses, hence rank at most $1$ and dimension at most $3$, which already fails. The Lean record assumes the exact values $1$ and $3$ for a single fibre as a field and does not derive them.

*The anomaly conditions factor.* With the two linear gauge conditions and the gravitational one, $y_L = -3y_Q$, $y_e = 6y_Q$ and $y_d = -2y_Q - y_u$, and over every commutative ring

$$
  6y_Q^3 + 3y_u^3 + 3y_d^3 + 2y_L^3 + y_e^3 = 18\,y_Q\,(2y_Q - y_u)(4y_Q + y_u)
$$

(`sm_chiral_anomaly_polynomial_factorisation`). Over an integral domain of characteristic other than $2$ and $3$ with $y_Q \neq 0$ this leaves $y_u = 2y_Q$ or $y_u = -4y_Q$, the same pattern up to exchanging $u^c$ and $d^c$ \cite{geng-marshak1989}. [The Fermat-cubic proposition](#prop:hypercharge-fermat-cubic) reaches it over $\mathbb{Q}$ without the gravitational condition.

*The quotient is not selected.* The record with rank $4$, dimension $12$ and hypercharges $(1,-4,2,-3,6)$ passes for $\gamma = 1, 2, 3$ and $6$. So the test does not decide between the four global forms \cite{tong2017}.

*What stays open.* The conjecture itself is represented by the structure `SmArchimedeanGaugeTruncationPremise`: a cutoff, and a map from cutoffs to such records whose value at the cutoff passes the test and has at least two fibres. No instance is constructed from the framework. An instance would still only be a statement about numbers, because the record contains no group.
