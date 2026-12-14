*Let $R$ be a commutative ring and $q \in R^\times$ the aether parameter, with $\hbar_q = 1 - q^{-1}$.*

1. *(One residual unit.) Among rescalings of mass, length and time by integer weights $(m, l, t)$, those fixing both $\hbar$ (weight $m + 2l - t$) and $c$ (weight $l - t$) are exactly $(-l, l, l)$. So after the [Planck normalisation](#rem:energy-scale-planck) one multiplicative group $\mathbb G_m$ of units survives; it acts with weight $+1$ on lengths and, since an energy has dimension $ML^2T^{-2}$, with weight $-l + 2l - 2l = -l$ on energies.*
2. *(Braid rigidity.) Let $\sigma_0, \sigma_1$ in an $R$-algebra satisfy $\sigma_0\sigma_1\sigma_0 = \sigma_1\sigma_0\sigma_1$, with $\sigma_0\sigma_1\sigma_0$ torsion-free over $R$. If the rescaled generators $\lambda_i\sigma_i$ also satisfy the braid relation and $\lambda_0\lambda_1$ is a unit, then $\lambda_0 = \lambda_1$.*
3. *(Hecke rigidity.) If $\sigma^2 = h\sigma + 1$ and $(\lambda\sigma)^2 = h'(\lambda\sigma) + 1$ in an $R$-algebra, then $(\lambda^2 - 1)\cdot 1 = (\lambda h' - \lambda^2 h)\,\sigma$. If $1$ and $\sigma$ are linearly independent over $R$ this forces $\lambda^2 = 1$, so over a domain $\lambda = \pm 1$, and the sign $\lambda = -1$ sends $h \mapsto -h$: the eigenvalues $(q, -q^{-1})$ of $\sigma$ become $(-q, q^{-1})$, that is $q \mapsto -q$.*
4. *(Thermal time and pressure.) With quantum temperature $T_q = \hbar_q$, put $\tau_q = 1/T_q$ and let $P = q + q^{-1} - 2$ be the Reeb pressure. Then $\tau_q^2\,P = q$.*

*Consequently the braid and Hecke relations leave no continuous scale on the generators: the Hecke relation admits only the sign rescaling, which acts on the parameter by $q \mapsto -q$, and together with the bar involution $q \mapsto q^{-1}$ it generates $\{q, q^{-1}, -q, -q^{-1}\}$.*

Reading (not part of the statement): CAL-1 fixes the residual unit, the [calibration lengths](#prop:calibration-lengths) are its weight-one values, and $\tau_q$ is read as the KMS thermal time.
