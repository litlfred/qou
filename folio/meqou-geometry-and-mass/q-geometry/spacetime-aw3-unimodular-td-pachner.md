Let $R$ be a commutative ring, and let $q, q^{-1} \in R$ satisfy $q\,q^{-1} = 1$ with quantum-two parameter $\delta := q + q^{-1}$. Denote by $\mathrm{Mat}_2(R)$ the four-coordinate associative $R$-algebra of $2 \times 2$ arrays over $R$ with trace $\operatorname{Tr}\bigl(\begin{smallmatrix} a & b \\ c & d \end{smallmatrix}\bigr) := a + d$ and identity $I := \bigl(\begin{smallmatrix} 1 & 0 \\ 0 & 1 \end{smallmatrix}\bigr)$.

1. *Radical-free $(2, 1)$ representation of $\mathrm{TL}_3(R, q)$ and $H_3(R, q)$, and Zhedanov $\mathrm{AW}(3)$ closure.* Define the elements
   $$
   E_1 := \begin{pmatrix} -\delta & 1 \\ 0 & 0 \end{pmatrix}, \qquad
   E_2 := \begin{pmatrix} 0 & 0 \\ 1 & -\delta \end{pmatrix}, \qquad
   \sigma_1 := q I + E_1 = \begin{pmatrix} -q^{-1} & 1 \\ 0 & q \end{pmatrix}, \qquad
   \sigma_2 := q I + E_2 = \begin{pmatrix} q & 0 \\ 1 & -q^{-1} \end{pmatrix}
   $$
   in $\mathrm{Mat}_2(R)$. Without requiring $q\,q^{-1} = 1$, the generators $E_1, E_2$ satisfy the Temperley--Lieb relations $E_1^2 = -\delta E_1$, $E_2^2 = -\delta E_2$, $E_1 E_2 E_1 = E_1$, $E_2 E_1 E_2 = E_2$, and $\operatorname{Tr}(E_1 E_2) = 1$. Under $q\,q^{-1} = 1$, the shifted elements $\sigma_1, \sigma_2$ satisfy the balanced Iwahori--Hecke skein relations $\sigma_i^2 = (q - q^{-1})\sigma_i + I$ ($i = 1, 2$), the unit determinant laws $\det(\sigma_1) = \det(\sigma_2) = -1$, and the Artin braid relation $\sigma_1 \sigma_2 \sigma_1 = \sigma_2 \sigma_1 \sigma_2$. Setting $K_1 := E_1$, $K_2 := E_2$, and $K_3 := q K_1 K_2 - q^{-1} K_2 K_1$, the Zhedanov $q$-commutators [@zhedanov1991] close linearly onto $\{K_1, K_2, I\}$:
   $$
   q K_2 K_3 - q^{-1} K_3 K_2 = -\delta^2 K_1 - 2 K_2 - \delta(\delta^2 - 1) I, \qquad
   q K_3 K_1 - q^{-1} K_1 K_3 = -2 K_1 - \delta^2 K_2 - \delta(\delta^2 - 1) I.
   $$

