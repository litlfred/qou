The **:defterm[categorical Fourier transform]{#categorical-fourier}** is the linear map

$$
  \mathcal{F}\colon \mathrm{End}_{\mathbf{C}}(A) \;\longrightarrow\; \bigl\{\, \xi \mapsto \mathcal{F}[f](\xi) \in \mathrm{End}(\mathbf{1}) \,\bigr\}, \qquad \mathcal{F}[f](\xi) \;=\; \operatorname{tr}\bigl(\exp_q(i\xi\cdot) \cdot f\bigr),
$$

given by the pairing against the grouplike [$q$-exponential](#def:q-exponential) $\exp_q(i\xi\cdot)$, with $\operatorname{tr}$ the [categorical trace](#def:categorical-trace) assuming the ground ring contains a square root $i$ of $-1$, where $\xi$ ranges over the categorical spectrum $\mathrm{Hom}_{\mathbf{C}}(\mathbf{1}, A^\vee)$. As for the :refterm[categorical Laplace transform]{#categorical-laplace}, each value is a scalar in $\mathrm{End}(\mathbf{1})$. That $\mathcal{F}$ turns $q$-convolution $\ast_q$ into the pointwise product follows from the [conjectured monoidality of $\mathcal{L}$](#conj:categorical-laplace-monoidal).
