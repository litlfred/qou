Let $R$ be a strict linearly ordered commutative ring, let $n, m, Z, N \in \mathbb{N}$ satisfy $0 < m < n + 1$, and let $\Delta_{\mathrm{pair}}, \delta_{np}, c_0, a, w, s_{\mathrm{cusp}}, s_{\mathrm{in},N}, s_{\mathrm{out},Z} \in R$ satisfy $0 < \delta_{np} < 2\Delta_{\mathrm{pair}}$, $0 < s_{\mathrm{cusp}}$, $2 < w$, $w\,a = s_{\mathrm{cusp}}$, and $s_{\mathrm{in},N} < s_{\mathrm{out},Z}$ ([Quantum Observable Universe](#def:quantum-observable-universe), [categorical Lagrangian](#def:categorical-lagrangian), [aether deformation parameter](#def:aether-parameter)):

1. *:refterm[Nilsson quadrupole subshell trace-zero law]{#nilsson-quadrupole-trace-zero} and open-subshell prolate gain.* For a spherical spin--orbit subshell of half-integer angular momentum $j = n + \tfrac{1}{2}$ ($2j = 2n + 1$, [Jones--Wenzl ribbon spin--orbit shape](#prop:framing-spin-orbit-belt-scale)) [@mayer1949; @haxel-jensen-suess1949] split under axial quadrupole deformation into $n + 1$ Kramers doublets with doubled axial projection $2\Omega_k = 2k + 1$ ($k = 0, \dots, n$) [@nilsson1955], the cleared quadrupole splitting weight $q_2(n, k) := 3(2k + 1)^2 - (2n + 1)(2n + 3) \in R$ vanishes identically when summed across the closed $j$-subshell and is strictly negative across the lowest $m$ prolate-downsloping Kramers doublets of every open partial filling $0 < m < n + 1$:
$$
\sum_{k = 0}^{n} q_2(n, k) = 0,
\qquad
\sum_{k = 0}^{m - 1} q_2(n, k) < 0.
$$

2. *:refterm[Gallagher--Moszkowski odd-odd residual pairing]{#gallagher-moszkowski-pairing} $\alpha$-step cancellation and isobaric $\beta^-$ staggering reduction.* Define the four-parity nuclear pairing functional $\Pi_{\mathrm{pair}}(\delta_{\mathrm{ee}}, \delta_{\mathrm{oo}}; b_Z, b_N) \in R$ over parity indicators $(b_Z, b_N) \in \{\mathrm{true}, \mathrm{false}\}^2$ by $\delta_{\mathrm{ee}}$ when $(b_Z, b_N) = (\mathrm{true}, \mathrm{true})$, $\delta_{\mathrm{oo}}$ when $(b_Z, b_N) = (\mathrm{false}, \mathrm{false})$, and $0$ on mixed parity [@bohr-mottelson-pines1958]. Setting $\delta_{\mathrm{ee}} = \Delta_{\mathrm{pair}}$ and $\delta_{\mathrm{oo}} = -\Delta_{\mathrm{pair}} + \delta_{np}$ with attractive spin-aligned proton--neutron residual pairing $\delta_{np}$ [@gallagher-moszkowski1958] cancels identically along every $\alpha$-decay parity step $(Z + 2, N + 2) \to (Z, N)$ ([demand stability](#prop:demand-stability)) while strictly reducing even-$A$ odd-odd versus even-even isobaric staggering:
$$
\Pi_{\mathrm{pair}}\bigl(\Delta_{\mathrm{pair}}, -\Delta_{\mathrm{pair}} + \delta_{np};\, (Z + 2)\bmod 2 = 0,\, (N + 2)\bmod 2 = 0\bigr) - \Pi_{\mathrm{pair}}\bigl(\Delta_{\mathrm{pair}}, -\Delta_{\mathrm{pair}} + \delta_{np};\, Z\bmod 2 = 0,\, N\bmod 2 = 0\bigr) = 0,
$$
$$
\Pi_{\mathrm{pair}}(\Delta_{\mathrm{pair}}, -\Delta_{\mathrm{pair}} + \delta_{np};\, \mathrm{false}, \mathrm{false}) - \Pi_{\mathrm{pair}}(\Delta_{\mathrm{pair}}, -\Delta_{\mathrm{pair}} + \delta_{np};\, \mathrm{true}, \mathrm{true}) = -(2\Delta_{\mathrm{pair}} - \delta_{np}),
\qquad
0 < 2\Delta_{\mathrm{pair}} - \delta_{np} < 2\Delta_{\mathrm{pair}}.
$$

3. *:refterm[Trans-magic closed-shell cliff under-prediction]{#trans-magic-cliff-asymmetry} by smeared quadratic envelopes.* For the smooth quadratic magic-shell envelope $S_{\mathrm{quad}}(d) := c_0 - a\,d^2$ ($d \in \mathbb{Z}$) whose chord slope over smearing width $w > 2$ matches the sharp piecewise cusp slope $w\,a = s_{\mathrm{cusp}} > 0$ [@strutinsky1967], the discrete two-nucleon $\alpha$-cliff jump across $d \in \{-2, 0, +2\}$ strictly under-predicts the sharp piecewise cusp jump $4\,s_{\mathrm{cusp}}$, while particle--hole slope asymmetry $s_{\mathrm{in},N} < s_{\mathrm{out},Z}$ yields a strictly positive net trans-magic two-nucleon shift:
$$
\bigl(S_{\mathrm{quad}}(0) - S_{\mathrm{quad}}(2)\bigr) - \bigl(S_{\mathrm{quad}}(-2) - S_{\mathrm{quad}}(0)\bigr) < 4\,s_{\mathrm{cusp}},
\qquad
0 < 2\,(s_{\mathrm{out},Z} - s_{\mathrm{in},N}).
$$