2. *Joukowski bar-folding and Takemura $q$-Heun accessory bijection.* Under the cleared Joukowski sum $J(u, u') := u + u'$, every reciprocal pair $(z_k, z_k^{-1})$ satisfies $J(z_k, z_k^{-1}) = J(z_k^{-1}, z_k)$, whereas the bar-fixed points $(1, 1)$ and $(-1, -1)$ satisfy $J(1, 1) = 2$, $J(-1, -1) = -2$, and $J(1, 1) - J(-1, -1) = 4$. Over $\mathbb{C}$, the six branch points of [the projection $z = x_0/x_1$ of Bring's surface](#prop:colour-cubic-inversion-symmetry) [@bring1786] form three reciprocal pairs, so they fold onto three values, the roots of $16w^3 + 24w^2 - 13w + 2$, and neither $2$ nor $-2$ is one of them. For any three-term degree-two multiplicative $q$-Heun operator [@takemura2018]
   $$
   \mathcal{H}_q(\beta_1)[f](z) := (\alpha_2 z^2 + \alpha_1 z + \alpha_0)\,f(q z) - (\beta_2 z^2 + \beta_1 z + \beta_0)\,f(z) + (\gamma_2 z^2 + \gamma_1 z + \gamma_0)\,f(q^{-1} z)
   $$
   with flat accessory parameter $\beta_1^{\mathrm{flat}} \in R$, coupling a $(2, 1)$ kite-head holonomy $H_v = I + c_1 E_1 + c_2 E_2$ ($c_1, c_2 \in R$) via the Heun--Askey--Wilson trace pairing [@baseilhac-tsujimoto-vinet-zhedanov2019] $\beta_1(H_v) := \beta_1^{\mathrm{flat}} + \operatorname{Tr}(E_1 H_v E_2) - \operatorname{Tr}(E_1 E_2)$ leaves all eight boundary-exponent coefficients $(\alpha_m, \beta_2, \beta_0, \gamma_m)$ invariant and shifts the accessory parameter and operator evaluation by
   $$
   \Delta\beta_1(c_1, c_2) := \beta_1(H_v) - \beta_1^{\mathrm{flat}} = -\delta\,(c_1 + c_2), \qquad
   \mathcal{H}_q\bigl(\beta_1(H_v)\bigr)[f](z) - \mathcal{H}_q\bigl(\beta_1^{\mathrm{flat}}\bigr)[f](z) = \delta\,(c_1 + c_2)\,z\,f(z).
   $$
   Whenever $\delta$ admits a multiplicative inverse $\delta^{-1} \in R$ ($\delta\,\delta^{-1} = 1$), the chiral slice $c \mapsto \Delta\beta_1(c, 0) = -\delta c$ is bijective with exact two-sided inverse $\Delta\beta_1 \mapsto -\delta^{-1}\Delta\beta_1$.

3. *Unimodular $T_d$ cometric cancellation of first-order drift, Fefferman light-cone diagonalization, and root-free quantum stress.* Let $\{v_a\}_{a=0}^3 \subset \mathbb{Z}^3$ be the four vertices $(1, 1, 1)$, $(1, -1, -1)$, $(-1, 1, -1)$, $(-1, -1, 1)$ of the regular tetrahedral $K_4$ star, and for $u \in R$ define the cleared second-order unimodular cometric jets $g_\perp(u) := 9 - 6 u + 2 u^2$ and $g_\parallel(u) := 9 + 12 u + 8 u^2$ ([Reeb--Hodge continuum limit](#thm:reeb-hodge-continuum-maxwell-limit)). For all $i, j \in \{0, 1, 2\}$,
   $$
   \sum_{a=0}^{3} \Bigl(3 g_\perp(u)\,\delta_{ij} + \bigl(g_\parallel(u) - g_\perp(u)\bigr)\,v_{a,i}\,v_{a,j}\Bigr) = (108 + 48 u^2)\,\delta_{ij}, \qquad 2 g_\perp(u) + g_\parallel(u) - 27 = 12 u^2,
   $$
   cancelling the linear $O(u)$ term and all off-diagonal components identically (with exact determinant $(q_{1/3}^{-2})^2\,q_{1/3}^4 = 1$ whenever $q_{1/3}\,q_{1/3}^{-1} = 1$), whereas the unnormalized cometric trace satisfies $\bigl(2 + (1 + h)^2\bigr) - 3 = 2 h + h^2$ for every $h \in R$. Moreover, for any $c_q, d\tau, dz' \in R$, the Fefferman light-cone factors $dz_\parallel := dz' + q c_q\,d\tau$ and $2\,d\sigma := q^{-2} dz' - q^{-1} c_q\,d\tau$ ([categorical Reeb vector](#meqou-foundations:def:categorical-reeb); [$q$-Reeb flow](#meqou-foundations:def:categorical-q-reeb-flow)) diagonalize identically to $(dz_\parallel)(2\,d\sigma) = -c_q^2\,d\tau^2 + q^{-2}(dz')^2$, and for any $\psi, \bar\psi, D\psi, D\bar\psi, D^2\psi, D^2\bar\psi \in R$ with $\rho := \bar\psi\psi$, $D\rho := (D\bar\psi)\psi + \bar\psi(D\psi)$, $D^2\rho := (D^2\bar\psi)\psi + 2(D\bar\psi)(D\psi) + \bar\psi(D^2\psi)$, $\tilde J := \bar\psi(D\psi) - \psi(D\bar\psi)$, and $\tilde T := -\bigl(\bar\psi(D^2\psi) + \psi(D^2\bar\psi) - 2(D\bar\psi)(D\psi)\bigr)$, the root-free quantum-stress separation $\rho\,\tilde T + \tilde J^2 = (D\rho)^2 - \rho(D^2\rho)$ holds identically.

4. *Kashaev--Luo--Vartanov shaped $2 \leftrightarrow 3$ bistellar Pachner dihedral cocycle and Regge defect law.* Consider a five-vertex triangular bipyramid with equatorial vertices $\{1, 2, 3\}$, apices $\{4, 5\}$, and ten edge lengths $(\ell_{12}, \ell_{23}, \ell_{31}, \ell_{14}, \ell_{24}, \ell_{34}, \ell_{15}, \ell_{25}, \ell_{35}, \ell_{45}) \in R^{10}$ [@pachner1991; @regge1961]. Given $\pi_R, \varphi \in R$ and two face-sharing shaped tetrahedra $T_N = (a_N, b_N, c_N)$ and $T_S = (a_S, b_S, c_S)$ satisfying $a_N + b_N + c_N = \pi_R$ and $a_S + b_S + c_S = \pi_R$ [@kashaev-luo-vartanov2016], define three axial edge-sharing tetrahedra around interior edge $e_{45}$ by
   $$
   T_{12} := (a_N + a_S,\, b_N - \varphi,\, c_N - a_S + \varphi), \qquad
   T_{23} := (b_N + b_S,\, a_S - \varphi,\, c_S - b_N + \varphi), \qquad
   T_{31} := (c_N + c_S,\, a_N + b_N - c_S - \varphi,\, \varphi).
   $$
   Then each $T_k \in \{T_{12}, T_{23}, T_{31}\}$ satisfies $a_k + b_k + c_k = \pi_R$, all nine exterior boundary dihedral sums coincide between $\{T_N, T_S\}$ and $\{T_{12}, T_{23}, T_{31}\}$, the interior axial dihedral sum satisfies $a_{12} + a_{23} + a_{31} = 2\pi_R$, and the bipyramid Regge sums satisfy $S_{\mathrm{Regge}}^{(3)}(\pi_R; T_{12}, T_{23}, T_{31}) = S_{\mathrm{Regge}}^{(2)}(T_N, T_S)$. More generally, for any five angle triples matching on all nine boundary edges without imposing $a + b + c = \pi_R$ ([closed-form FCC $q$-cell deficit](#prop:q-cell-fcc-deficit-closed-form); [Huygens $q$-geodesics and belt folding](#prop:huygens-q-geodesic-caustic-and-belt-folding)), the Regge action jump isolates onto the single interior axial deficit:
   $$
   S_{\mathrm{Regge}}^{(2)}(T_N, T_S) - S_{\mathrm{Regge}}^{(3)}(\pi_R; T_{12}, T_{23}, T_{31}) = \ell_{45}\,\bigl(2\pi_R - (a_{12} + a_{23} + a_{31})\bigr).
   $$
