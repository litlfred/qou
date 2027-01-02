The **:defterm[categorical Laplace transform]{#categorical-laplace}** is the linear map

$$
  \mathcal{L}\colon \mathrm{End}_{\mathbf{C}}(A) \;\longrightarrow\; \bigl\{\, s \mapsto \mathcal{L}[f](s) \in \mathrm{End}(\emptystrand) \,\bigr\}
$$

defined by the Hopf pairing against the grouplike [$q$-exponential](#def:q-exponential) $\exp_q(-s\cdot) \in G(\mathcal{H}_q)$:

$$
  \mathcal{L}[f](s) \;=\; \operatorname{tr}\bigl(\exp_q(-s\cdot)  \cdot  f\bigr) \;\in\; \mathrm{End}(\emptystrand).
$$

For each $s$ the value is a scalar, because the [categorical trace](#def:categorical-trace) $\operatorname{tr}$ takes $\mathrm{End}_{\mathbf{C}}(A)$ to $\mathrm{End}(\emptystrand)$.
