For Item 1, squares in the strict linearly ordered commutative ring $R$ satisfy $0 \le u(i)^2$ and $0 \le v(i)^2$, so $0 \le \Omega(i)$ yields $0 \le 4\Omega(i) u(i)^2 v(i)^2$ for every $i \in \{0, \dots, k - 1\}$. At $i = i_0$, $u(i_0) \neq 0$ and $v(i_0) \neq 0$ give $0 < u(i_0)^2$ and $0 < v(i_0)^2$, whence $0 < 4\Omega(i_0) u(i_0)^2 v(i_0)^2$ and therefore $0 < \sum_{i=0}^{k-1} 4\Omega(i) u(i)^2 v(i)^2$. On a single degenerate shell, polynomial expansion in $R$ gives
$$
  S_1 S_3 - S_4 = (\Omega_{\mathrm{sh}} u_{\mathrm{sh}}^3 v_{\mathrm{sh}})(\Omega_{\mathrm{sh}} u_{\mathrm{sh}} v_{\mathrm{sh}}^3) - \Omega_{\mathrm{sh}} u_{\mathrm{sh}}^4 v_{\mathrm{sh}}^4 = \Omega_{\mathrm{sh}}^2 u_{\mathrm{sh}}^4 v_{\mathrm{sh}}^4 - \Omega_{\mathrm{sh}} u_{\mathrm{sh}}^4 v_{\mathrm{sh}}^4 = S_2^2 - S_4 = \Omega_{\mathrm{sh}}(\Omega_{\mathrm{sh}} - 1) u_{\mathrm{sh}}^4 v_{\mathrm{sh}}^4,
$$
and expanding the $\Omega_{\mathrm{sh}}$-cleared pairing difference gives
$$
  -G\bigl(\Omega_{\mathrm{sh}} n_{\mathrm{sh}}(\Omega_{\mathrm{sh}} - n_{\mathrm{sh}}) + n_{\mathrm{sh}}^2\bigr) - G n_{\mathrm{sh}}(\Omega_{\mathrm{sh}} - n_{\mathrm{sh}})
  = -G n_{\mathrm{sh}}\bigl(\Omega_{\mathrm{sh}}^2 - \Omega_{\mathrm{sh}} n_{\mathrm{sh}} + n_{\mathrm{sh}} + \Omega_{\mathrm{sh}} - n_{\mathrm{sh}}\bigr)
  = -\Omega_{\mathrm{sh}}\bigl(G n_{\mathrm{sh}}(\Omega_{\mathrm{sh}} - n_{\mathrm{sh}} + 1)\bigr).
$$
From $0 < \lambda_2$ and $0 < (\Delta N)^2$, strict multiplication positivity gives $0 < \lambda_2 (\Delta N)^2$, so $E_{\mathrm{BCS}} - \lambda_2 (\Delta N)^2 < E_{\mathrm{BCS}}$; combining with $E_{\mathrm{BCS}} - E_{\mathrm{HF}} < \lambda_2 (\Delta N)^2$ gives $E_{\mathrm{BCS}} - \lambda_2 (\Delta N)^2 < E_{\mathrm{HF}}$.

For Item 2, evaluating $P_2^{\mathrm{sp}}$ directly on its Boolean parity branches yields $(\Delta_n - \Delta_p) - (\Delta_p - \Delta_n) = 2(\Delta_n - \Delta_p)$ and $\bigl(-(\Delta_p + \Delta_n) + 2\delta_{\mathrm{GM}}\bigr) - (\Delta_p + \Delta_n) = -2(\Delta_p + \Delta_n - \delta_{\mathrm{GM}})$ in $R$.

For Item 3, $1 \le N$ in $\mathbb{N}$ implies $(Z + 1) + (N - 1) = Z + N$, so $E_{\mathrm{smooth}}((Z + 1) + (N - 1), \bar\beta) = E_{\mathrm{smooth}}(Z + N, \bar\beta)$ cancels identically upon subtraction in $R$. Expanding the quadratic potential difference gives
$$
  (c_0 + c_1 \beta_f + c_2 \beta_f^2) - (c_0 + c_1 \beta_i + c_2 \beta_i^2) = c_1(\beta_f - \beta_i) + c_2(\beta_f + \beta_i)(\beta_f - \beta_i) = \bigl(c_1 + c_2(\beta_i + \beta_f)\bigr)(\beta_f - \beta_i),
$$
and expanding the right-hand side of the variable-stiffness decomposition in $R$ cancels all cross terms $\beta_i \beta_f$ to yield $4 C_f \beta_f^2 - 4 C_i \beta_i^2$.

For Item 4, ring subtraction gives $\bigl(B_\alpha + B_{\mathrm{dau}} - (B_{\mathrm{par}} - \delta E_{\mathrm{block}})\bigr) - \bigl(B_\alpha + B_{\mathrm{dau}} - B_{\mathrm{par}}\bigr) = \delta E_{\mathrm{block}} > 0$, while $Q_{\mathrm{core}} < 0$ implies $Q_{\mathrm{core}} + 0 < 0$.
