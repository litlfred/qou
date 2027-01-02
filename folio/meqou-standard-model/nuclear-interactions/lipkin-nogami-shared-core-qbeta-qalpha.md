Let $R$ be a strict linearly ordered commutative ring, let $k \in \mathbb{N}$ and $\Omega, u, v : \{0, \dots, k - 1\} \to R$ satisfy $0 \le \Omega(i)$ for every $i$ together with $0 < \Omega(i_0)$, $u(i_0) \neq 0$, and $v(i_0) \neq 0$ at some index $i_0$, let $G, \Omega_{\mathrm{sh}}, n_{\mathrm{sh}}, u_{\mathrm{sh}}, v_{\mathrm{sh}} \in R$ be arbitrary, let $E_{\mathrm{HF}}, E_{\mathrm{BCS}}, \lambda_2, (\Delta N)^2 \in R$ satisfy $0 < \lambda_2$, $0 < (\Delta N)^2$, and $E_{\mathrm{BCS}} - E_{\mathrm{HF}} < \lambda_2 (\Delta N)^2$, let $\Delta_p, \Delta_n, \delta_{\mathrm{GM}} \in R$ be arbitrary, let $E_{\mathrm{smooth}} : \mathbb{N} \to R \to R$ and $B_{\mathrm{res}} : \mathbb{N} \to \mathbb{N} \to R$ be arbitrary maps with $Z, N \in \mathbb{N}$ satisfying $1 \le N$, let $\bar\beta, c_0, c_1, c_2, \beta_i, \beta_f, C_i, C_f \in R$ be arbitrary, and let $B_\alpha, B_{\mathrm{dau}}, B_{\mathrm{par}}, \delta E_{\mathrm{block}}, Q_{\mathrm{core}} \in R$ satisfy $0 < \delta E_{\mathrm{block}}$ and $Q_{\mathrm{core}} < 0$ ([Jones--Wenzl ribbon spin--orbit and equatorial belt proposition](#prop:framing-spin-orbit-belt-scale), [Nilsson deformed-shell and odd--odd pairing theorem](#thm:nilsson-deformed-shell-and-oddodd-pairing), [composite $\beta$-decay shape and benchmark theorem](#thm:composite-beta-shape-and-benchmark-upgrade), [Euclidean Cottingham neutron--proton splitting proposition](#prop:cottingham-np-split)):

1. *Strict positivity of BCS particle-number variance, single-shell Pradhan--Nogami--Law seniority-zero recovery, and sub-critical Lipkin--Nogami stabilization.* Define the Kramers particle-number variance $\mathcal{V}(\Omega, u, v) := \sum_{i=0}^{k-1} 4\Omega(i) u(i)^2 v(i)^2 \in R$ and the second-order number-projected energy $E_{\mathrm{LN}}(E_{\mathrm{BCS}}, \lambda_2, (\Delta N)^2) := E_{\mathrm{BCS}} - \lambda_2 (\Delta N)^2 \in R$ \cite{bardeen-cooper-schrieffer1957,bohr-mottelson-pines1958,lipkin1960,nogami1964,pradhan-nogami-law1973}. Then $\mathcal{V}(\Omega, u, v)$ is strictly positive; on any single degenerate shell of Kramers pair capacity $\Omega_{\mathrm{sh}}$ and pair occupancy $n_{\mathrm{sh}}$, the moments $S_1 := \Omega_{\mathrm{sh}} u_{\mathrm{sh}}^3 v_{\mathrm{sh}}$, $S_2 := \Omega_{\mathrm{sh}} u_{\mathrm{sh}}^2 v_{\mathrm{sh}}^2$, $S_3 := \Omega_{\mathrm{sh}} u_{\mathrm{sh}} v_{\mathrm{sh}}^3$, and $S_4 := \Omega_{\mathrm{sh}} u_{\mathrm{sh}}^4 v_{\mathrm{sh}}^4$ satisfy $S_1 S_3 - S_4 = S_2^2 - S_4 = \Omega_{\mathrm{sh}}(\Omega_{\mathrm{sh}} - 1) u_{\mathrm{sh}}^4 v_{\mathrm{sh}}^4$ (fixing $4\lambda_2 = G$) while subtracting $\Omega_{\mathrm{sh}}$-cleared $\lambda_2(\Delta N)^2$ from $\Omega_{\mathrm{sh}}$-cleared BCS energy recovers Racah's seniority-zero eigenvalue $-\Omega_{\mathrm{sh}}\bigl(G n_{\mathrm{sh}}(\Omega_{\mathrm{sh}} - n_{\mathrm{sh}} + 1)\bigr)$ \cite{racah1943,mayer1955}; and $E_{\mathrm{LN}}$ stabilizes pairing strictly below both $E_{\mathrm{BCS}}$ and $E_{\mathrm{HF}}$ even in the sub-critical regime $0 \le E_{\mathrm{BCS}} - E_{\mathrm{HF}} < \lambda_2 (\Delta N)^2$:
   $$
     0 < \sum_{i=0}^{k-1} 4\Omega(i) u(i)^2 v(i)^2, \qquad
     \bigl(-G(\Omega_{\mathrm{sh}} n_{\mathrm{sh}}(\Omega_{\mathrm{sh}} - n_{\mathrm{sh}}) + n_{\mathrm{sh}}^2)\bigr) - G n_{\mathrm{sh}}(\Omega_{\mathrm{sh}} - n_{\mathrm{sh}}) = -\Omega_{\mathrm{sh}}\bigl(G n_{\mathrm{sh}}(\Omega_{\mathrm{sh}} - n_{\mathrm{sh}} + 1)\bigr),
   $$
   $$
     E_{\mathrm{LN}}\bigl(E_{\mathrm{BCS}}, \lambda_2, (\Delta N)^2\bigr) < E_{\mathrm{BCS}} \qquad\text{and}\qquad
     E_{\mathrm{LN}}\bigl(E_{\mathrm{BCS}}, \lambda_2, (\Delta N)^2\bigr) < E_{\mathrm{HF}}.
   $$

2. *Species-resolved four-parity pairing steps across odd-$A$ and even-$A$ isobaric transitions.* Define the twice-cleared species-resolved four-parity pairing map $P_2^{\mathrm{sp}}(\Delta_p, \Delta_n, \delta_{\mathrm{GM}}; \epsilon_Z, \epsilon_N) \in R$ equal to $\Delta_p + \Delta_n$ on $(\mathrm{true}, \mathrm{true})$, $\Delta_p - \Delta_n$ on $(\mathrm{true}, \mathrm{false})$, $\Delta_n - \Delta_p$ on $(\mathrm{false}, \mathrm{true})$, and $-(\Delta_p + \Delta_n) + 2\delta_{\mathrm{GM}}$ on $(\mathrm{false}, \mathrm{false})$ \cite{bohr-mottelson-pines1958,gallagher-moszkowski1958}. Then odd-$A$ and even-$A$ $\beta^-$ parity transitions satisfy:
   $$
     P_2^{\mathrm{sp}}(\Delta_p, \Delta_n, \delta_{\mathrm{GM}}; \mathrm{false}, \mathrm{true}) - P_2^{\mathrm{sp}}(\Delta_p, \Delta_n, \delta_{\mathrm{GM}}; \mathrm{true}, \mathrm{false}) = 2(\Delta_n - \Delta_p),
   $$
   $$
     P_2^{\mathrm{sp}}(\Delta_p, \Delta_n, \delta_{\mathrm{GM}}; \mathrm{false}, \mathrm{false}) - P_2^{\mathrm{sp}}(\Delta_p, \Delta_n, \delta_{\mathrm{GM}}; \mathrm{true}, \mathrm{true}) = -2(\Delta_p + \Delta_n - \delta_{\mathrm{GM}}).
   $$

3. *Shared-$A$-core smooth bulk cancellation and division-free quadratic shape-relaxation identities.* Along $(Z, N) \to (Z + 1, N - 1)$ with $1 \le N$, any shared-core smooth functional $E_{\mathrm{smooth}}(A, \bar\beta)$ cancels identically in $R$, every quadratic deformation potential $E_q(\beta) := c_0 + c_1 \beta + c_2 \beta^2 \in R$ obeys the division-free midpoint derivative law, and variable-stiffness virial stabilization $C_f \beta_f^2 - C_i \beta_i^2$ decomposes in four-times-cleared form \cite{bohr-wheeler1939,nilsson1955,strutinsky1967}:
   $$
     \bigl(E_{\mathrm{smooth}}((Z + 1) + (N - 1), \bar\beta) + B_{\mathrm{res}}(Z + 1, N - 1)\bigr) - \bigl(E_{\mathrm{smooth}}(Z + N, \bar\beta) + B_{\mathrm{res}}(Z, N)\bigr) = B_{\mathrm{res}}(Z + 1, N - 1) - B_{\mathrm{res}}(Z, N),
   $$
   $$
     E_q(\beta_f) - E_q(\beta_i) = \bigl(c_1 + c_2(\beta_i + \beta_f)\bigr)(\beta_f - \beta_i),
   $$
   $$
     4\bigl(C_f \beta_f^2 - C_i \beta_i^2\bigr) = (C_f - C_i)(\beta_i + \beta_f)^2 + 2(C_i + C_f)(\beta_i + \beta_f)(\beta_f - \beta_i) + (C_f - C_i)(\beta_f - \beta_i)^2.
   $$

4. *Pauli four-nucleon particle-core blocking lift on $Q_\alpha$ with closed-core stability preservation.* When an exterior seniority-zero parent pair incurs Pauli blocking repulsion $0 < \delta E_{\mathrm{block}}$ while the closed-core daughter and doubly-magic core ($Q_{\mathrm{core}} < 0$) carry zero exterior blocking \cite{mayer1955}, four-nucleon $\alpha$-release increases strictly by $\delta E_{\mathrm{block}}$ while closed-core $\alpha$-stability is preserved:
   $$
     \bigl(B_\alpha + B_{\mathrm{dau}} - (B_{\mathrm{par}} - \delta E_{\mathrm{block}})\bigr) - \bigl(B_\alpha + B_{\mathrm{dau}} - B_{\mathrm{par}}\bigr) = \delta E_{\mathrm{block}} > 0 \qquad\text{and}\qquad Q_{\mathrm{core}} + 0 < 0.
   $$
