Let $R$ be a strictly ordered commutative ring, let $q, q^{-1} \in R$ satisfy $q\cdot q^{-1} = 1$ with skein step $h := q - q^{-1}$ and balanced quantum integers $[2]_q := q + q^{-1}$ and $[3]_q := q^2 + 1 + q^{-2}$ in a :refterm[quantum observable universe]{#meqou-foundations:quantum-observable-universe} ([Quantum Observable Universe](#meqou-foundations:def:quantum-observable-universe)), let $y_V, y_W \in R$ satisfy $2y_V + 3y_W = 0$ and $\bigl(2(y_V + 3y_W)\bigr)^2 = 1$, let $K, f_C, V^2, g_A^{(0)}, \delta_{\mathrm{out}}, \Delta_R^V, \delta_{\mathrm{RC}}^\lambda, \mathcal{F}t_{\mathrm{rad}}, \mathcal{F}t_{\mathrm{tree}} \in R$ satisfy $\mathcal{F}t_{\mathrm{rad}} > 0$, $1 + \delta_{\mathrm{out}} > 0$, $\Delta_R^V > 0$, $g_A^{(0)} > 0$, $\delta_{\mathrm{RC}}^\lambda > 0$, and $\mathcal{F}t_{\mathrm{rad}}(1 + \Delta_R^V) = \mathcal{F}t_{\mathrm{tree}}$, and let $M_{\mathrm{nuc}}^{\mathrm{par}}, M_{\mathrm{nuc}}^{\mathrm{dau}}, m_e \in R$, $B_e \colon \mathbb{N} \to R$, and $Z \in \mathbb{N}$ satisfy $B_e(Z) < B_e(Z + 1)$ and $\bigl(M_{\mathrm{atom}}^{\mathrm{par}}(Z + 1) - M_{\mathrm{atom}}^{\mathrm{dau}}(Z)\bigr) - 2m_e > 0$ where $M_{\mathrm{atom}}(M_{\mathrm{nuc}}, Z) := M_{\mathrm{nuc}} + Z m_e - B_e(Z)$:

1. *Cleared radiative-dressed rate factorization, universal inner-box cancellation, and strict comparative-half-life and lifetime ordering.* Defining the effective inner axial radiative factor $1 + \Delta_R^A := (1 + \Delta_R^V)(1 + \delta_{\mathrm{RC}}^\lambda)^2$, the free-neutron radiative decay-rate kernel $\mathcal{K}_n(g_V, g_A^{(0)}, \delta_{\mathrm{out}}, \Delta_R^V, \delta_{\mathrm{RC}}^\lambda) := (1 + \delta_{\mathrm{out}})(1 + \Delta_R^V)\bigl(g_V^2 + 3(g_A^{(0)})^2(1 + \delta_{\mathrm{RC}}^\lambda)^2\bigr)$, the free-neutron decay width $\Gamma_n := K f_C V^2 \mathcal{K}_n(1, g_A^{(0)}, \delta_{\mathrm{out}}, \Delta_R^V, \delta_{\mathrm{RC}}^\lambda)$, and the superallowed $0^+ \to 0^+$ Fermi rate factor $\Gamma_{0^+ \to 0^+} := 2 K V^2 (1 + \Delta_R^V)$ \cite{sirlin1978,wilkinson1982,marciano-sirlin2006}, one has
$$
(1 + \Delta_R^A) - (1 + \Delta_R^V) = (1 + \Delta_R^V)\,\delta_{\mathrm{RC}}^\lambda(2 + \delta_{\mathrm{RC}}^\lambda), \qquad 2\Gamma_n = f_C(1 + \delta_{\mathrm{out}})\Bigl(1 + 3\bigl(g_A^{(0)}(1 + \delta_{\mathrm{RC}}^\lambda)\bigr)^2\Bigr)\Gamma_{0^+ \to 0^+},
$$
absorbing both the Cabibbo weight $V^2$ and the universal inner $\gamma W$ factor $(1 + \Delta_R^V)$ identically into $\Gamma_{0^+ \to 0^+}$ while retaining $(1 + \delta_{\mathrm{RC}}^\lambda)^2$ \cite{cirigliano-et-al2022}, together with the strict inequalities
$$
\mathcal{F}t_{\mathrm{rad}} < \mathcal{F}t_{\mathrm{tree}}, \qquad \mathcal{K}_n(1, g_A^{(0)}, \delta_{\mathrm{out}}, 0, 0) < \mathcal{K}_n(1, g_A^{(0)}, \delta_{\mathrm{out}}, \Delta_R^V, \delta_{\mathrm{RC}}^\lambda).
$$
2. *Convention-free $\gamma W$ leading-logarithm invariant and Kinoshita--Lee--Nauenberg outer double-logarithm cancellation.* Writing $\bar Q := y_V + y_W$ for the mean quark-doublet charge and $Q_\ell := 2(y_V + 3y_W)$ for the charged-lepton doublet sum, the determinant condition $2y_V + 3y_W = 0$ and neutral-lepton normalization $Q_\ell^2 = 1$ force
$$
-6\bar Q\,Q_\ell = 1, \qquad 3 - 6\bar Q\,Q_\ell = 4,
$$
independent of electric-charge sign convention \cite{sirlin1978,marciano-sirlin2006}. In the cleared relativistic outer electromagnetic integrand \cite{sirlin1967}
$$
\mathcal{G}_{12}(l_M, \pi_2, L, l_u, l_{1-u}, u_1, u_2) := (36 l_M - 9 - 8\pi_2) + 8(L + l_u - 1)(2u_1 - 9 + 6L + 6l_{1-u}) + 2(L + l_u)(24 + u_2 - 24L - 24l_u),
$$
the $+48 L^2$ soft-Bremsstrahlung and $-48 L^2$ virtual vertex-Spence double logarithms in $L = \ln(2E_m)$ cancel identically over $R$ to the affine form
$$
\mathcal{G}_{12} = L(16u_1 + 2u_2 - 72 + 48l_{1-u} - 48l_u) + (36 l_M - 9 - 8\pi_2) + 8(l_u - 1)(2u_1 - 9 + 6l_{1-u}) + 2l_u(24 + u_2 - 24l_u),
$$
and integrating against the normalized relativistic phase-space density $w(u) = 30u^2(1 - u)^2$ over $\mathbb{Q}$ evaluates the normalization, $\ln(2E_m)$ slope, rational offset, and $\pi^2$ coefficient to $(1, -3, \tfrac{81}{10}, -\tfrac{4}{3})$, reproducing $\bar g_{\mathrm{rel}}(M, E_m) = 3\ln(M/(2E_m)) + \tfrac{81}{10} - \tfrac{4}{3}\pi^2$ \cite{sirlin1967}.
3. *$\mathrm{SU}(6)$ constituent Sachs magnetic moments and unconditional positivity of the elastic Born axial-minus-vector shift.* For cleared quark electric charges $(e_{3,u}, e_{3,d}) := (2, -1) \in R^2$, the thrice-cleared constituent nucleon magnetic moments $3\mu_p^{(0)} := 4e_{3,u} - e_{3,d}$ and $3\mu_n^{(0)} := 4e_{3,d} - e_{3,u}$ satisfy $3\mu_p^{(0)} + 3\mu_n^{(0)} = 3\cdot 1$ and $3\mu_p^{(0)} - 3\mu_n^{(0)} = 3\cdot 5$. For the reflection-depleted $\operatorname{Sym}^3$ axial charge $g_A^{(0)}(q) = \tfrac{5}{3}[3]_q/[2]_q^2$, the cleared elastic Born axial-minus-vector numerator $N_{\mathrm{Born}}^{\operatorname{Sym}^3}(q) := 162[2]_q^4 - 75[3]_q^2$ factors over $R$ with strictly positive coefficients and is unconditionally positive:
$$
162[2]_q^4 - 75[3]_q^2 = 3\bigl(29h^4 + 282h^2 + 639\bigr) > 0.
$$
4. *Opposite-sign atomic electron-binding shifts and discrete Thomas--Fermi $Z^7$ convexity.* Relative to the bare-nuclear beta release $Q_\beta^{\mathrm{bare}} := M_{\mathrm{nuc}}^{\mathrm{par}} - M_{\mathrm{nuc}}^{\mathrm{dau}} - m_e$ and single-step atomic binding increment $\Delta B_e(Z) := B_e(Z + 1) - B_e(Z)$, the neutral-atom $\beta^-$ release $Q_{\beta^-}^{\mathrm{atom}}(Z) := M_{\mathrm{atom}}(M_{\mathrm{nuc}}^{\mathrm{par}}, Z) - M_{\mathrm{atom}}(M_{\mathrm{nuc}}^{\mathrm{dau}}, Z + 1)$ and the neutral-atom $\beta^+$ positron release $Q_{\beta^+}^{\mathrm{EC}}(Z) := \bigl(M_{\mathrm{atom}}(M_{\mathrm{nuc}}^{\mathrm{par}}, Z + 1) - M_{\mathrm{atom}}(M_{\mathrm{nuc}}^{\mathrm{dau}}, Z)\bigr) - 2m_e$ obey opposite-sign shifts and strict fifth-power Sargent reduction:
$$
Q_{\beta^-}^{\mathrm{atom}}(Z) = Q_\beta^{\mathrm{bare}} + \Delta B_e(Z), \qquad Q_{\beta^+}^{\mathrm{EC}}(Z) = Q_\beta^{\mathrm{bare}} - \Delta B_e(Z), \qquad \bigl(Q_{\beta^+}^{\mathrm{EC}}(Z)\bigr)^5 < \bigl(Q_\beta^{\mathrm{bare}}\bigr)^5,
$$
while the seventh-power Thomas--Fermi charge scale satisfies $Z^7 < (Z + 1)^7$ and $(Z + 2)^7 - 2(Z + 1)^7 + Z^7 > 0$ in $R$.
