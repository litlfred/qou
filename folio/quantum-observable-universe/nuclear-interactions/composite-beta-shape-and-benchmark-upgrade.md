Let $R$ be a strict linearly ordered commutative ring. For a dimensionless Coulomb coupling $u \in R$, define the cleared uniform-sphere surface finite-nuclear-size polynomials $L_{0,\mathrm{cl}}^{\mathrm{surf}}(u) = 10 - u^2$, $L_{0,\mathrm{cl}}^{\mathrm{Wilk}}(u) = 60 - 13 u^2$, and $L_{1,\mathrm{cl}}^{\mathrm{surf}}(u) = 280 - 3 u^2$, and for momenta $(a, b) \in R^2$ and centrifugal ratio $\lambda_2 \in R$ define the first-forbidden unique ($1\mathrm{u}$, $\Delta J = 2$, $\Delta\pi = -$) shape-factor polynomial $C_{1\mathrm{u}}(a, b, \lambda_2) = a^2 + \lambda_2 b^2$ [@behrens-buhring1971; @behrens-buhring1982]. For a free-neutron release $Q_n \in R$ and isobaric binding increments $(\Delta B_{\mathrm{star}}, \Delta E_{\mathrm{Wig,kin}}, \Delta B_{\mathrm{pair,sh}}, \Delta E_{\mathrm{Coul}}) \in R^4$, define the three-dimensional composite $\beta^-$ release $Q_{\beta^-}^{3\mathrm{D}} = Q_n + \Delta B_{\mathrm{star}} + \Delta E_{\mathrm{Wig,kin}} + \Delta B_{\mathrm{pair,sh}} - \Delta E_{\mathrm{Coul}}$.

1. (Uniform-sphere radial Dirac polynomials, $+\tfrac{5}{56} u^2$ centrifugal $\lambda_2$ enhancement, Rose screening shift, and dressed half-life shortening.) *The cleared $k = 1$ and $k = 2$ surface factors satisfy Wilkinson's surface-plus-curvature decomposition and the cross-multiplied centrifugal finite-size identity [@behrens-buhring1971; @wilkinson1982]*
   $$
     6\,L_{0,\mathrm{cl}}^{\mathrm{surf}}(u) - 7 u^2 = L_{0,\mathrm{cl}}^{\mathrm{Wilk}}(u),
     \qquad
     56\,L_{0,\mathrm{cl}}^{\mathrm{surf}}(u) + 50 u^2 = 2\,L_{1,\mathrm{cl}}^{\mathrm{surf}}(u),
   $$
   *so whenever $u \neq 0$, $56\,L_{0,\mathrm{cl}}^{\mathrm{surf}}(u) < 2\,L_{1,\mathrm{cl}}^{\mathrm{surf}}(u)$ (corresponding over a field of characteristic zero to $\bigl(1 - \tfrac{3}{280} u^2\bigr) - \bigl(1 - \tfrac{1}{10} u^2\bigr) = +\tfrac{25}{280} u^2 = +\tfrac{5}{56} u^2 > 0$). Decomposing $\lambda_2 = \lambda_2^{\mathrm{pt}} + \delta\lambda_2$ gives $C_{1\mathrm{u}}(a, b, \lambda_2^{\mathrm{pt}} + \delta\lambda_2) = C_{1\mathrm{u}}(a, b, \lambda_2^{\mathrm{pt}}) + \delta\lambda_2 b^2$, which strictly exceeds $C_{1\mathrm{u}}(a, b, \lambda_2^{\mathrm{pt}})$ whenever $b \neq 0$ and $\delta\lambda_2 > 0$, while shifting total electron energy $W \mapsto W - V_0$ by an atomic screening potential $V_0 \in R$ [@rose1936] shifts squared momentum as $(W - V_0)^2 - 1 = (W^2 - 1) - V_0(2 W - V_0)$. Moreover, if bare and dressed half-lives $(t_{\mathrm{bare}}, t_{\mathrm{dressed}}) \in R^2$ satisfy $t_{\mathrm{bare}}\,f_{\mathrm{bare}} = \mathcal{K}_\beta$ and $t_{\mathrm{dressed}}(f_{\mathrm{bare}} + \delta f_{\mathrm{FNS}})(1 + \delta_{\mathrm{rad}}) = \mathcal{K}_\beta$ [@behrens-buhring1982; @sirlin1967] with $\mathcal{K}_\beta > 0$, $f_{\mathrm{bare}} > 0$, $\delta f_{\mathrm{FNS}} \ge 0$, $\delta_{\mathrm{rad}} \ge 0$, and $\delta f_{\mathrm{FNS}} + f_{\mathrm{bare}}\,\delta_{\mathrm{rad}} + \delta f_{\mathrm{FNS}}\,\delta_{\mathrm{rad}} > 0$, then $0 < t_{\mathrm{dressed}} < t_{\mathrm{bare}}$.*

