For Item 1, every entry of $E_{\mathbf{1}}$ equals $1$, so $(E_{\mathbf{1}}^2)_{ij} = \sum_{k=1}^3 1 \cdot 1 = 3 = (3 E_{\mathbf{1}})_{ij}$ and $\operatorname{tr}(E_{\mathbf{1}}) = 1 + 1 + 1 = 3$. Setting $E_{\mathbf{8}} = 3 I_3 - E_{\mathbf{1}}$ gives immediately $E_{\mathbf{1}} + E_{\mathbf{8}} = 3 I_3$, $\operatorname{tr}(E_{\mathbf{8}}) = 9 - 3 = 6$, $E_{\mathbf{1}} E_{\mathbf{8}} = 3 E_{\mathbf{1}} - E_{\mathbf{1}}^2 = 0 = E_{\mathbf{8}} E_{\mathbf{1}}$, and $E_{\mathbf{8}}^2 = (3 I_3 - E_{\mathbf{1}})^2 = 9 I_3 - 6 E_{\mathbf{1}} + 3 E_{\mathbf{1}} = 3(3 I_3 - E_{\mathbf{1}}) = 3 E_{\mathbf{8}}$. Acting on $(x_u, x_d, x_s) \in R^3$ yields $E_{\mathbf{1}}(x_u, x_d, x_s) = (s, s, s)$ with $s := x_u + x_d + x_s$, which equals $(0, 0, 0)$ if and only if $x_u + x_d + x_s = 0$; substituting $(1, -1, 0)$, $(1, 1, -2)$, and $(1, 1, 1)$ gives $s = 0$, $s = 0$, and $s = 3$.

For Item 2, at $\Delta_s = 0$ one has $d_8 = 3m_0$, $d_1(g_C) = 3m_0 + 9 g_C \kappa_{\mathrm{blob}}$, and $e_{81,\mathrm{cl}}^2 = 0$, so $P_{g_C}(x) = (3x)^2 - \bigl(6m_0 + 9 g_C \kappa_{\mathrm{blob}}\bigr)(3x) + 3m_0(3m_0 + 9 g_C \kappa_{\mathrm{blob}}) = (3x - 3m_0)\bigl(3x - (3m_0 + 9 g_C \kappa_{\mathrm{blob}})\bigr)$. For general $\Delta_s \in R$ in the vector channel ($g_C = 0$), $d_8 + d_1(0) = (3m_0 + 4\Delta_s) + (3m_0 + 2\Delta_s) = 6m_0 + 6\Delta_s$, $d_1(0) - d_8 = -2\Delta_s$, and
$$
  d_8\,d_1(0) - e_{81,\mathrm{cl}}^2
    = (3m_0 + 4\Delta_s)(3m_0 + 2\Delta_s) - 8\Delta_s^2
    = 9m_0^2 + 18 m_0 \Delta_s
    = 9 m_0(m_0 + 2\Delta_s),
$$
because the $+8\Delta_s^2$ product term and $-8\Delta_s^2$ off-diagonal mixing square cancel identically in $R$; hence $P_0(x) = 9x^2 - 9(2m_0 + 2\Delta_s)x + 9m_0(m_0 + 2\Delta_s) = 9(x - m_0)\bigl(x - (m_0 + 2\Delta_s)\bigr)$. In the pseudoscalar channel ($g_C = 1$), $d_1(1) = d_1(0) + 9\kappa_{\mathrm{blob}}$, so $\bigl(d_8 + d_1(1)\bigr) - (6m_0 + 6\Delta_s) = 9\kappa_{\mathrm{blob}}$, $d_1(1) - d_8 = 9\kappa_{\mathrm{blob}} - 2\Delta_s$, and
$$
  d_8\,d_1(1) - e_{81,\mathrm{cl}}^2
    = \bigl(d_8\,d_1(0) - e_{81,\mathrm{cl}}^2\bigr) + 9\kappa_{\mathrm{blob}}\,d_8
    = 9 m_0(m_0 + 2\Delta_s) + 9\kappa_{\mathrm{blob}}(3m_0 + 4\Delta_s).
$$

