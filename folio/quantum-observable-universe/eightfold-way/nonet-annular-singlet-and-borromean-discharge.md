Let $R$ be a commutative ring. On the three-flavour neutral quark--antiquark basis $\{u\bar{u},\, d\bar{d},\, s\bar{s}\}$ of [the meson-octet decomposition](#prop:meson-octet-decomposition), let $E_{\mathbf{1}} \in \mathrm{End}_R(R^3)$ denote the cleared ($3\times$) quark--antiquark cup-cap annihilation operator with every entry equal to $1$, and let $E_{\mathbf{8}} := 3 I_3 - E_{\mathbf{1}}$ denote its traceless complement [@temperley-lieb1971; @martin-saleur1994]. On the two-dimensional mixed-symmetry three-strand Iwahori--Hecke representation $S^{(2,1)}$ over $R$ associated with [the baryon-octet weight diagram](#prop:baryon-octet-decomposition) and [the symmetric Borromean channel](#prop:borromean-decuplet) [@jimbo1986], write $J_2 := \rho_{(2,1)}(\sigma_1^2)$ and $J_3 := \rho_{(2,1)}(\sigma_2 \sigma_1^2 \sigma_2)$ for the cleared ($[2]_q\times$ on $\sigma_2$) Jucys--Murphy braid-twist operators:

1. (Flavour-rank $\delta_F = 3$ cup-cap idempotents and exact traceless-octet annihilation.) *In $\mathrm{End}_R(R^3)$, one has*
   $$
     E_{\mathbf{1}} + E_{\mathbf{8}} = 3 I_3, \qquad
     E_{\mathbf{1}}^2 = 3 E_{\mathbf{1}}, \qquad
     \operatorname{tr}(E_{\mathbf{1}}) = 3, \qquad
     E_{\mathbf{8}}^2 = 3 E_{\mathbf{8}}, \qquad
     \operatorname{tr}(E_{\mathbf{8}}) = 6, \qquad
     E_{\mathbf{1}} E_{\mathbf{8}} = 0 = E_{\mathbf{8}} E_{\mathbf{1}}.
   $$
   *For every amplitude triple $(x_u, x_d, x_s) \in R^3$, $E_{\mathbf{1}}(x_u, x_d, x_s) = (0, 0, 0)$ holds if and only if $x_u + x_d + x_s = 0$; in particular $E_{\mathbf{1}}(1, -1, 0) = (0, 0, 0)$ ($\pi^0$), $E_{\mathbf{1}}(1, 1, -2) = (0, 0, 0)$ ($\eta_8$), and $E_{\mathbf{1}}(1, 1, 1) = (3, 3, 3)$ ($\eta_1$).*

2. (Annular-blob two-gluon $C$-parity gate and vector--pseudoscalar nonet dichotomy.) *Let $g_C \in \{0, 1\}$ denote the colourless two-gluon charge-conjugation selection gate ($g_C = 0$ on the $C = -1$ vector nonet $1^{--}$, $g_C = 1$ on the $C = +1$ pseudoscalar nonet $0^{-+}$), and for any light-quark baseline $m_0 \in R$, strange-quark mass-squared spurion $\Delta_s \in R$, and annular-blob topological seam weight $\kappa_{\mathrm{blob}} \in R$ [@martin-saleur1994], define the cleared ($3\times$) octet--singlet entries $d_8 := 3 m_0 + 4 \Delta_s$, $d_1(g_C) := 3 m_0 + 2 \Delta_s + 9 g_C \kappa_{\mathrm{blob}}$, radical-free off-diagonal square $e_{81,\mathrm{cl}}^2 := 8 \Delta_s^2$, and cleared ($9\times$) characteristic polynomial*
   $$
     P_{g_C}(x) := (3x)^2 - \bigl(d_8 + d_1(g_C)\bigr)(3x) + \bigl(d_8\,d_1(g_C) - e_{81,\mathrm{cl}}^2\bigr) \in R[x].
   $$
   *At $\Delta_s = 0$, $P_{g_C}(x) = (3x - 3m_0)\bigl(3x - (3m_0 + 9 g_C \kappa_{\mathrm{blob}})\bigr)$. For arbitrary $\Delta_s, \kappa_{\mathrm{blob}} \in R$ [@gellmann1962; @okubo1962]:*
   - *In the vector channel ($g_C = 0$), $P_0(x)$ factors identically over $R$ as*
     $$
       P_0(x) = 9(x - m_0)\bigl(x - (m_0 + 2\Delta_s)\bigr),
       \qquad
       d_1(0) - d_8 = -2\Delta_s,
     $$
     *independently of $\kappa_{\mathrm{blob}}$, fixing ideal quark-flavour separation ($m_\omega^2 = m_0$, $m_\phi^2 = m_0 + 2\Delta_s$) with zero free mixing parameters.*
   - *In the pseudoscalar channel ($g_C = 1$), the cleared trace excess, determinant lift above the ideal product $9 m_0(m_0 + 2\Delta_s)$, and singlet--octet diagonal difference satisfy*
     $$
       \bigl(d_8 + d_1(1)\bigr) - (6 m_0 + 6 \Delta_s) = 9 \kappa_{\mathrm{blob}}, \qquad
       d_8\,d_1(1) - e_{81,\mathrm{cl}}^2 = 9 m_0(m_0 + 2\Delta_s) + 9 \kappa_{\mathrm{blob}}(3 m_0 + 4 \Delta_s), \qquad
       d_1(1) - d_8 = 9 \kappa_{\mathrm{blob}} - 2\Delta_s.
     $$

3. (First-order dual-jet multiplicative Borromean propagator scale cancellation and $S^{(2,1)}$ central ribbon twist.) *In the ring of first-order dual jets $R[\varepsilon]/(\varepsilon^2)$, for any proportionality constant $\kappa \in R$, unperturbed Borromean three-strand trace $T_0 \in R$, proton mass $m_{\mathfrak{p}} \in R$, and relative diquark trace perturbation $\varepsilon_{\mathrm{rel}} \in R$ satisfying $\kappa T_0 = m_{\mathfrak{p}}$, the multiplicatively perturbed mass jet $(\kappa + 0\varepsilon)\bigl(T_0 + (T_0 \varepsilon_{\mathrm{rel}})\varepsilon\bigr)$ equals $m_{\mathfrak{p}} + (m_{\mathfrak{p}}\,\varepsilon_{\mathrm{rel}})\varepsilon$, cancelling $(\kappa, T_0)$ identically over $R$. Moreover, for any units $q, q_{1/2} \in R^\times$ satisfying $q_{1/2}^2 = q$, the three-strand central ribbon twist on $S^{(2,1)}$ and inverse half-ribbon scalar satisfy*
   $$
     J_2(q, q^{-1})\,J_3(q, q^{-1}) = I_2,
     \qquad
     (q_{1/2}^{-1})^2 q = 1,
     \qquad
     (q_{1/2}^{-1})^2 = q^{-1}.
   $$

4. (Annular meridian quadrupole holonomy decomposition.) *For any units $q, q_{1/2} \in R^\times$ with $q_{1/2}^2 = q$ and any bare trace-free quadrupole mass shift $\Delta m_{\mathrm{quad}} \in R$ [@cottingham1963], define the positive and inverse strand-$1$ annular meridian holonomy dressings $\Delta m_{\mathrm{quad}}^{(+)} := q\,\Delta m_{\mathrm{quad}}$ and $\Delta m_{\mathrm{quad}}^{(-)} := q^{-1}\Delta m_{\mathrm{quad}}$. Evaluating $\Delta m_{\mathrm{quad}}^{(+)}$ on the bare half-ribbon factor $q_{1/2}^{-1} - 1$ gives $q(q_{1/2}^{-1} - 1) = q_{1/2} - q$, and for every $\Delta m_{\mathrm{quad}} \in R$ the orientation-even curvature excess and orientation-odd separation satisfy*
   $$
     \Delta m_{\mathrm{quad}}^{(+)} + \Delta m_{\mathrm{quad}}^{(-)} - 2\,\Delta m_{\mathrm{quad}}
       = (q_{1/2} - q_{1/2}^{-1})^2\,\Delta m_{\mathrm{quad}},
     \qquad
     \Delta m_{\mathrm{quad}}^{(+)} - \Delta m_{\mathrm{quad}}^{(-)}
       = (q - q^{-1})\,\Delta m_{\mathrm{quad}}.
   $$
