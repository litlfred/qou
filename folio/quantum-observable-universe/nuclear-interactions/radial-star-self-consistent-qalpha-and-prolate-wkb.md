Let $R$ be a commutative ring. For natural proton and neutron counts $(Z, N) \in \mathbb{N}^2$, define the unpaired nucleon count $u(Z, N) = (Z \bmod 2) + (N \bmod 2) \in \{0, 1, 2\}$ and the Kramers pairing sign $\varepsilon_{\mathrm{pair}}(Z, N) \in R$ equal to $1$ when $u(Z, N) = 0$, $-1$ when $u(Z, N) = 2$, and $0$ otherwise. For any binding law $B : \mathbb{Z} \times \mathbb{Z} \to R$, write $Q_\alpha^{\mathrm{self}}(B; Z, N) = B(Z - 2, N - 2) + B(2, 2) - B(Z, N)$ for the self-consistent four-nucleon $\alpha$-decay energy release.

1. (Kramers pairing invariance and smooth mass-envelope factorization along the $\alpha$-line.) *For every $(Z, N) \in \mathbb{N}^2$, $u(Z + 2, N + 2) = u(Z, N)$ and $\varepsilon_{\mathrm{pair}}(Z + 2, N + 2) = \varepsilon_{\mathrm{pair}}(Z, N)$, so a constant-gap pairing term cancels identically along $(Z + 2, N + 2) \to (Z, N)$,*
   $$
     \varepsilon_{\mathrm{pair}}(Z + 2, N + 2)\,\delta - \varepsilon_{\mathrm{pair}}(Z, N)\,\delta = 0,
   $$
   *while mass-dependent pairing scales $(\delta_{\mathrm{p}}, \delta_{\mathrm{d}})$ factor as $\varepsilon_{\mathrm{pair}}(Z + 2, N + 2)\,\delta_{\mathrm{p}} - \varepsilon_{\mathrm{pair}}(Z, N)\,\delta_{\mathrm{d}} = \varepsilon_{\mathrm{pair}}(Z, N)(\delta_{\mathrm{p}} - \delta_{\mathrm{d}})$ without odd--even staggering (whereas an even-$A$ $\beta^-$ step $(2k + 1, 2m + 1) \to (2k + 2, 2m)$ shifts by $+2\delta$).*

2. (Degree-$4$ radial-star valence telescoping, discrete step-artifact cancellation, and post-magic equatorial-hoop kink.) *For the cleared degree-$4$ radial-star strong-binding polynomial $P_{\mathrm{cl}}(g, c, u) = g^4 c_0 + g^3 c_1 u + g^2 c_2 u^2 + g c_3 u^3 + c_4 u^4$ of star multiplicity $g$ and intra-star occupancy $u$, advancing $u \mapsto u + 2$ yields the smooth cubic polynomial*
   $$
     P_{\mathrm{cl}}(g, c, u + 2) - P_{\mathrm{cl}}(g, c, u)
     = 2 g^3 c_1 + 4(u + 1) g^2 c_2 + 2(3 u^2 + 6 u + 4) g c_3 + 4(u + 1)(2 u^2 + 4 u + 4) c_4.
   $$
   *Whenever a discrete site-ordered table $B_{\mathrm{disc}}(Z, N) = B^\star(Z, N) + \eta_{\mathrm{step}}(Z, N)$ agrees with the radial-star homogenized law $B^\star$ on the closed four-site central $K_4$ ${}^4\mathrm{He}$ star ($\eta_{\mathrm{step}}(2, 2) = 0$),*
   $$
     Q_\alpha^{\mathrm{self}}(B^\star; Z, N) - Q_\alpha^{\mathrm{self}}(B_{\mathrm{disc}}; Z, N)
     = \eta_{\mathrm{step}}(Z, N) - \eta_{\mathrm{step}}(Z - 2, N - 2).
   $$
   *For cleared Pauli kinetic symmetry energies $A\,E_{\mathrm{kin,d}} = a_{\mathrm{kin}}(N - Z)^2$ and $(A + 4)\,E_{\mathrm{kin,p}} = a_{\mathrm{kin}}\bigl((N + 2) - (Z + 2)\bigr)^2$, neutron excess satisfies $(N + 2) - (Z + 2) = N - Z$ and $A(A + 4)(E_{\mathrm{kin,d}} - E_{\mathrm{kin,p}}) = 4 a_{\mathrm{kin}}(N - Z)^2$, which is strictly positive over a strict linearly ordered commutative ring whenever $a_{\mathrm{kin}} > 0$ and $N \neq Z$ in $R$; moreover, adding an equatorial-hoop lock $B_{\mathrm{hoop}}$ with $B_{\mathrm{hoop}}(Z^\star, N^\star) = \Delta B_{\mathrm{hoop}} > 0$ and $B_{\mathrm{hoop}}(Z^\star \pm 2, N^\star \pm 2) = B_{\mathrm{hoop}}(2, 2) = 0$ [@mayer1949] shifts closed-core $Q_\alpha^{\mathrm{self}}$ at $(Z^\star, N^\star)$ by $-\Delta B_{\mathrm{hoop}} < 0$, raises post-closure $Q_\alpha^{\mathrm{self}}$ at $(Z^\star + 2, N^\star + 2)$ by $+\Delta B_{\mathrm{hoop}} > 0$, and creates a magic-crossing jump of $2\Delta B_{\mathrm{hoop}} > 0$.*

