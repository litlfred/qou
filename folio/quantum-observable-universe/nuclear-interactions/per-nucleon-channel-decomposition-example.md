For each channel $c$, the per-nucleon Garside factor $G(c)$ is the Frobenius matrix element of $\Delta_3$ in the $\Delta_3$ eigenvector $v_c$. On the standard representation $S^{(2,1)}$, $\Delta_3^2 = 1$ and $\det \Delta_3 = -1$, so its eigenvalues there are $\pm 1$. Each sum below is a regular (Frobenius) trace, so the $2$-dimensional standard module enters with multiplicity $2$: each standard-channel entry is twice the diagonal entry of the typed product in the $\Delta_3$ eigenbasis of $S^{(2,1)}$.

**:refterm[Proton]{#categorical-proton}** ($\mathfrak{p} = \mathfrak{u}\mathfrak{u}\mathfrak{d}$), crossings:

$$
  \sigma_0(\mathfrak{u}\mathfrak{u}) \times [\sigma_1 - \tfrac{1}{2}h](\mathfrak{u}\mathfrak{d}) \times [\sigma_0 - \tfrac{1}{2}h](\mathfrak{u}\mathfrak{d})
$$

| Channel | $\lambda_c$ | $G_P(c)$ | Numeric at $q_0$ |
|:---:|:---:|:---:|:---:|
| Sym (Trivial) | $q^3$ | $q \cdot \tfrac{1}{2}[2]_q \cdot \tfrac{1}{2}[2]_q$ | $+1.122$ |
| Std $\lambda_1$ (Unconf.) | $-1$ | $\langle v_1, \Delta_3 v_1 \rangle_F$ | $-2.1396$ |
| Std $\lambda_2$ (Conf.) | $+1$ | $\langle v_2, \Delta_3 v_2 \rangle_F$ | $+1.9260$ |
| Alt (Sign) | $-q^{-3}$ | $(-q^{-1}) \cdot (-\tfrac{1}{2}[2]_q)^2$ | $-0.911$ |

**Channel sum:** $a = \sum_c G_P(c) = -h^3/4$.

**:refterm[Neutron]{#categorical-neutron}** ($\mathfrak{n} = \mathfrak{u}\mathfrak{d}\mathfrak{d}$), crossings:

$$
  [\sigma_0 - \tfrac{1}{2}h](\mathfrak{u}\mathfrak{d}) \times [\sigma_1 - h](\mathfrak{d}\mathfrak{d}) \times [\sigma_0 - \tfrac{1}{2}h](\mathfrak{u}\mathfrak{d})
$$

| Channel | $\lambda_c$ | $G_N(c)$ | Numeric at $q_0$ |
|:---:|:---:|:---:|:---:|
| Sym (Trivial) | $q^3$ | $\tfrac{1}{2}[2]_q \cdot q^{-1} \cdot \tfrac{1}{2}[2]_q$ | $+0.9108$ |
| Std $\lambda_1$ (Unconf.) | $-1$ | $\langle v_1, \Delta_3 v_1 \rangle_F$ | $-2.2441$ |
| Std $\lambda_2$ (Conf.) | $+1$ | $\langle v_2, \Delta_3 v_2 \rangle_F$ | $+1.8214$ |
| Alt (Sign) | $-q^{-3}$ | $(-\tfrac{1}{2}[2]_q) \cdot (-q) \cdot (-\tfrac{1}{2}[2]_q)$ | $-1.1221$ |

**Channel sum:** $b = \sum_c G_N(c) = -3(q^2-1)(q^2+1)^2/(4q^3)$.

The values $\{G_P(c), G_N(c)\}$ are algebraic functions of $q$ and determine all nuclear Q-values via the branching factorization.