For Item 3, multiplication in $R[\varepsilon]/(\varepsilon^2)$ satisfies $(a + b\varepsilon)(c + d\varepsilon) = ac + (ad + bc)\varepsilon$, so $(\kappa + 0\varepsilon)\bigl(T_0 + (T_0 \varepsilon_{\mathrm{rel}})\varepsilon\bigr) = \kappa T_0 + \bigl(\kappa(T_0 \varepsilon_{\mathrm{rel}}) + 0 \cdot T_0\bigr)\varepsilon = m_{\mathfrak{p}} + (m_{\mathfrak{p}}\,\varepsilon_{\mathrm{rel}})\varepsilon$ by $\kappa T_0 = m_{\mathfrak{p}}$. On the two-dimensional module $S^{(2,1)}$ in the upper-triangular basis where $\rho_{(2,1)}(\sigma_1) = \begin{psmallmatrix} -q^{-1} & -1 \\ 0 & q \end{psmallmatrix}$ and $\rho_{(2,1)}(\sigma_2) = \begin{psmallmatrix} q & 0 \\ -1 & -q^{-1} \end{psmallmatrix}$ (both satisfy $\sigma^2 = (q - q^{-1})\sigma + 1$ and the braid relation) with $q q^{-1} = 1$, squaring $\rho_{(2,1)}(\sigma_1)$ yields $J_2 = \begin{psmallmatrix} q^{-2} & -(q - q^{-1}) \\ 0 & q^2 \end{psmallmatrix}$, and conjugating $J_2$ by $\rho_{(2,1)}(\sigma_2)$ gives $J_3 = \begin{psmallmatrix} q^2 & q - q^{-1} \\ 0 & q^{-2} \end{psmallmatrix}$. Multiplying upper-triangular $2 \times 2$ operators gives
$$
  J_2 J_3
    = \begin{pmatrix} q^{-2} q^2 & q^{-2}(q - q^{-1}) - (q - q^{-1})q^{-2} \\ 0 & q^2 q^{-2} \end{pmatrix}
    = \begin{pmatrix} 1 & 0 \\ 0 & 1 \end{pmatrix}
    = I_2.
$$
Furthermore, $q_{1/2} q_{1/2}^{-1} = 1$ and $q_{1/2}^2 = q$ imply $(q_{1/2}^{-1})^2 q = (q_{1/2}^{-1})^2 q_{1/2}^2 = (q_{1/2}^{-1} q_{1/2})^2 = 1$, and multiplying on the right by $q^{-1}$ yields $(q_{1/2}^{-1})^2 = \bigl((q_{1/2}^{-1})^2 q\bigr) q^{-1} = q^{-1}$.

For Item 4, substituting $q = q_{1/2}^2$ and $q_{1/2} q_{1/2}^{-1} = 1$ into $\Delta m_{\mathrm{quad}}^{(+)}(q_{1/2}^{-1} - 1) = q(q_{1/2}^{-1} - 1)$ gives $q_{1/2}^2 q_{1/2}^{-1} - q = q_{1/2}(q_{1/2} q_{1/2}^{-1}) - q = q_{1/2} - q$. For arbitrary $\Delta m_{\mathrm{quad}} \in R$, using $q = q_{1/2}^2$, $q^{-1} = (q_{1/2}^{-1})^2$ from Item 3, and $2 q_{1/2} q_{1/2}^{-1} = 2$ gives
$$
  \Delta m_{\mathrm{quad}}^{(+)} + \Delta m_{\mathrm{quad}}^{(-)} - 2\,\Delta m_{\mathrm{quad}}
    = (q + q^{-1} - 2)\,\Delta m_{\mathrm{quad}}
    = \bigl(q_{1/2}^2 - 2 q_{1/2} q_{1/2}^{-1} + (q_{1/2}^{-1})^2\bigr)\Delta m_{\mathrm{quad}}
    = (q_{1/2} - q_{1/2}^{-1})^2\,\Delta m_{\mathrm{quad}},
$$
while subtracting the two orientations gives $\Delta m_{\mathrm{quad}}^{(+)} - \Delta m_{\mathrm{quad}}^{(-)} = (q - q^{-1})\,\Delta m_{\mathrm{quad}}$.
