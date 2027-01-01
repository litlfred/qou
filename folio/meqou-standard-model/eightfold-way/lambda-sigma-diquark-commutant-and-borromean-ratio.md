*Let $R$ be a commutative ring and $q, q^{-1} \in R$. Model $\sigma_1$ on $S^{(2,1)}$ by the matrix $\sigma_1 = \begin{pmatrix} -q^{-1} & -1 \\ 0 & q \end{pmatrix}$, and let $V = \sigma_1\sigma_2^{-1}$ in the same model. Write $\tilde P_\Lambda = q - \sigma_1$ and $\tilde P_{\Sigma^0} = \sigma_1 + q^{-1}$; these are the diquark projectors of [the proof of the octet proposition](#prf:baryon-octet-decomposition) multiplied by $[2]_q = q + q^{-1}$. Then:*

1. *$\alpha\tilde P_\Lambda + \beta\tilde P_{\Sigma^0} = 0$ holds exactly when $\alpha[2]_q = 0$, $\beta[2]_q = 0$ and $\alpha = \beta$. If $[2]_q$ is a unit, it holds only for $\alpha = \beta = 0$ (`diquark_projectors_linear_independent`). Every combination $\alpha\tilde P_\Lambda + \beta\tilde P_{\Sigma^0}$ commutes with $\sigma_1$ (`span_diquark_projectors_commutes_sigma1`).*
2. *If a $2 \times 2$ matrix $M$ commutes with $\sigma_1$, then $[2]_q M = M_{00}\tilde P_\Lambda + M_{11}\tilde P_{\Sigma^0}$. If moreover $u[2]_q = 1$ for some $u \in R$, then $M$ commutes with $\sigma_1$ if and only if $M = uM_{00}\tilde P_\Lambda + uM_{11}\tilde P_{\Sigma^0}$, and if and only if $M$ is a combination of $\tilde P_\Lambda$ and $\tilde P_{\Sigma^0}$ with unique coefficients (`commutant_h2_iff_unique_diquark_projector_comb`).*

*Now assume $q q^{-1} = 1$.*

3. *The one-crossing splitting $\operatorname{tr}(\tilde P_{\Sigma^0}\sigma_1) - \operatorname{tr}(\tilde P_\Lambda\sigma_1)$ and the exchange splitting $\operatorname{tr}(\tilde P_\Lambda e) - \operatorname{tr}(\tilde P_{\Sigma^0} e)$, with $e = q - \sigma_1$, both equal $[2]_q^2$.*
4. *The Borromean splitting is a fixed multiple of the one-crossing splitting:*
$$
q^5(q^2+1)^2\,\bigl(\operatorname{tr}(\tilde P_\Lambda V^3) - \operatorname{tr}(\tilde P_{\Sigma^0} V^3)\bigr)
= (q^2-1)^3(q^4+1)(q^4+q^2+1)\,\bigl(\operatorname{tr}(\tilde P_{\Sigma^0}\sigma_1) - \operatorname{tr}(\tilde P_\Lambda\sigma_1)\bigr).
$$
5. *For $H = \alpha\sigma_1 + \beta V^3$ with any $\alpha, \beta \in R$, $\operatorname{tr}(\tilde P_{\Sigma^0}H) - \operatorname{tr}(\tilde P_\Lambda H) = \alpha[2]_q^2 - \beta\,(q - q^{-1})^3(q^2 + q^{-2})[3]_q$ (`borromean_v3_to_one_crossing_hyperfine_ratio`).*
6. *Over a strictly ordered commutative ring with $1 < q$, both coefficients $(q^2-1)^3(q^4+1)(q^4+q^2+1)$ and $q^5(q^2+1)^2$ in item 4 are positive (`borromean_to_one_crossing_ratio_pos_of_gt_one`).*

Items 1 and 2 say that, once $[2]_q$ is a unit, the operators on $S^{(2,1)}$ that commute with the diquark exchange are exactly the combinations of the two projectors of [the octet proposition](#prop:baryon-octet-decomposition). So any $\Lambda$–$\Sigma^0$ splitting built from such an operator has two parameters. Item 4 removes the freedom between the two braid channels: their splittings stand in a ratio that depends on $q$ only.

> **Scope.** Item 2 without a unit gives only one direction: commuting with $\sigma_1$ implies the cleared decomposition. The matrices of $\sigma_1$ and $V$ are one explicit two-dimensional model of $S^{(2,1)}$; it is triangular, while [the proof of the octet proposition](#prf:baryon-octet-decomposition) uses a basis in which $\sigma_1$ is diagonal. When $[2]_q$ is a unit, a change of basis makes $\sigma_1$ diagonal in this model, and all traces agree with those of the octet proof ([the $(2,1)$ block, item 4](#prop:hook-block-of-three-strands)). The octet proof also normalises the upper right entry of $\sigma_2$ to $1$; that basis exists exactly when $[3]_q$ is a unit. Items 1 to 6 are stated for the triangular model. The coefficients $\alpha, \beta$ of the two-channel operator are free; the statement does not fix them. No trace is identified with a mass here.
