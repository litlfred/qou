The **:defterm[categorical Laplace transform]{#categorical-laplace}** is the linear map

$$
  \mathcal{L}\colon \mathrm{End}_{\mathbf{C}}(A) \;\longrightarrow\; \bigl\{\, s \mapsto \mathcal{L}[f](s) \in \mathrm{End}(\mathbf{1}) \,\bigr\}
$$

defined by the Hopf pairing against the grouplike [$q$-exponential](#def:q-exponential) $\exp_q(-s\cdot) \in G(\mathcal{H}_q)$:

$$
  \mathcal{L}[f](s) \;=\; \operatorname{tr}\bigl(\exp_q(-s\cdot)  \cdot  f\bigr) \;\in\; \mathrm{End}(\mathbf{1}).
$$

For each $s$ the value is a scalar, because the [categorical trace](#def:categorical-trace) $\operatorname{tr}$ takes $\mathrm{End}_{\mathbf{C}}(A)$ to $\mathrm{End}(\mathbf{1})$. That $\mathcal{L}$ is a :refterm[monoidal functor]{#monoidal-functor}, turning $q$-convolution $\ast_q$ into the pointwise product, is [a conjecture](#conj:categorical-laplace-monoidal).