3. ($\Lambda_{\mathrm{FCC}}$ cluster inertia--quadrupole identity and polar-cap prolate elongation.) *For centred cluster second moments $(M_x, M_y, M_z) \in R^3$, the principal moments of inertia $I_x = M_y + M_z$, $I_y = M_x + M_z$, and $I_z = M_x + M_y$ and axial mass quadrupole $Q_{20} = 2 M_z - M_x - M_y$ satisfy*
   $$
     (I_x + I_y) - 2 I_z = Q_{20}
     \qquad\text{and}\qquad
     I_z + (I_x + I_y) = 2(M_x + M_y + M_z),
   $$
   *giving $Q_{20} = 0$ and $(I_x, I_y, I_z) = (8, 8, 8)$ on the central $K_4$ ${}^4\mathrm{He}$ vertices $\{(-1, -1, -1), (1, 1, -1), (1, -1, 1), (-1, 1, 1)\}$, whereas adding a polar valence pair [@nilsson1955] with $x_v^2 + y_v^2 < 2 z_v^2$ onto an isotropic core $M_x = M_y = M_z = M_0$ over a strict linearly ordered commutative ring gives $Q_{20} > 0$ and $2 I_z < I_x + I_y$.*

4. (Fr\"oman--Jensen three-dimensional $P_2(\cos\theta)$ solid-angle positivity and resolution of spherical seniority excess.) *Assume $R$ carries a strict linear order. For the three-dimensional quadrupole solid-angle weights ($1$ polar weight at $u_0 + 2 b_2$ where $P_2(\pm 1) = 1$ and $2$ equatorial weights at $u_0 - b_2$ where $P_2(0) = -\tfrac{1}{2}$, with first-order sum $(u_0 + 2 b_2) + 2(u_0 - b_2) = 3 u_0$), the cleared quadratic and quartic exponential transmission jets $\mathcal{J}_2(u) = 2 + 2 u + u^2$ and $\mathcal{J}_4(u) = 24 + 24 u + 12 u^2 + 4 u^3 + u^4$ satisfy $\mathcal{J}_2(u_0) > 0$, $\mathcal{J}_4(u_0) > 0$, and, for every $u_0 \in R$ and every $b_2 \neq 0$ [@rasmussen-segall1956; @froman1957],*
   $$
     \mathcal{J}_2(u_0 + 2 b_2) + 2\mathcal{J}_2(u_0 - b_2) - 3\mathcal{J}_2(u_0) = 6 b_2^2 > 0,
   $$
   $$
     3\bigl(\mathcal{J}_4(u_0 + 2 b_2) + 2\mathcal{J}_4(u_0 - b_2) - 3\mathcal{J}_4(u_0)\bigr)
     = 6 b_2^2\bigl(2(3 u_0 + b_2 + 3)^2 + 7 b_2^2 + 18\bigr) > 0.
   $$
   *Consequently, whenever spherical and prolate barrier transmissions satisfy $\mathcal{T}_{\mathrm{sph}} > 0$, $3\mathcal{T}_{\mathrm{sph}} < \mathcal{T}_{\mathrm{pole}} + 2\mathcal{T}_{\mathrm{eq}}$, $T_{1/2}^{\mathrm{sph}}\,\mathcal{T}_{\mathrm{sph}} = C_0$, and $T_{1/2}^{\mathrm{prol}}(\mathcal{T}_{\mathrm{pole}} + 2\mathcal{T}_{\mathrm{eq}}) = 3 C_0$ with $T_{1/2}^{\mathrm{sph}}, T_{1/2}^{\mathrm{prol}} > 0$ [@gamow1928], the prolate half-life obeys $T_{1/2}^{\mathrm{prol}} < T_{1/2}^{\mathrm{sph}}$; in the barrier-excess regime $T_{\mathrm{ref}} < T_{1/2}^{\mathrm{sph}}$, every unit preformation $0 < S_\alpha \le 1$ satisfies $T_{\mathrm{ref}} < T_{1/2}^{\mathrm{sph}} S_\alpha^{-1}$, whereas whenever $T_{1/2}^{\mathrm{prol}} \le T_{\mathrm{ref}}$ with $T_{1/2}^{\mathrm{prol}}, T_{\mathrm{ref}} \in R^\times$, the required preformation $S_{\mathrm{req}} = T_{1/2}^{\mathrm{prol}} T_{\mathrm{ref}}^{-1}$ satisfies $0 < S_{\mathrm{req}} \le 1$ and $T_{1/2}^{\mathrm{prol}} S_{\mathrm{req}}^{-1} = T_{\mathrm{ref}}$.*
