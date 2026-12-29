Let $R$ be a commutative ring and $A$ an associative $R$-algebra. For a closed strand loop carrying forward, backward, and neutral transport operators $D_+, D_-, D_0 \in A$ twisted by an invertible loop holonomy $u \in R^\times$ ($u\,u^{-1} = 1$), put
$$
D(u) := u\,D_+ + u^{-1} D_- + D_0, \qquad
J_{\mathrm{loop}} := D_+ - D_-, \qquad
K_{\mathrm{stiff}} := D_+ + D_-
$$
These combinations are defined here; for electrical networks on graphs see \cite{weyl1923,lyons-peres2016,dorfler-bullo2013}.

1. *Discrete Byers--Yang holonomy moments and resolvent identity.* The coefficient combinations $D'_1(u) := D_+ - u^{-2} D_-$ and $D'_2(u) := D_+ + u^{-2} D_-$ reduce at trivial holonomy $u = 1$ to $D'_1(1) = J_{\mathrm{loop}}$ and $D'_2(1) = K_{\mathrm{stiff}}$. At every finite invertible holonomy $u \in R^\times$,
$$
D(u) - D(u^{-1}) = (u - u^{-1})\,J_{\mathrm{loop}}, \qquad
D(u) - 2D(1) + D(u^{-1}) = (u + u^{-1} - 2)\,K_{\mathrm{stiff}},
$$
with $(u + u^{-1} - 2)\,u = (u - 1)^2$. Whenever $G_u$ is a left inverse of $z\mathbf{1} - D(u)$ and $G_{u^{-1}}$ is a right inverse of $z\mathbf{1} - D(u^{-1})$,
$$
G_u - G_{u^{-1}} = (u - u^{-1})\,G_u\,J_{\mathrm{loop}}\,G_{u^{-1}},
$$
and for $G_1 \in M_n(R)$, $\mathrm{tr}(G_1 J_{\mathrm{loop}} G_1) = \mathrm{tr}(G_1^2 J_{\mathrm{loop}})$.
2. *Vacuum decoupling and activated spectral $q$-average.* Over a field $K$, for any spectrum $(\lambda_k)_{k \ge 0}$ and weights $(w_k)_{k \ge 0}$ in $K$, the ground mode $k = 0$ vanishes identically in $\sum_{k=0}^{N} w_k (\lambda_k - \lambda_0)^2 (z - \lambda_k)^{-1}$, reducing the sum to the activated ($1 \le k \le N$) spectral resolvent
$$
\mathcal{S}_w(z; N) := \sum_{k=1}^{N} w_k\,(\lambda_k - \lambda_0)^2\,(z - \lambda_k)^{-1}.
$$
For a linear mode ladder $\lambda_k = \lambda_0 + k\Delta$ with geometric weights $w_k = x^{k-1}$, the pole offsets $\Gamma_k := z - \lambda_k = (z - \lambda_0) - k\Delta$ depend on $k$. If every $\Gamma_k^{-1}$ is replaced by one common value $\gamma^{-1}$, $\gamma \ne 0$, the resulting flat-offset sum is $\sum_{k=1}^{N} w_k (\lambda_k - \lambda_0)^2\,\gamma^{-1} = (\Delta^2/\gamma)\,S_2(x, N)$ with $S_2(x, N) := \sum_{k=1}^{N} k^2 x^{k-1}$; this is a comparison sum, not $\mathcal{S}_w(z; N)$ itself, since the $\Gamma_k$ are not all equal when $\Delta \ne 0$.
3. *Exact cubic spectral-pole identity and forward evaluations at $x = q^{-1}$ and $x = q^{-2}$.* Over any commutative ring $R$, for every $N \in \mathbb{N}$ and $x \in R$,
$$
(1 - x)^3 \sum_{k=1}^{N} k^2 x^{k-1} = (1 + x) - x^N\Bigl((N + 1)^2 - (2N^2 + 2N - 1)x + N^2 x^2\Bigr).
$$
Over a field $K$ with $x \ne 1$, the rational spectral multiplier $\mathcal{M}_1(x) := (1 + x)/(1 - x)^3$ satisfies $(1 - x)^3 \mathcal{M}_1(x) = 1 + x$. Putting $\hbar_q := 1 - q^{-1}$ ($q \ne 0, \pm 1$, $1 + q^2 \ne 0$), the linear and quadratic geometric candidates evaluate to
$$
\mathcal{M}_1(q^{-1}) = \frac{1 + q^{-1}}{\hbar_q^3}, \qquad
q\,\mathcal{M}_1(q^{-1}) = \frac{1 + q}{\hbar_q^3}, \qquad
\mathcal{M}_1(q^{-2}) = \frac{1 + q^{-2}}{(1 - q^{-2})^3}, \qquad
\frac{\mathcal{M}_1(q^{-1})}{\mathcal{M}_1(q^{-2})} = \frac{(1 + q^{-1})^4}{1 + q^{-2}}.
$$
**Evaluation at the input $q_0$.** The :refterm[aether deformation parameter]{#aether-parameter} $q_0$ is an input, so the following values are an evaluation of the closed forms above, not part of the proposition. At $q = q_0$,
$$
1954 < \mathcal{M}_1(q^{-1}) < 1955, \qquad
2169 < q\,\mathcal{M}_1(q^{-1}) < 2170, \qquad
271 < \mathcal{M}_1(q^{-2}) < 272.
$$
4. *Invariance of dimensionless multi-port rerouting ratios.* In [the collision-bridge network](#prop:electrical-collision-rewrite-bridge) over a field $K$, substituting $I^2 = I_0^2\,\mathcal{M}_{\mathrm{spec}}$ ($I_0 \ne 0$, $\mathcal{M}_{\mathrm{spec}} \ne 0$) into the Rayleigh current-rerouting energy release $\Delta B_A = I^2\,(R_{\mathrm{sep},A} - R_{\mathrm{joined},A})$ scales the pairwise binding unit $\Delta B_2$ by $\mathcal{M}_{\mathrm{spec}}$ while leaving every dimensionless multi-component resistance-drop ratio strictly invariant:
$$
\frac{I_0^2\,\mathcal{M}_{\mathrm{spec}}\,(R_{\mathrm{sep},A} - R_{\mathrm{joined},A})}{I_0^2\,\mathcal{M}_{\mathrm{spec}}\,(R_{\mathrm{sep},2} - R_{\mathrm{joined},2})} = \frac{R_{\mathrm{sep},A} - R_{\mathrm{joined},A}}{R_{\mathrm{sep},2} - R_{\mathrm{joined},2}} \qquad (R_{\mathrm{sep},2} \ne R_{\mathrm{joined},2}).
$$

**Remark (flux derivatives).** Reading $D(u)$ as a Laurent polynomial in $u$ with coefficients in $A$, the term-by-term formal derivatives are $\partial_u D(u) = D_+ - u^{-2} D_- = D'_1(u)$ and $\partial_u\bigl(u\,\partial_u D(u)\bigr) = D_+ + u^{-2} D_- = D'_2(u)$. Item 1 therefore says that the loop current $J_{\mathrm{loop}}$ and the loop stiffness $K_{\mathrm{stiff}}$ are the first flux derivative and the second logarithmic flux derivative of $D$ at trivial holonomy, the discrete form of the Byers--Yang relation. Item 1 proves the coefficient identities; the derivative reading is the term-by-term computation just given.