2. (Thermodynamic $1\mathrm{D} \to 3\mathrm{D}$ replacement identity, universal $+16$ Wigner $\mathrm{SU}(4)$ linear-cusp excess, and six-benchmark supermultiplet steps.) *For every one-dimensional transfer-matrix estimate $Q_{\mathrm{TM}} \in R$,*
   $$
     Q_{\beta^-}^{3\mathrm{D}} - Q_{\mathrm{TM}}
     = (Q_n - Q_{\mathrm{TM}}) + \Delta B_{\mathrm{star}} + \Delta E_{\mathrm{Wig,kin}} + \Delta B_{\mathrm{pair,sh}} - \Delta E_{\mathrm{Coul}},
   $$
   *and at a mirror doublet ($\Delta B_{\mathrm{star}} = \Delta E_{\mathrm{Wig,kin}} = \Delta B_{\mathrm{pair,sh}} = 0$), $Q_{\beta^-}^{3\mathrm{D}} = Q_n - \Delta E_{\mathrm{Coul}}$. For cleared four-row Wigner $\mathrm{SU}(4)$ isospin Casimir $W_4(d) = d^2 + 8 d$ ($d = N - Z = 2 T$) and quadratic projection $Z_4(d) = d^2$ ($= 4 T_z^2$) [@wigner1937], every isobaric $\beta^-$ step $d \mapsto d - 2$ satisfies*
   $$
     \bigl(W_4(d) - W_4(d - 2)\bigr) - \bigl(Z_4(d) - Z_4(d - 2)\bigr) = 16.
   $$
   *On sorted four-row spin--isospin Young diagrams $\lambda_1 \ge \lambda_2 \ge \lambda_3 \ge \lambda_4$ with cleared Racah quadratic Casimir $4 C_2(\lambda) = 4(\lambda_1^2 + \lambda_2^2 + \lambda_3^2 + \lambda_4^2) + 4(3\lambda_1 + \lambda_2 - \lambda_3 - 3\lambda_4) - (\lambda_1 + \lambda_2 + \lambda_3 + \lambda_4)^2$, every $(k + 1, k + 1, k, k)$ diagram ($k \in \mathbb{Z}$, encompassing both even--even $(2k, 2k + 2)$ at $T = 1, S = 0$ and self-conjugate odd--odd $(2k + 1, 2k + 1)$ at $T = 0, S = 1$ inside the $6 = (1, 0, 0)$ of $\mathrm{SU}(4)$) has $4 C_2(k + 1, k + 1, k, k) = 20$, and across the six benchmark pairs $[(1, 2), (6, 8), (27, 33), (38, 52), (55, 82), (83, 127)]$, the ground-supermultiplet differences $4\Delta C_2^{\mathrm{SU}(4)}(Z, N) = 4 C_2(Z, N) - 4 C_2(Z + 1, N - 1)$ equal $[0, 0, 48, 56, 120, 200]$.*

3. (Coordinate-free rank-$2$ Fermi-hop Schur expansion, single-step degree-$4$ radial-star telescoping, and strict $3\mathrm{D}$ exothermicity.) *For any two-orbital Fermi-surface resolvent entries $(g_{PP}, g_{PN}, g_{NP}, g_{NN}) \in R^4$, the rank-$2$ Schur determinant polynomial $\mathcal{S}_2(g_{PP}, g_{PN}, g_{NP}, g_{NN}) = (1 + g_{PP})(1 - g_{NN}) + g_{PN} g_{NP}$ expands as*
   $$
     \mathcal{S}_2(g_{PP}, g_{PN}, g_{NP}, g_{NN})
     = 1 + (g_{PP} - g_{NN}) - (g_{PP} g_{NN} - g_{PN} g_{NP}),
   $$
   *while for the cleared degree-$4$ radial-star strong-binding polynomial $P_{\mathrm{cl}}(g, c, u_\star) = g^4 c_0 + g^3 c_1 u_\star + g^2 c_2 u_\star^2 + g c_3 u_\star^3 + c_4 u_\star^4$, advancing intra-star proton occupancy $u_\star \mapsto u_\star + 1$ cancels $g^4 c_0$ and telescopes to*
   $$
     P_{\mathrm{cl}}(g, c, u_\star + 1) - P_{\mathrm{cl}}(g, c, u_\star)
     = g^3 c_1 + (2 u_\star + 1) g^2 c_2 + (3 u_\star^2 + 3 u_\star + 1) g c_3 + (4 u_\star^3 + 6 u_\star^2 + 4 u_\star + 1) c_4.
   $$
   *Whenever $\Delta E_{\mathrm{Coul}} < Q_n + \Delta B_{\mathrm{star}} + \Delta E_{\mathrm{Wig,kin}} + \Delta B_{\mathrm{pair,sh}}$, the composite release is strictly exothermic, $0 < Q_{\beta^-}^{3\mathrm{D}}$.*
